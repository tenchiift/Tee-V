package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdEventReport;
import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class ha extends gt {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15759b = "CmdReportFeedbackEvent";

    public ha() {
        super("rptFeedbackEvt");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        AdEventReport adEventReport = (AdEventReport) bq.b(str3, AdEventReport.class, new Class[0]);
        if (adEventReport == null) {
            return;
        }
        String strX = adEventReport.x();
        ve veVarA = a(context, str, str2, adEventReport);
        try {
            if (2 == Integer.parseInt(strX)) {
                veVarA.b(adEventReport.M());
            } else if (1 == Integer.parseInt(strX) || 3 == Integer.parseInt(strX)) {
                veVarA.a(adEventReport.M());
            }
        } catch (Throwable th2) {
            lw.c(f15759b, "error: %s", th2.getClass().getSimpleName());
        }
        b(dVar);
    }
}
