package com.applovin.impl;

import java.util.Timer;
import java.util.TimerTask;

/* JADX INFO: loaded from: classes.dex */
public class j7 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f6950a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Timer f6951b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private long f6952c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private long f6953d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private long f6954e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f6955f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final Runnable f6956g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private long f6957h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final Object f6958i = new Object();

    public class a extends TimerTask {
        public a() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            try {
                j7.this.f6956g.run();
                synchronized (j7.this.f6958i) {
                    try {
                        if (j7.this.f6955f) {
                            j7.this.f6952c = System.currentTimeMillis();
                            j7 j7Var = j7.this;
                            j7Var.f6953d = j7Var.f6954e;
                        } else {
                            j7.this.f6951b = null;
                        }
                    } catch (Throwable th2) {
                        throw th2;
                    }
                }
            } catch (Throwable th3) {
                try {
                    if (j7.this.f6950a != null) {
                        j7.this.f6950a.Q();
                        if (com.applovin.impl.sdk.p.a()) {
                            j7.this.f6950a.Q().a("Timer", "Encountered error while executing timed task", th3);
                        }
                        j7.this.f6950a.E().a("Timer", "executingTimedTask", th3);
                    }
                    synchronized (j7.this.f6958i) {
                        try {
                            if (j7.this.f6955f) {
                                j7.this.f6952c = System.currentTimeMillis();
                                j7 j7Var2 = j7.this;
                                j7Var2.f6953d = j7Var2.f6954e;
                            } else {
                                j7.this.f6951b = null;
                            }
                        } catch (Throwable th4) {
                            throw th4;
                        }
                    }
                } catch (Throwable th5) {
                    synchronized (j7.this.f6958i) {
                        try {
                            if (j7.this.f6955f) {
                                j7.this.f6952c = System.currentTimeMillis();
                                j7 j7Var3 = j7.this;
                                j7Var3.f6953d = j7Var3.f6954e;
                            } else {
                                j7.this.f6951b = null;
                            }
                            throw th5;
                        } catch (Throwable th6) {
                            throw th6;
                        }
                    }
                }
            }
        }
    }

    private j7(com.applovin.impl.sdk.l lVar, Runnable runnable) {
        this.f6950a = lVar;
        this.f6956g = runnable;
    }

    public static j7 a(long j, com.applovin.impl.sdk.l lVar, Runnable runnable) {
        return a(j, false, lVar, runnable);
    }

    public static j7 a(long j, boolean z10, com.applovin.impl.sdk.l lVar, Runnable runnable) {
        if (j < 0) {
            throw new IllegalArgumentException(androidx.appcompat.app.s.e("Cannot create a scheduled timer. Invalid fire time passed in: ", j, "."));
        }
        if (runnable == null) {
            throw new IllegalArgumentException("Cannot create a scheduled timer. Runnable is null.");
        }
        j7 j7Var = new j7(lVar, runnable);
        j7Var.f6952c = System.currentTimeMillis();
        j7Var.f6953d = j;
        j7Var.f6955f = z10;
        j7Var.f6954e = j;
        try {
            j7Var.f6951b = new Timer();
            j7Var.a(j7Var.b(), j, z10, j7Var.f6954e);
            return j7Var;
        } catch (OutOfMemoryError e10) {
            lVar.Q();
            if (com.applovin.impl.sdk.p.a()) {
                lVar.Q().a("Timer", "Failed to create timer due to OOM error", e10);
            }
            return j7Var;
        }
    }

    private void a(TimerTask timerTask, long j, boolean z10, long j10) {
        if (z10) {
            this.f6951b.schedule(timerTask, j, j10);
        } else {
            this.f6951b.schedule(timerTask, j);
        }
    }

    private TimerTask b() {
        return new a();
    }

    public void a() {
        synchronized (this.f6958i) {
            Timer timer = this.f6951b;
            if (timer != null) {
                try {
                    timer.cancel();
                    this.f6951b = null;
                } catch (Throwable th2) {
                    try {
                        com.applovin.impl.sdk.l lVar = this.f6950a;
                        if (lVar != null) {
                            lVar.Q();
                            if (com.applovin.impl.sdk.p.a()) {
                                this.f6950a.Q();
                                if (com.applovin.impl.sdk.p.a()) {
                                    this.f6950a.Q().a("Timer", "Encountered error while cancelling timer", th2);
                                }
                            }
                        }
                        this.f6951b = null;
                    } catch (Throwable th3) {
                        this.f6951b = null;
                        this.f6957h = 0L;
                        throw th3;
                    }
                }
                this.f6957h = 0L;
            }
        }
    }

    public long c() {
        if (this.f6951b == null) {
            return this.f6953d - this.f6957h;
        }
        return this.f6953d - (System.currentTimeMillis() - this.f6952c);
    }

    public void d() {
        synchronized (this.f6958i) {
            Timer timer = this.f6951b;
            if (timer != null) {
                try {
                    timer.cancel();
                    this.f6957h = Math.max(1L, System.currentTimeMillis() - this.f6952c);
                    this.f6951b = null;
                } catch (Throwable th2) {
                    try {
                        com.applovin.impl.sdk.l lVar = this.f6950a;
                        if (lVar != null) {
                            lVar.Q();
                            if (com.applovin.impl.sdk.p.a()) {
                                this.f6950a.Q();
                                if (com.applovin.impl.sdk.p.a()) {
                                    this.f6950a.Q().a("Timer", "Encountered error while pausing timer", th2);
                                }
                            }
                        }
                        this.f6951b = null;
                    } catch (Throwable th3) {
                        this.f6951b = null;
                        throw th3;
                    }
                }
            }
        }
    }

    public void e() {
        j7 j7Var;
        synchronized (this.f6958i) {
            try {
                try {
                    long j = this.f6957h;
                    if (j > 0) {
                        try {
                            long j10 = this.f6953d - j;
                            this.f6953d = j10;
                            if (j10 < 0) {
                                this.f6953d = 0L;
                            }
                            this.f6951b = new Timer();
                            j7Var = this;
                            try {
                                j7Var.a(b(), this.f6953d, this.f6955f, this.f6954e);
                                j7Var.f6952c = System.currentTimeMillis();
                                j7Var.f6957h = 0L;
                            } catch (Throwable th2) {
                                th = th2;
                                try {
                                    com.applovin.impl.sdk.l lVar = j7Var.f6950a;
                                    if (lVar != null) {
                                        lVar.Q();
                                        if (com.applovin.impl.sdk.p.a()) {
                                            j7Var.f6950a.Q();
                                            if (com.applovin.impl.sdk.p.a()) {
                                                j7Var.f6950a.Q().a("Timer", "Encountered error while resuming timer", th);
                                            }
                                        }
                                    }
                                    j7Var.f6957h = 0L;
                                } catch (Throwable th3) {
                                    j7Var.f6957h = 0L;
                                    throw th3;
                                }
                            }
                        } catch (Throwable th4) {
                            th = th4;
                            j7Var = this;
                        }
                    }
                } catch (Throwable th5) {
                    th = th5;
                    throw th;
                }
            } catch (Throwable th6) {
                th = th6;
                throw th;
            }
        }
    }
}
