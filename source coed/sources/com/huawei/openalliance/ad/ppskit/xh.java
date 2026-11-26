package com.huawei.openalliance.ad.ppskit;

/* JADX INFO: loaded from: classes3.dex */
public class xh {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20144a = "xh";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final byte[] f20145b = new byte[0];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static xh f20146c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f20147d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f20148e = 0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f20149f = true;

    public xh(int i10) {
        this.f20147d = i10;
    }

    public static xh a(int i10) {
        xh xhVar;
        synchronized (f20145b) {
            try {
                if (f20146c == null) {
                    f20146c = new xh(i10);
                }
                xhVar = f20146c;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return xhVar;
    }

    public synchronized void a() {
        try {
            int i10 = this.f20148e + 1;
            this.f20148e = i10;
            if (i10 > this.f20147d) {
                this.f20149f = false;
            }
            lw.b(f20144a, "failure count: " + this.f20148e);
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public synchronized void a(String str) {
        try {
            if (xi.b(str)) {
                b();
            } else {
                a();
            }
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public synchronized void b() {
        try {
            int i10 = this.f20148e - 1;
            this.f20148e = i10;
            if (i10 < 0) {
                this.f20148e = 0;
            }
            lw.b(f20144a, "failure count: " + this.f20148e);
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public synchronized boolean c() {
        return this.f20149f;
    }
}
