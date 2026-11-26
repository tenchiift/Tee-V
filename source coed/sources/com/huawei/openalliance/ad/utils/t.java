package com.huawei.openalliance.ad.utils;

import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.text.TextUtils;
import com.huawei.hms.ads.ex;

/* JADX INFO: loaded from: classes3.dex */
public class t {
    private static final String Code = "HandlerExecAgent";
    private static final long I = 60000;
    private static final String V = "handler_exec_release_task";
    private static final String Z = "handler_exec_thread";
    private final byte[] B = new byte[0];
    private final byte[] C = new byte[0];
    private HandlerThread D;
    private s F;
    private int L;
    private final String S;

    public static class a {
        static final int Code = 1;
        static final int V = 2;
        String B;
        long C;
        int I;
        Runnable Z;

        public a(int i10, Runnable runnable, String str, long j) {
            this.I = i10;
            this.Z = runnable;
            this.B = str;
            this.C = j;
        }

        public String toString() {
            StringBuilder sb2 = new StringBuilder("CacheTask{taskType=");
            sb2.append(this.I);
            sb2.append(", id='");
            return a0.a.c(sb2, this.B, "'}");
        }
    }

    public t(String str) {
        this.S = TextUtils.isEmpty(str) ? Z : str;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void B() {
        if (Z()) {
            synchronized (this.C) {
                try {
                    if (this.D == null) {
                        ex.V(Code, "init handler thread");
                        HandlerThread handlerThread = new HandlerThread(this.S);
                        handlerThread.start();
                        Looper looper = handlerThread.getLooper();
                        if (looper != null) {
                            this.D = handlerThread;
                            Code(new s(new Handler(looper)));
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
    public s C() {
        s sVar;
        synchronized (this.B) {
            sVar = this.F;
        }
        return sVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(s sVar) {
        synchronized (this.B) {
            this.F = sVar;
        }
    }

    private void Code(final a aVar) {
        g.Z(new Runnable() { // from class: com.huawei.openalliance.ad.utils.t.2
            @Override // java.lang.Runnable
            public void run() {
                t.this.B();
                s sVarC = t.this.C();
                if (sVarC != null) {
                    a aVar2 = aVar;
                    int i10 = aVar2.I;
                    if (i10 == 1) {
                        sVarC.Code(aVar2.Z, aVar2.B, aVar2.C);
                    } else if (i10 == 2) {
                        sVarC.Code(aVar2.B);
                    }
                }
            }
        });
    }

    private void I() {
        s sVarC = C();
        if (sVarC != null) {
            ex.V(Code, "delay quit thread");
            sVarC.Code(new Runnable() { // from class: com.huawei.openalliance.ad.utils.t.1
                @Override // java.lang.Runnable
                public void run() {
                    synchronized (t.this.C) {
                        try {
                            if (t.this.D != null) {
                                t.this.D.quitSafely();
                                t.this.D = null;
                            }
                            t.this.Code((s) null);
                            ex.V(t.Code, "quit thread and release");
                        } catch (Throwable th2) {
                            throw th2;
                        }
                    }
                }
            }, V, I);
        }
    }

    private boolean Z() {
        boolean z10;
        synchronized (this.B) {
            z10 = this.L > 0;
        }
        return z10;
    }

    public void Code() {
        synchronized (this.B) {
            try {
                this.L++;
                s sVarC = C();
                if (sVarC != null) {
                    sVarC.Code(V);
                }
                if (ex.Code()) {
                    ex.Code(Code, "acquire exec agent. ref count: %d", Integer.valueOf(this.L));
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void Code(Runnable runnable) {
        if (Z()) {
            s sVarC = C();
            if (sVarC != null) {
                sVarC.Code(runnable);
            } else {
                Code(new a(1, runnable, null, 0L));
            }
        }
    }

    public void Code(Runnable runnable, String str, long j) {
        if (Z()) {
            s sVarC = C();
            if (sVarC != null) {
                sVarC.Code(runnable, str, j);
            } else {
                Code(new a(1, runnable, str, j));
            }
        }
    }

    public void Code(String str) {
        if (Z()) {
            s sVarC = C();
            if (sVarC != null) {
                sVarC.Code(str);
            } else {
                Code(new a(2, null, str, 0L));
            }
        }
    }

    public void V() {
        synchronized (this.B) {
            try {
                if (Z()) {
                    int i10 = this.L - 1;
                    this.L = i10;
                    if (i10 <= 0) {
                        this.L = 0;
                        I();
                    }
                    if (ex.Code()) {
                        ex.Code(Code, "release exec agent - ref count: %d", Integer.valueOf(this.L));
                    }
                } else {
                    ex.V(Code, "release exec agent - not working");
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
