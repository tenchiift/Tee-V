package com.huawei.openalliance.ad.ppskit;

import android.content.Context;

/* JADX INFO: loaded from: classes3.dex */
public class wx extends wq {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private wy f20132b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f20133c;

    public wx(Context context, int i10) {
        super(context);
        this.f20132b = new wo(context);
        this.f20133c = i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.wz
    public int a() {
        return this.f20133c;
    }

    @Override // com.huawei.openalliance.ad.ppskit.wz
    public long a(String str) {
        return com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f20113a).l(str);
    }

    @Override // com.huawei.openalliance.ad.ppskit.wq, com.huawei.openalliance.ad.ppskit.wz
    public void b(String str) {
        this.f20132b.b(str);
    }

    @Override // com.huawei.openalliance.ad.ppskit.wq, com.huawei.openalliance.ad.ppskit.wz
    public void c(String str) {
        this.f20132b.a(str);
    }
}
