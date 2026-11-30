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
 * `autofillMain` girişini çalıştırır: kasa kilidi açılır, kayıt seçilir.
 * Seçilen kullanıcı adı ve şifre Android'e sonuç olarak verilir ve
 * istek yapan uygulamadaki alanlara yazılır. MainActivity'deki kanallar
 * (ekran koruması, saat, pano) burada da geçerlidir.
 */
@RequiresApi(Build.VERSION_CODES.O)
class AutofillActivity : MainActivity() {

    override fun getDartEntrypointFunctionName(): String = "autofillMain"

    @Suppress("DEPRECATION")
    private fun ids(key: String): ArrayList<AutofillId> =
        intent.getParcelableArrayListExtra<AutofillId>(key) ?: arrayListOf()

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.muhur.app/autofill")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "request" -> result.success(
                        mapOf(
                            "package" to intent.getStringExtra(EXTRA_PACKAGE),
                            "domain" to intent.getStringExtra(EXTRA_DOMAIN),
                        )
                    )
                    "fill" -> {
                        result.success(null)
                        fill(call.argument<String>("username"), call.argument<String>("password"))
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
    private fun fill(username: String?, password: String?) {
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
        } else {
            setResult(Activity.RESULT_CANCELED)
        }
        finish()
    }

    companion object {
        const val EXTRA_USER_IDS = "muhur.userIds"
        const val EXTRA_PASS_IDS = "muhur.passIds"
        const val EXTRA_PACKAGE = "muhur.package"
        const val EXTRA_DOMAIN = "muhur.domain"
    }
}
