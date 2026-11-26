package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AnalysisEventReport;
import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class fk extends bk {
    public fk() {
        super("rptDynamicLoaderResult");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        AnalysisEventReport analysisEventReport = (AnalysisEventReport) bq.a(str3, AnalysisEventReport.class, new Class[0]);
        if (analysisEventReport == null) {
            return;
        }
        av avVar = new av(context);
        avVar.b(str2);
        int iB = analysisEventReport.b();
        long j = analysisEventReport.j();
        String strG = analysisEventReport.g();
        String strH = analysisEventReport.h();
        String strI = analysisEventReport.i();
        if (iB == 0) {
            avVar.a(str, strG, strH, j);
        } else {
            avVar.a(str, strG, strH, iB, strI);
        }
        b(dVar);
    }
}
