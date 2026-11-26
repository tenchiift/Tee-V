package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdEventReport;
import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class hd extends gt {
    public hd() {
        super("rptAppInstallEvt");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        AdEventReport adEventReport = (AdEventReport) bq.a(str3, AdEventReport.class, new Class[0]);
        ve veVarA = a(context, str, str2, adEventReport);
        veVarA.a(adEventReport.f(), (Integer) null, (String) null, adEventReport.x(), (String) null);
        new ao(context).a(veVarA.a(), adEventReport.x());
        b(dVar);
    }
}
