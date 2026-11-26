package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.inner.AnalysisEventReport;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class fs extends bk {
    public fs() {
        super(ez.f15641aa);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        ContentRecord contentRecord;
        String strX;
        AnalysisEventReport analysisEventReport = (AnalysisEventReport) bq.a(str3, AnalysisEventReport.class, new Class[0]);
        String strValueOf = String.valueOf(analysisEventReport.c());
        av avVar = new av(context);
        avVar.b(str2);
        AdContentData adContentDataD = analysisEventReport.d();
        String strG = analysisEventReport.g();
        int iC = adContentDataD == null ? 1 : adContentDataD.c();
        if (adContentDataD == null || TextUtils.isEmpty(adContentDataD.i())) {
            contentRecord = null;
            strX = strG;
        } else {
            ContentRecord contentRecordA = r.a(context, str, analysisEventReport.l(), analysisEventReport.o(), analysisEventReport.p(), analysisEventReport.q());
            strX = adContentDataD.X();
            contentRecordA.d(adContentDataD.ak());
            contentRecord = contentRecordA;
        }
        avVar.a(str, analysisEventReport.b(), strX, strValueOf, 0, analysisEventReport.h(), iC, contentRecord);
        b(dVar);
    }
}
