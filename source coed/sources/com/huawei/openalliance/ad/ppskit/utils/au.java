package com.huawei.openalliance.ad.ppskit.utils;

import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.SystemClock;

/* JADX INFO: loaded from: classes3.dex */
public class au {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Handler f18320a;

    public au(Handler handler) {
        this.f18320a = handler;
    }

    private boolean a() {
        Looper looper;
        Handler handler = this.f18320a;
        if (handler == null || (looper = handler.getLooper()) == null) {
            return false;
        }
        return Thread.currentThread() == looper.getThread();
    }

    public void a(Runnable runnable) {
        a(runnable, null, 0L);
    }

    public void a(Runnable runnable, long j) {
        a(runnable, null, j);
    }

    public void a(Runnable runnable, String str) {
        a(runnable, str, 0L);
    }

    public void a(Runnable runnable, String str, long j) {
        if (this.f18320a == null || runnable == null) {
            return;
        }
        if (j < 0) {
            j = 0;
        }
        dj djVar = new dj(runnable);
        if (j == 0 && a()) {
            djVar.run();
            return;
        }
        long jUptimeMillis = SystemClock.uptimeMillis() + j;
        if (Build.VERSION.SDK_INT >= 22) {
            try {
                Message messageObtain = Message.obtain(this.f18320a, djVar);
                messageObtain.setAsynchronous(true);
                messageObtain.obj = str;
                this.f18320a.sendMessageAtTime(messageObtain, jUptimeMillis);
                return;
            } catch (Throwable unused) {
            }
        }
        this.f18320a.postAtTime(djVar, str, jUptimeMillis);
    }

    public void a(String str) {
        Handler handler = this.f18320a;
        if (handler == null || str == null) {
            return;
        }
        handler.removeCallbacksAndMessages(str);
    }
}
