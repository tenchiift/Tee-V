package com.huawei.openalliance.ad.ppskit;

/* JADX INFO: loaded from: classes3.dex */
public class ly {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16782a = "HiAdKitLog";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f16783b = "HiAdKit.";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f16784c = 15;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static mc f16785d = md.a();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private String f16787f;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f16786e = 4;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f16788g = false;

    private me c(int i10, String str, String str2) {
        me meVar = new me(this.f16787f, i10, str);
        meVar.a(str2);
        return meVar;
    }

    public void a(int i10, String str, String str2) {
        this.f16786e = i10;
        this.f16787f = str2;
        f16785d.a(str, f16782a);
        this.f16788g = true;
    }

    public void a(int i10, String str, String str2, Throwable th2) {
        if (th2 != null) {
            a(i10);
        }
    }

    public void a(int i10, String str, Throwable th2) {
        if (th2 != null) {
            a(i10);
        }
    }

    public void a(String str, String str2) {
        f16785d.a(c(4, str, str2), 4, str);
    }

    public boolean a(int i10) {
        return this.f16788g && i10 >= this.f16786e;
    }

    public void b(int i10, String str, String str2) {
        if (a(i10)) {
            String strE = androidx.appcompat.widget.y.e(f16783b, str);
            f16785d.a(c(i10, strE, str2), i10, strE);
        }
    }
}
