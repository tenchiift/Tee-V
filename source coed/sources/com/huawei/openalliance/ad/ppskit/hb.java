package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdEventReport;
import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class hb extends gt {
    public hb() {
        super("rptIntentOpenEvt");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        AdEventReport adEventReport = (AdEventReport) bq.a(str3, AdEventReport.class, new Class[0]);
        ve veVarA = a(context, str, str2, adEventReport);
        String strH = adEventReport.h();
        if (strH != null) {
            veVarA.a(strH, adEventReport.q(), adEventReport.r());
        }
        b(dVar);
    }
}
