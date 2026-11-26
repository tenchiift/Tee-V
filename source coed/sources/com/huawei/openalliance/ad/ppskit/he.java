package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdEventReport;
import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class he extends gt {
    public he() {
        super("reportShowEvent");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        AdEventReport adEventReport = (AdEventReport) bq.a(str3, AdEventReport.class, new Class[0]);
        ve veVarA = a(context, str, str2, adEventReport);
        if (adEventReport.c()) {
            tg tgVar = new tg();
            tgVar.b(adEventReport.Q());
            tgVar.a(adEventReport.R());
            veVarA.a(adEventReport.d().longValue(), adEventReport.e().intValue(), tgVar);
        } else if (adEventReport.h() != null && "easterEggImp".equals(adEventReport.h())) {
            veVarA.b(adEventReport);
        } else if (adEventReport.h() == null || !"interactImp".equals(adEventReport.h())) {
            veVarA.a(adEventReport);
        } else {
            veVarA.c(adEventReport);
        }
        b(dVar);
    }
}
