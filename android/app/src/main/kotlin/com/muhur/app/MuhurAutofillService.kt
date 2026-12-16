package com.muhur.app

import android.app.PendingIntent
import android.app.assist.AssistStructure
import android.content.Intent
import android.graphics.drawable.Icon
import android.os.Build
import android.os.CancellationSignal
import android.service.autofill.AutofillService
import android.service.autofill.Dataset
import android.service.autofill.FillCallback
import android.service.autofill.FillRequest
import android.service.autofill.FillResponse
import android.service.autofill.InlinePresentation
import android.service.autofill.SaveCallback
import android.service.autofill.SaveInfo
import android.service.autofill.SaveRequest
import android.text.InputType
import android.view.View
import android.view.autofill.AutofillId
import android.widget.RemoteViews
import androidx.annotation.RequiresApi
import androidx.autofill.inline.UiVersions
import androidx.autofill.inline.v1.InlineSuggestionUi

/**
 * MÜHÜR'ün Android otomatik doldurma hizmeti.
 *
 * Doldurma: giriş ekranındaki kullanıcı adı ve şifre alanlarını bulur ve tek
 * bir "MÜHÜR" önerisi gösterir. Öneriye dokununca [AutofillActivity] açılır:
 * kasa kilidi açılır, kayıt seçilir, değerler alanlara yazılır.
 *
 * Kaydetme: kullanıcı MÜHÜR dışında elle giriş yaparsa Android "MÜHÜR'e
 * kaydedilsin mi?" diye sorar; evet denirse [AutofillActivity] kaydetme
 * ekranıyla açılır.
 *
 * Hizmet hiçbir değeri saklamaz ve göndermez; internet kullanmaz.
 */
@RequiresApi(Build.VERSION_CODES.O)
class MuhurAutofillService : AutofillService() {

    override fun onFillRequest(
        request: FillRequest,
        cancellationSignal: CancellationSignal,
        callback: FillCallback
    ) {
        val structure = request.fillContexts.lastOrNull()?.structure
        val target = structure?.activityComponent?.packageName
        // MÜHÜR'ün kendi ekranlarında öneri gösterilmez.
        if (structure == null || target == null || target == packageName) {
            callback.onSuccess(null)
            return
        }

        val p = parse(structure)
        if (p.userIds.isEmpty() && p.passIds.isEmpty()) {
            callback.onSuccess(null)
            return
        }

        val intent = Intent(this, AutofillActivity::class.java).apply {
            putExtra(AutofillActivity.EXTRA_MODE, AutofillActivity.MODE_FILL)
            putParcelableArrayListExtra(AutofillActivity.EXTRA_USER_IDS, p.userIds)
            putParcelableArrayListExtra(AutofillActivity.EXTRA_PASS_IDS, p.passIds)
            putExtra(AutofillActivity.EXTRA_PACKAGE, target)
            putExtra(AutofillActivity.EXTRA_DOMAIN, p.webDomain)
            putExtra("background_mode", "transparent")
            putExtra(
                AutofillActivity.EXTRA_SESSION_SECS,
                getSharedPreferences("muhur_af", android.content.Context.MODE_PRIVATE)
                    .getInt("session_secs", 0)
            )
        }
        val sender = PendingIntent.getActivity(this, ++requestCode, intent, mutableFlags())
            .intentSender

        @Suppress("DEPRECATION")
        val dataset = Dataset.Builder(RemoteViews(packageName, R.layout.autofill_item)).apply {
            // Değerler kilit açılınca gelir; şimdilik yalnızca hangi alanlar.
            for (id in p.userIds + p.passIds) setValue(id, null)
            setAuthentication(sender)
            // Android 11+: öneri klavyenin üstündeki şeritte de görünür.
            if (Build.VERSION.SDK_INT >= 30) inlineOf(request)?.let { setInlinePresentation(it) }
        }.build()

        val response = FillResponse.Builder().addDataset(dataset)
        // Şifre alanı varsa: elle girilen bilgiler için "kaydedilsin mi?".
        if (p.passIds.isNotEmpty()) {
            val types = SaveInfo.SAVE_DATA_TYPE_PASSWORD or
                (if (p.userIds.isNotEmpty()) SaveInfo.SAVE_DATA_TYPE_USERNAME else 0)
            val save = SaveInfo.Builder(types, p.passIds.toTypedArray()).apply {
                if (p.userIds.isNotEmpty()) setOptionalIds(p.userIds.toTypedArray())
                setFlags(SaveInfo.FLAG_SAVE_ON_ALL_VIEWS_INVISIBLE)
            }.build()
            response.setSaveInfo(save)
        }
        callback.onSuccess(response.build())
    }

