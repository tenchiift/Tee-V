package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdEventReport;
import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class hh extends gt {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f16080b = "CmdReportVastVideoProgressMonitor";

    public hh() {
        super("rptVastProgress");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        AdEventReport adEventReport = (AdEventReport) bq.a(str3, AdEventReport.class, new Class[0]);
        String strX = adEventReport.x();
        lw.b(f16080b, "report vast video monitor, type: %s", strX);
        ve veVarA = a(context, str, str2, adEventReport);
        if ("firstQuartile".equalsIgnoreCase(strX)) {
            veVarA.q();
            return;
        }
        if ("midpoint".equalsIgnoreCase(strX)) {
            veVarA.r();
            return;
        }
        if ("thirdQuartile".equalsIgnoreCase(strX)) {
            veVarA.s();
            return;
        }
        if ("start".equalsIgnoreCase(strX)) {
            veVarA.t();
        } else if ("complete".equalsIgnoreCase(strX)) {
            veVarA.u();
        } else {
            lw.b(f16080b, "unsupported monitor");
        }
    }
}
