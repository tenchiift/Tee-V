package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.inner.AnalysisEventReport;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class fv extends bk {
    public fv() {
        super(ez.ay);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        String str4;
        ContentRecord contentRecordA;
        AnalysisEventReport analysisEventReport = (AnalysisEventReport) bq.a(str3, AnalysisEventReport.class, new Class[0]);
        ao aoVar = new ao(context);
        aoVar.b(str2);
        AdContentData adContentDataD = analysisEventReport.d();
        if (adContentDataD != null) {
            str4 = str;
            contentRecordA = r.a(context, str4, analysisEventReport.l(), analysisEventReport.o(), analysisEventReport.p(), analysisEventReport.q());
        } else {
            str4 = str;
            contentRecordA = null;
        }
        if (contentRecordA != null) {
            contentRecordA.C(adContentDataD.X());
            contentRecordA.d(adContentDataD.ak());
        }
        aoVar.a(str4, contentRecordA, analysisEventReport.b(), false);
        b(dVar);
    }
}
