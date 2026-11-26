package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.inner.AnalysisEventReport;
import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class ff extends bk {
    public ff() {
        super(ez.E);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        AnalysisEventReport analysisEventReport = (AnalysisEventReport) bq.a(str3, AnalysisEventReport.class, new Class[0]);
        ao aoVar = new ao(context);
        aoVar.b(str2);
        AdContentData adContentDataD = analysisEventReport.d();
        if (adContentDataD != null) {
            aoVar.a(str, analysisEventReport.a(), analysisEventReport.b(), analysisEventReport.c(), r.a(context, str, adContentDataD.i(), adContentDataD.aw(), adContentDataD.h(), adContentDataD.av()));
        }
        b(dVar);
    }
}
