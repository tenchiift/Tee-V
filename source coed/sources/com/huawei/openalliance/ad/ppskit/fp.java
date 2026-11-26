package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AnalysisEventReport;
import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class fp extends bk {
    public fp() {
        super("rptInnerErrorEvent");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        AnalysisEventReport analysisEventReport = (AnalysisEventReport) bq.a(str3, AnalysisEventReport.class, new Class[0]);
        if (analysisEventReport == null) {
            return;
        }
        av avVar = new av(context);
        avVar.b(str2);
        avVar.a(str, analysisEventReport.g(), analysisEventReport.h(), analysisEventReport.c(), analysisEventReport.b(), (String) null, analysisEventReport.i());
        b(dVar);
    }
}
