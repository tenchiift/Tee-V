package com.huawei.openalliance.ad.ppskit.beans.apidesign;

import com.huawei.openalliance.ad.ppskit.annotations.a;

/* JADX INFO: loaded from: classes3.dex */
public class ApiImageInfo {
    private int chf;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f14003h;
    private String hsh;

    @a
    private String u;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private int f14004w;

    public String a() {
        return this.u;
    }

    public void a(int i10) {
        this.f14003h = i10;
    }

    public void a(Integer num) {
        this.f14004w = num.intValue();
    }

    public void a(String str) {
        this.u = str;
    }

    public int b() {
        return this.f14004w;
    }

    public void b(int i10) {
        this.chf = i10;
    }

    public void b(String str) {
        this.hsh = str;
    }

    public int c() {
        return this.f14003h;
    }

    public String d() {
        return this.hsh;
    }

    public int e() {
        return this.chf;
    }
}
