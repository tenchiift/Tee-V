package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AnalysisEventReport;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class fx extends bk {
    public fx() {
        super("rptVideoStartCostTime");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        String str4;
        ContentRecord contentRecordA;
        AnalysisEventReport analysisEventReport = (AnalysisEventReport) bq.a(str3, AnalysisEventReport.class, new Class[0]);
        if (analysisEventReport == null) {
            return;
        }
        ao aoVar = new ao(context);
        String strL = analysisEventReport.l();
        String strM = analysisEventReport.m();
        String strN = analysisEventReport.n();
        if (TextUtils.isEmpty(strM)) {
            strM = str;
        }
        if (TextUtils.isEmpty(strN)) {
            strN = str2;
        }
        aoVar.b(strN);
        if (TextUtils.isEmpty(strL)) {
            str4 = strM;
            contentRecordA = null;
        } else {
            str4 = strM;
            contentRecordA = r.a(context, str4, analysisEventReport.l(), analysisEventReport.o(), analysisEventReport.p(), analysisEventReport.q());
        }
        aoVar.a(str4, contentRecordA, analysisEventReport.j(), analysisEventReport.k());
        b(dVar);
    }
}
