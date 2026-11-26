package com.huawei.openalliance.ad.ppskit;

/* JADX INFO: loaded from: classes3.dex */
public class xz {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private boolean f20257a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private boolean f20258b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private String f20259c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Integer f20260d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Integer f20261e;

    public xz(boolean z10, boolean z11, String str) {
        this.f20261e = 0;
        this.f20257a = z10;
        this.f20258b = z11;
        this.f20259c = str;
    }

    public xz(boolean z10, boolean z11, String str, int i10) {
        this(z10, z11, str);
        this.f20260d = Integer.valueOf(i10);
    }

    public xz(boolean z10, boolean z11, String str, int i10, int i11) {
        this(z10, z11, str);
        this.f20260d = Integer.valueOf(i10);
        this.f20261e = Integer.valueOf(i11);
    }

    public void a(Integer num) {
        this.f20261e = num;
    }

    public boolean a() {
        return this.f20257a;
    }

    public boolean b() {
        return this.f20258b;
    }

    public String c() {
        return this.f20259c;
    }

    public Integer d() {
        return this.f20260d;
    }

    public Integer e() {
        return this.f20261e;
    }
}
