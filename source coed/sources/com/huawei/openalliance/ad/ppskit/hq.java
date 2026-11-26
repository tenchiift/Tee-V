package com.huawei.openalliance.ad.ppskit;

import android.content.Context;

/* JADX INFO: loaded from: classes3.dex */
public class hq extends hp {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16086a = "AppDayFcRule";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private kl f16087b;

    public hq(Context context) {
        this.f16087b = com.huawei.openalliance.ad.ppskit.handlers.af.a(context);
    }

    @Override // com.huawei.openalliance.ad.ppskit.hp
    public boolean a(String str) {
        if (this.f16087b.s(str) < com.huawei.openalliance.ad.ppskit.utils.ay.d()) {
            return b(str);
        }
        lw.b(f16086a, "disturb is triggered");
        return true;
    }
}
