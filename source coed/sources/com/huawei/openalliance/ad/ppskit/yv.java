package com.huawei.openalliance.ad.ppskit;

import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class yv {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f20267b = "RewardTimer";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static yv f20268g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final byte[] f20269h = new byte[0];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f20271c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f20272d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f20273e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f20274f;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private List<ym> f20275i = new ArrayList();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f20270a = false;

    private yv() {
    }

    public static yv a() {
        return h();
    }

    private static yv h() {
        yv yvVar;
        synchronized (f20269h) {
            try {
                if (f20268g == null) {
                    f20268g = new yv();
                }
                yvVar = f20268g;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return yvVar;
    }

    private void i() {
        for (int i10 = 0; i10 < this.f20275i.size(); i10++) {
            this.f20275i.get(i10).s();
        }
    }

    private void j() {
        for (int i10 = 0; i10 < this.f20275i.size(); i10++) {
            this.f20275i.get(i10).t();
        }
    }

    private void k() {
        for (int i10 = 0; i10 < this.f20275i.size(); i10++) {
            this.f20275i.get(i10).u();
        }
    }

    public void a(int i10) {
        this.f20271c = i10;
        this.f20273e = i10;
    }

    public void a(ym ymVar) {
        this.f20275i.add(ymVar);
    }

    public void a(boolean z10) {
        this.f20270a = z10;
    }

    public int b() {
        return this.f20271c;
    }

    public void b(int i10) {
        this.f20272d = i10;
        this.f20274f = i10;
    }

    public void b(ym ymVar) {
        this.f20275i.remove(ymVar);
    }

    public int c() {
        return this.f20273e;
    }

    public int d() {
        return this.f20272d;
    }

    public int e() {
        return this.f20274f;
    }

    public void f() {
        this.f20275i.clear();
    }

    public void g() {
        if (this.f20270a) {
            lw.a(f20267b, "oneMississippi stop.");
            return;
        }
        int i10 = this.f20273e - 1;
        this.f20273e = i10;
        if (i10 <= 0) {
            lw.a(f20267b, "reward time reached.");
            j();
        }
        int i11 = this.f20274f - 1;
        this.f20274f = i11;
        if (i11 <= 0) {
            lw.a(f20267b, "close btn show time reached.");
            k();
        }
        i();
    }
}
