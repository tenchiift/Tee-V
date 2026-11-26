package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdEventReport;
import com.huawei.openalliance.ad.ppskit.inter.data.MaterialClickInfo;
import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class gx extends gt {
    public gx() {
        super("rptClickEvent");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        AdEventReport adEventReport = (AdEventReport) bq.a(str3, AdEventReport.class, new Class[0]);
        int iIntValue = adEventReport.G() == null ? 0 : adEventReport.G().intValue();
        int iIntValue2 = adEventReport.H() != null ? adEventReport.H().intValue() : 0;
        int iIntValue3 = adEventReport.I() == null ? 1 : adEventReport.I().intValue();
        ve veVarA = a(context, str, str2, adEventReport);
        ul.a aVar = new ul.a();
        aVar.a(adEventReport.m()).b(adEventReport.n()).a(adEventReport.o()).a(Integer.valueOf(adEventReport.f() != null ? adEventReport.f().intValue() : 7)).a(MaterialClickInfo.a(adEventReport)).b(adEventReport.z()).c(iIntValue).d(iIntValue2).a(adEventReport.Z()).e(iIntValue3);
        veVarA.a(aVar.a());
        b(dVar);
    }
}
