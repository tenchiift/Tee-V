package com.huawei.openalliance.ad.ppskit.beans.apidesign;

import com.huawei.openalliance.ad.ppskit.annotations.a;

/* JADX INFO: loaded from: classes3.dex */
public class ApiAdSourceInfo {
    private int dp;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private String f14001n;

    @a
    private String u;

    public String a() {
        return this.u;
    }

    public void a(int i10) {
        this.dp = i10;
    }

    public void a(String str) {
        this.u = str;
    }

    public String b() {
        return this.f14001n;
    }

    public void b(String str) {
        this.f14001n = str;
    }

    public int c() {
        return this.dp;
    }
}
