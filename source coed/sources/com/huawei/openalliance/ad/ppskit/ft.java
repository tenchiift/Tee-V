package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;

/* JADX INFO: loaded from: classes3.dex */
public class ft extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15716b = "CmdReportSplashAdTagClick";

    public ft() {
        super("rptSplashAdTagClick");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        aw awVar = new aw(context);
        awVar.b(str2);
        awVar.a(str, am.bv, "", "", "");
        b(dVar);
    }
}
