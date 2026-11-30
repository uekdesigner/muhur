package com.muhur.app

import android.app.PendingIntent
import android.app.assist.AssistStructure
import android.content.Intent
import android.os.Build
import android.os.CancellationSignal
import android.service.autofill.AutofillService
import android.service.autofill.Dataset
import android.service.autofill.FillCallback
import android.service.autofill.FillRequest
import android.service.autofill.FillResponse
import android.service.autofill.SaveCallback
import android.service.autofill.SaveRequest
import android.text.InputType
import android.view.View
import android.view.autofill.AutofillId
import android.widget.RemoteViews
import androidx.annotation.RequiresApi

/**
 * MÜHÜR'ün Android otomatik doldurma hizmeti.
 *
 * Giriş ekranındaki kullanıcı adı ve şifre alanlarını bulur ve tek bir
 * "MÜHÜR" önerisi gösterir. Öneriye dokununca [AutofillActivity] açılır:
 * kasa kilidi açılır, kayıt seçilir, değerler alanlara yazılır.
 * Hizmet hiçbir değer bilmez, saklamaz ve göndermez; internet kullanmaz.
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

        val p = Parsed()
        for (i in 0 until structure.windowNodeCount) {
            walk(structure.getWindowNodeAt(i).rootViewNode, p)
        }
        // Şifre alanı var, kullanıcı adı tanınmadıysa: şifreden önceki metin alanı.
        if (p.userIds.isEmpty()) p.textBeforePass?.let { p.userIds.add(it) }
        if (p.userIds.isEmpty() && p.passIds.isEmpty()) {
            callback.onSuccess(null)
            return
        }

        val intent = Intent(this, AutofillActivity::class.java).apply {
            putParcelableArrayListExtra(AutofillActivity.EXTRA_USER_IDS, p.userIds)
            putParcelableArrayListExtra(AutofillActivity.EXTRA_PASS_IDS, p.passIds)
            putExtra(AutofillActivity.EXTRA_PACKAGE, target)
            putExtra(AutofillActivity.EXTRA_DOMAIN, p.webDomain)
        }
        val flags = PendingIntent.FLAG_CANCEL_CURRENT or
            (if (Build.VERSION.SDK_INT >= 31) PendingIntent.FLAG_MUTABLE else 0)
        val sender = PendingIntent.getActivity(this, ++requestCode, intent, flags).intentSender

        @Suppress("DEPRECATION")
        val dataset = Dataset.Builder(RemoteViews(packageName, R.layout.autofill_item)).apply {
            // Değerler kilit açılınca gelir; şimdilik yalnızca hangi alanlar.
            for (id in p.userIds + p.passIds) setValue(id, null)
            setAuthentication(sender)
        }.build()
        callback.onSuccess(FillResponse.Builder().addDataset(dataset).build())
    }

    override fun onSaveRequest(request: SaveRequest, callback: SaveCallback) {
        // "MÜHÜR'e kaydedilsin mi?" akışı sonraki sürümde.
        callback.onSuccess()
    }

    private enum class Kind { USER, PASS, OTHER }

    private class Parsed {
        val userIds = ArrayList<AutofillId>()
        val passIds = ArrayList<AutofillId>()
        var webDomain: String? = null
        var lastText: AutofillId? = null
        var textBeforePass: AutofillId? = null
    }

    private fun walk(node: AssistStructure.ViewNode, p: Parsed) {
        node.webDomain?.takeIf { it.isNotBlank() }?.let { if (p.webDomain == null) p.webDomain = it }
        val id = node.autofillId
        if (id != null && node.autofillType == View.AUTOFILL_TYPE_TEXT &&
            node.visibility == View.VISIBLE && isEditable(node)
        ) {
            when (kindOf(node)) {
                Kind.PASS -> {
                    if (p.passIds.isEmpty()) p.textBeforePass = p.lastText
                    p.passIds.add(id)
                }
                Kind.USER -> p.userIds.add(id)
                Kind.OTHER -> p.lastText = id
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
