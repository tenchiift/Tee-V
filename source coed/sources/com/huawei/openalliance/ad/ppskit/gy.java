package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdEventReport;
import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class gy extends gt {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15757b = "CmdReportClickPlayEvent";

    public gy() {
        super("reportClickPlayEvent");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        lw.a(f15757b, f15757b);
        a(context, str, str2, (AdEventReport) bq.a(str3, AdEventReport.class, new Class[0])).p();
        b(dVar);
    }
}