    override fun onSaveRequest(request: SaveRequest, callback: SaveCallback) {
        val structure = request.fillContexts.lastOrNull()?.structure
        val target = structure?.activityComponent?.packageName
        if (structure == null || target == null || target == packageName) {
            callback.onSuccess()
            return
        }
        val p = parse(structure)
        val pass = p.passValue
        if (pass.isNullOrEmpty()) {
            callback.onSuccess()
            return
        }
        val intent = Intent(this, AutofillActivity::class.java).apply {
            putExtra(AutofillActivity.EXTRA_MODE, AutofillActivity.MODE_SAVE)
            putExtra(AutofillActivity.EXTRA_PACKAGE, target)
            putExtra(AutofillActivity.EXTRA_DOMAIN, p.webDomain)
            putExtra("background_mode", "transparent")
            putExtra(AutofillActivity.EXTRA_SAVE_USER, p.userValue)
            putExtra(AutofillActivity.EXTRA_SAVE_PASS, pass)
            addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        }
        if (Build.VERSION.SDK_INT >= 28) {
            val flags = PendingIntent.FLAG_CANCEL_CURRENT or
                (if (Build.VERSION.SDK_INT >= 31) PendingIntent.FLAG_IMMUTABLE else 0)
            callback.onSuccess(
                PendingIntent.getActivity(this, ++requestCode, intent, flags).intentSender
            )
        } else {
            startActivity(intent)
            callback.onSuccess()
        }
    }

    /** Android 11+: klavyenin üstündeki öneri şeridi için "MÜHÜR" çipi. */
    @RequiresApi(Build.VERSION_CODES.R)
    private fun inlineOf(request: FillRequest): InlinePresentation? {
        val spec = request.inlineSuggestionsRequest?.inlinePresentationSpecs?.firstOrNull()
            ?: return null
        if (!UiVersions.getVersions(spec.style).contains(UiVersions.INLINE_UI_VERSION_1)) {
            return null
        }
        val attribution = PendingIntent.getActivity(
            this, 0, Intent(this, MainActivity::class.java), PendingIntent.FLAG_IMMUTABLE
        )
        val slice = InlineSuggestionUi.newContentBuilder(attribution)
            .setTitle("MÜHÜR")
            .setStartIcon(Icon.createWithResource(this, R.mipmap.ic_launcher))
            .build()
            .slice
        return InlinePresentation(slice, spec, false)
    }

    private fun mutableFlags(): Int = PendingIntent.FLAG_CANCEL_CURRENT or
        (if (Build.VERSION.SDK_INT >= 31) PendingIntent.FLAG_MUTABLE else 0)

    private enum class Kind { USER, PASS, OTHER }

    private class Parsed {
        val userIds = ArrayList<AutofillId>()
        val passIds = ArrayList<AutofillId>()
        var webDomain: String? = null
        var userValue: String? = null
        var passValue: String? = null
        var lastText: Pair<AutofillId, String?>? = null
        var beforePass: Pair<AutofillId, String?>? = null
    }

    private fun parse(structure: AssistStructure): Parsed {
        val p = Parsed()
        for (i in 0 until structure.windowNodeCount) {
            walk(structure.getWindowNodeAt(i).rootViewNode, p)
        }
        // Şifre alanı var, kullanıcı adı tanınmadıysa: şifreden önceki metin alanı.
        if (p.userIds.isEmpty()) {
            p.beforePass?.let { (id, value) ->
                p.userIds.add(id)
                if (p.userValue == null) p.userValue = value
            }
        }
        return p
    }

