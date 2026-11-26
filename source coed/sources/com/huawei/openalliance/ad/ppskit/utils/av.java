package com.huawei.openalliance.ad.ppskit.utils;

import android.annotation.SuppressLint;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.lw;

/* JADX INFO: loaded from: classes3.dex */
public class av {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18321a = "HandlerExecAgent";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18322b = "handler_exec_release_task";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final long f18323c = 60000;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f18324d = "PPS-handler_exec_thread";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final byte[] f18325e = new byte[0];

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final byte[] f18326f = new byte[0];

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final String f18327g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private au f18328h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private HandlerThread f18329i;
    private int j;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final int f18333a = 1;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        static final int f18334b = 2;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        int f18335c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        Runnable f18336d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        String f18337e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        long f18338f;

        public a(int i10, Runnable runnable, String str, long j) {
            this.f18335c = i10;
            this.f18336d = runnable;
            this.f18337e = str;
            this.f18338f = j;
        }

        public String toString() {
            StringBuilder sb2 = new StringBuilder("CacheTask{taskType=");
            sb2.append(this.f18335c);
            sb2.append(", id='");
            return a0.a.c(sb2, this.f18337e, "'}");
        }
    }

    public av(String str) {
        this.f18327g = TextUtils.isEmpty(str) ? f18324d : str;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(au auVar) {
        synchronized (this.f18325e) {
            this.f18328h = auVar;
        }
    }

    private void a(final a aVar) {
        r.e(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.av.2
            @Override // java.lang.Runnable
            public void run() {
                av.this.e();
                au auVarF = av.this.f();
                if (auVarF != null) {
                    a aVar2 = aVar;
                    int i10 = aVar2.f18335c;
                    if (i10 == 1) {
                        auVarF.a(aVar2.f18336d, aVar2.f18337e, aVar2.f18338f);
                    } else if (i10 == 2) {
                        auVarF.a(aVar2.f18337e);
                    }
                }
            }
        });
    }

    private void c() {
        au auVarF = f();
        if (auVarF != null) {
            lw.b(f18321a, "delay quit thread");
            auVarF.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.av.1
                @Override // java.lang.Runnable
                @SuppressLint({"NewApi"})
                public void run() {
                    synchronized (av.this.f18326f) {
                        try {
                            if (av.this.f18329i != null) {
                                av.this.f18329i.quitSafely();
                                av.this.f18329i = null;
                            }
                            av.this.a((au) null);
                            lw.b(av.f18321a, "quit thread and release");
                        } catch (Throwable th2) {
                            throw th2;
                        }
                    }
                }
            }, f18322b, f18323c);
        }
    }

    private boolean d() {
        boolean z10;
        synchronized (this.f18325e) {
            z10 = this.j > 0;
        }
        return z10;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void e() {
        if (d()) {
            synchronized (this.f18326f) {
                try {
                    if (this.f18329i == null) {
                        lw.b(f18321a, "init handler thread");
                        HandlerThread handlerThread = new HandlerThread(this.f18327g);
                        handlerThread.start();
                        Looper looper = handlerThread.getLooper();
                        if (looper != null) {
                            this.f18329i = handlerThread;
                            a(new au(new Handler(looper)));
                        } else {
                            handlerThread.quit();
                        }
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public au f() {
        au auVar;
        synchronized (this.f18325e) {
            auVar = this.f18328h;
        }
        return auVar;
    }

    public void a() {
        synchronized (this.f18325e) {
            try {
                this.j++;
                au auVarF = f();
                if (auVarF != null) {
                    auVarF.a(f18322b);
                }
                if (lw.a()) {
                    lw.a(f18321a, "acquire exec agent. ref count: %d", Integer.valueOf(this.j));
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void a(Runnable runnable) {
        if (d()) {
            au auVarF = f();
            if (auVarF != null) {
                auVarF.a(runnable);
            } else {
                a(new a(1, runnable, null, 0L));
            }
        }
    }

    public void a(Runnable runnable, String str, long j) {
        if (d()) {
            au auVarF = f();
            if (auVarF != null) {
                auVarF.a(runnable, str, j);
            } else {
                a(new a(1, runnable, str, j));
            }
        }
    }

    public void a(String str) {
        if (d()) {
            au auVarF = f();
            if (auVarF != null) {
                auVarF.a(str);
            } else {
                a(new a(2, null, str, 0L));
            }
        }
    }

    public void b() {
        synchronized (this.f18325e) {
            try {
                if (d()) {
                    int i10 = this.j - 1;
                    this.j = i10;
                    if (i10 <= 0) {
                        this.j = 0;
                        c();
                    }
                    if (lw.a()) {
                        lw.a(f18321a, "release exec agent - ref count: %d", Integer.valueOf(this.j));
                    }
                } else {
                    lw.b(f18321a, "release exec agent - not working");
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
