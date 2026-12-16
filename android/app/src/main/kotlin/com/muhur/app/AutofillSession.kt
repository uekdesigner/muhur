package com.muhur.app

import android.os.Handler
import android.os.Looper
import android.os.SystemClock

/** :autofill sürecinde, yalnızca bellekte tutulan kısa ömürlü kasa oturumu. */
object AutofillSession {
    private var key: ByteArray? = null
    private var expiresAt = 0L
    private val handler = Handler(Looper.getMainLooper())
    private val wipe = Runnable { clear() }

    @Synchronized
    fun start(bytes: ByteArray, seconds: Int) {
        clear()
        val s = seconds.coerceIn(0, 300)
        if (s == 0) {
            bytes.fill(0)
            return
        }
        key = bytes
        expiresAt = SystemClock.elapsedRealtime() + s * 1000L
        handler.postDelayed(wipe, s * 1000L)
    }

    @Synchronized
    fun get(): ByteArray? {
        val k = key ?: return null
        if (SystemClock.elapsedRealtime() >= expiresAt) {
            clear()
            return null
        }
        return k.copyOf()
    }

    @Synchronized
    fun clear() {
        handler.removeCallbacks(wipe)
        key?.fill(0)
        key = null
        expiresAt = 0L
    }
}