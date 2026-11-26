package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.inner.AnalysisEventReport;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class fn extends bk {
    public fn() {
        super("rptExLinkedEvent");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        AnalysisEventReport analysisEventReport = (AnalysisEventReport) bq.a(str3, AnalysisEventReport.class, new Class[0]);
        ao aoVar = new ao(context);
        aoVar.b(str2);
        AdContentData adContentDataD = analysisEventReport.d();
        String strL = analysisEventReport.l();
        String strG = analysisEventReport.g();
        String strE = analysisEventReport.e();
        long jK = analysisEventReport.k();
        ContentRecord contentRecordA = adContentDataD != null ? r.a(context, str, analysisEventReport.l(), analysisEventReport.o(), analysisEventReport.p(), analysisEventReport.q()) : null;
        if (contentRecordA != null) {
            contentRecordA.C(adContentDataD.X());
        }
        aoVar.a(str, strL, strG, jK, contentRecordA, strE);
        b(dVar);
    }
}
