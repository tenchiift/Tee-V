package com.huawei.openalliance.ad.ppskit;

import android.content.Context;

/* JADX INFO: loaded from: classes3.dex */
public class ho extends hp {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16083a = "AppDayFcRule";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private kl f16084b;

    public ho(Context context) {
        this.f16084b = com.huawei.openalliance.ad.ppskit.handlers.af.a(context);
    }

    @Override // com.huawei.openalliance.ad.ppskit.hp
    public boolean a(String str) {
        String strB = com.huawei.openalliance.ad.ppskit.utils.ay.b("yyyy-MM-dd");
        int iJ = this.f16084b.j(str);
        if (!strB.equals(this.f16084b.t(str)) || iJ <= 0 || this.f16084b.u(str) < iJ) {
            return b(str);
        }
        lw.b(f16083a, "disturb is triggered");
        return true;
    }
}
