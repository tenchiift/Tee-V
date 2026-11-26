package com.huawei.openalliance.ad.ppskit;

/* JADX INFO: loaded from: classes3.dex */
public class lr {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f16751a = "true";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String f16752b = "false";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f16753c = "LinkedAdConfiguration";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f16754d = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private String f16755e = null;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f16756f = 0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private String f16757g = "n";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f16758h = false;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private String f16759i;

    public int a() {
        return this.f16756f;
    }

    public void a(int i10) {
        this.f16756f = i10;
    }

    public void a(String str) {
        this.f16757g = str;
    }

    public void a(boolean z10) {
        lw.a(f16753c, "set enableDirectReturnVideoAd is %s", Boolean.valueOf(z10));
        this.f16758h = z10;
    }

    public String b() {
        return this.f16757g;
    }

    public void b(int i10) {
        lw.a(f16753c, "setLinkedVideoMode %s", Integer.valueOf(i10));
        this.f16754d = i10;
    }

    public void b(String str) {
        this.f16755e = str;
    }

    public void c(String str) {
        this.f16759i = str;
    }

    public boolean c() {
        lw.a(f16753c, "get enableDirectReturnVideoAd is %s", Boolean.valueOf(this.f16758h));
        return this.f16758h;
    }

    public int d() {
        return this.f16754d;
    }

    public String e() {
        return this.f16755e;
    }

    public String f() {
        return this.f16759i;
    }
}