    private fun textOf(n: AssistStructure.ViewNode): String? =
        n.autofillValue?.takeIf { it.isText }?.textValue?.toString()?.takeIf { it.isNotEmpty() }

    private fun walk(node: AssistStructure.ViewNode, p: Parsed) {
        node.webDomain?.takeIf { it.isNotBlank() }?.let { if (p.webDomain == null) p.webDomain = it }
        val id = node.autofillId
        if (id != null && node.autofillType == View.AUTOFILL_TYPE_TEXT &&
            node.visibility == View.VISIBLE && isEditable(node)
        ) {
            val value = textOf(node)
            when (kindOf(node)) {
                Kind.PASS -> {
                    if (p.passIds.isEmpty()) p.beforePass = p.lastText
                    p.passIds.add(id)
                    if (p.passValue == null) p.passValue = value
                }
                Kind.USER -> {
                    p.userIds.add(id)
                    if (p.userValue == null) p.userValue = value
                }
                Kind.OTHER -> p.lastText = id to value
            }
        }
        for (i in 0 until node.childCount) walk(node.getChildAt(i), p)
    }

    private fun attr(n: AssistStructure.ViewNode, name: String): String? =
        n.htmlInfo?.attributes?.firstOrNull { it.first.equals(name, true) }?.second

    private fun isEditable(n: AssistStructure.ViewNode): Boolean {
        val cls = n.className ?: ""
        if (cls.contains("EditText") || cls.contains("TextInput")) return true
        if (n.htmlInfo?.tag.equals("input", true)) {
            return (attr(n, "type")?.lowercase() ?: "text") in HTML_TYPES
        }
        return n.inputType != 0
    }

    private fun kindOf(n: AssistStructure.ViewNode): Kind {
        n.autofillHints?.forEach { h ->
            val x = h.lowercase()
            if (x.contains("password")) return Kind.PASS
            if (x.contains("username") || x.contains("email") || x.contains("phone")) return Kind.USER
        }
        val cls = n.inputType and InputType.TYPE_MASK_CLASS
        val variation = n.inputType and InputType.TYPE_MASK_VARIATION
        if (cls == InputType.TYPE_CLASS_TEXT) {
            when (variation) {
                InputType.TYPE_TEXT_VARIATION_PASSWORD,
                InputType.TYPE_TEXT_VARIATION_WEB_PASSWORD,
                InputType.TYPE_TEXT_VARIATION_VISIBLE_PASSWORD -> return Kind.PASS
                InputType.TYPE_TEXT_VARIATION_EMAIL_ADDRESS,
                InputType.TYPE_TEXT_VARIATION_WEB_EMAIL_ADDRESS -> return Kind.USER
            }
        }
        if (cls == InputType.TYPE_CLASS_NUMBER &&
            variation == InputType.TYPE_NUMBER_VARIATION_PASSWORD
        ) return Kind.PASS
        when (attr(n, "type")?.lowercase()) {
            "password" -> return Kind.PASS
            "email" -> return Kind.USER
        }
        val text = listOfNotNull(
            n.idEntry, n.hint, n.contentDescription?.toString(),
            attr(n, "name"), attr(n, "id"), attr(n, "autocomplete"), attr(n, "placeholder")
        ).joinToString(" ").lowercase()
        if (PASS_WORDS.any { text.contains(it) }) return Kind.PASS
        if (USER_WORDS.any { text.contains(it) }) return Kind.USER
        return Kind.OTHER
    }

    companion object {
        private var requestCode = 0
        private val HTML_TYPES = setOf("text", "email", "password", "tel", "number", "")
        private val PASS_WORDS = listOf(
            "password", "passwd", "pwd", "passcode", "şifre", "sifre", "parola"
        )
        private val USER_WORDS = listOf(
            "username", "user", "login", "email", "e-mail", "e-posta", "eposta",
            "kullanıcı", "kullanici", "account", "tckn", "kimlik", "müşteri",
            "musteri", "phone", "telefon"
        )
    }
}
