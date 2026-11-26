package com.huawei.openalliance.ad.ppskit;

import android.content.Context;

/* JADX INFO: loaded from: classes3.dex */
public abstract class wq implements wz {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected Context f20113a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private kb f20114b;

    public wq(Context context) {
        this.f20113a = context.getApplicationContext();
        this.f20114b = com.huawei.openalliance.ad.ppskit.handlers.r.a(context);
    }

    private void a(long j) {
        this.f20114b.a(com.huawei.openalliance.ad.ppskit.utils.ay.d() - j, a());
    }

    @Override // com.huawei.openalliance.ad.ppskit.wz
    public void b(String str) {
    }

    @Override // com.huawei.openalliance.ad.ppskit.wz
    public void c(String str) {
    }

    @Override // com.huawei.openalliance.ad.ppskit.wz
    public void d(String str) {
        a(a(str));
    }
}
