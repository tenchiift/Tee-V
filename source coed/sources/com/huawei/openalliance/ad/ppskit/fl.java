package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AnalysisEventReport;
import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class fl extends bk {
    public fl() {
        super("rptFeedbackAction");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        AnalysisEventReport analysisEventReport = (AnalysisEventReport) bq.b(str3, AnalysisEventReport.class, new Class[0]);
        if (analysisEventReport == null) {
            return;
        }
        aw awVar = new aw(context);
        String strL = analysisEventReport.l();
        String strM = analysisEventReport.m();
        String strG = analysisEventReport.g();
        if (TextUtils.isEmpty(strM)) {
            strM = str;
        }
        awVar.c(strM, !TextUtils.isEmpty(strL) ? r.a(context, str, analysisEventReport.l(), analysisEventReport.o(), analysisEventReport.p(), analysisEventReport.q()) : null, strG);
        b(dVar);
    }
}
