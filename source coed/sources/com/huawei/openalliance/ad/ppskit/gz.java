package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdEventReport;
import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class gz extends gt {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15758b = "CmdReportCloseEvent";

    public gz() {
        super("rptCloseEvt");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        lw.a(f15758b, f15758b);
        AdEventReport adEventReport = (AdEventReport) bq.a(str3, AdEventReport.class, new Class[0]);
        ve veVarA = a(context, str, str2, adEventReport);
        if (adEventReport.h() == null || !"easterEggClose".equals(adEventReport.h())) {
            veVarA.a(adEventReport.m(), adEventReport.n(), adEventReport.p(), adEventReport.J());
        } else {
            veVarA.b(adEventReport.m(), adEventReport.n());
        }
        b(dVar);
    }
}
