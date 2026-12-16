package com.muhur.app

import android.app.Activity
import android.content.Intent
import android.os.Build
import android.service.autofill.Dataset
import android.view.autofill.AutofillId
import android.view.autofill.AutofillManager
import android.view.autofill.AutofillValue
import android.widget.RemoteViews
import androidx.annotation.RequiresApi
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/**
 * Otomatik doldurma ekranı. Ayrı bir süreçte (":autofill") Flutter'ın
 * `autofillMain` girişini çalıştırır.
 *
 * Doldurma modu: kasa kilidi açılır, kayıt seçilir; kullanıcı adı ve şifre
 * Android'e sonuç olarak verilir ve istek yapan uygulamadaki alanlara yazılır.
 * Kaydetme modu: elle girilen kullanıcı adı ve şifre yeni kayıt olarak
 * eklenir ya da mevcut kaydın şifresi güncellenir.
 *
 * MainActivity'deki kanallar (ekran koruması, saat, pano) burada da geçerlidir.
 */
@RequiresApi(Build.VERSION_CODES.O)
class AutofillActivity : MainActivity() {

    override fun getDartEntrypointFunctionName(): String = "autofillMain"

    @Suppress("DEPRECATION")
    private fun ids(key: String): ArrayList<AutofillId> =
        intent.getParcelableArrayListExtra<AutofillId>(key) ?: arrayListOf()

    /** İstek yapan uygulamanın görünen adı (Android izin verirse). */
    private fun appLabel(pkg: String?): String? = try {
        if (pkg == null) null
        else packageManager.getApplicationLabel(
            packageManager.getApplicationInfo(pkg, 0)
        ).toString()
    } catch (e: Exception) {
        null
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.muhur.app/autofill")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "request" -> {
                        val pkg = intent.getStringExtra(EXTRA_PACKAGE)
                        result.success(
                            mapOf(
                                "mode" to (intent.getStringExtra(EXTRA_MODE) ?: MODE_FILL),
                                "package" to pkg,
                                "domain" to intent.getStringExtra(EXTRA_DOMAIN),
                                "appLabel" to appLabel(pkg),
                                "sessionSeconds" to intent.getIntExtra(EXTRA_SESSION_SECS, 0),
                                "username" to intent.getStringExtra(EXTRA_SAVE_USER),
                                "password" to intent.getStringExtra(EXTRA_SAVE_PASS),
                            )
                        )
                    }
                    "fill" -> {
                        result.success(null)
                        fill(
                            call.argument<String>("username"),
                            call.argument<String>("password"),
                            call.argument<String>("toast"),
                        )
                    }
                    "sessionStart" -> {
                        val bytes = call.argument<ByteArray>("key")
                        val secs = call.argument<Int>("seconds") ?: 0
                        if (bytes != null) AutofillSession.start(bytes, secs)
                        result.success(null)
                    }
                    "sessionGet" -> result.success(AutofillSession.get())
                    "sessionClear" -> {
                        AutofillSession.clear()
                        result.success(null)
                    }
                    "cancel" -> {
                        result.success(null)
                        setResult(Activity.RESULT_CANCELED)
                        finish()
                    }
                    "openApp" -> {
                        result.success(null)
                        startActivity(
                            Intent(this, MainActivity::class.java)
                                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                        )
                        setResult(Activity.RESULT_CANCELED)
                        finish()
                    }
                    else -> result.notImplemented()
                }
            }
    }

    @Suppress("DEPRECATION")
    private fun fill(username: String?, password: String?, toast: String?) {
        val ds = Dataset.Builder(RemoteViews(packageName, R.layout.autofill_item))
        var any = false
        if (!username.isNullOrEmpty()) {
            for (id in ids(EXTRA_USER_IDS)) {
                ds.setValue(id, AutofillValue.forText(username))
                any = true
            }
        }
        if (!password.isNullOrEmpty()) {
            for (id in ids(EXTRA_PASS_IDS)) {
                ds.setValue(id, AutofillValue.forText(password))
                any = true
            }
        }
        if (any) {
            setResult(
                Activity.RESULT_OK,
                Intent().putExtra(AutofillManager.EXTRA_AUTHENTICATION_RESULT, ds.build())
            )
            // Ör. "2FA kodu panoya kopyalandı".
            if (!toast.isNullOrEmpty()) {
                android.widget.Toast.makeText(
                    applicationContext, toast, android.widget.Toast.LENGTH_LONG
                ).show()
            }
        } else {
            setResult(Activity.RESULT_CANCELED)
        }
        finish()
    }

    companion object {
        const val EXTRA_MODE = "muhur.mode"
        const val MODE_FILL = "fill"
        const val MODE_SAVE = "save"
        const val EXTRA_USER_IDS = "muhur.userIds"
        const val EXTRA_PASS_IDS = "muhur.passIds"
        const val EXTRA_PACKAGE = "muhur.package"
        const val EXTRA_DOMAIN = "muhur.domain"
        const val EXTRA_SAVE_USER = "muhur.saveUser"
        const val EXTRA_SAVE_PASS = "muhur.savePass"
        const val EXTRA_SESSION_SECS = "muhur.sessionSecs"
    }
}
