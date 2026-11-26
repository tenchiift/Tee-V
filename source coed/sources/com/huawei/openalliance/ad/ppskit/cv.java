package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdEventReport;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class cv extends bk {
    public cv() {
        super(ez.aO);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        AdEventReport adEventReport = (AdEventReport) bq.a(str3, AdEventReport.class, new Class[0]);
        String strT = adEventReport.t();
        ContentRecord contentRecordA = r.a(context, TextUtils.isEmpty(strT) ? str : strT, adEventReport.a(), adEventReport.O(), adEventReport.P(), adEventReport.N());
        tw twVar = new tw(context);
        twVar.a(contentRecordA);
        twVar.a();
        b(dVar);
    }
}
