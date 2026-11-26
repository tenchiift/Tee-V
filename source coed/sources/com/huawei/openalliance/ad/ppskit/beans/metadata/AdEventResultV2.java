package com.huawei.openalliance.ad.ppskit.beans.metadata;

import com.huawei.openalliance.ad.ppskit.beans.base.RspBean;

/* JADX INFO: loaded from: classes3.dex */
public class AdEventResultV2 extends RspBean {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f14012c;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private String f14013s;

    public String a() {
        return this.f14013s;
    }

    public void a(int i10) {
        this.f14012c = i10;
    }

    public void a(String str) {
        this.f14013s = str;
    }

    public int b() {
        return this.f14012c;
    }
}
