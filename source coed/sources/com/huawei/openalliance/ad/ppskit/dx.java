package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;

/* JADX INFO: loaded from: classes3.dex */
public class dx extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15541b = "CmdReportSettingConfirmResult";

    public dx() {
        super(fc.f15682c);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(final Context context, String str, String str2, String str3, d dVar) {
        com.huawei.openalliance.ad.ppskit.utils.r.b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.dx.1
            @Override // java.lang.Runnable
            public void run() {
                new td(context).b();
            }
        });
    }
}
