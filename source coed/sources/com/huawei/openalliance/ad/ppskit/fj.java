package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AnalysisEventReport;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class fj extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15711b = "CmdReportArLandingPageResult";

    public fj() {
        super("rptArLandingPageResult");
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
        aoVar.b(str2);
        String strL = analysisEventReport.l();
        String strG = analysisEventReport.g();
        String strM = analysisEventReport.m();
        String strN = analysisEventReport.n();
        TextUtils.isEmpty(strM);
        if (!TextUtils.isEmpty(strN)) {
            str2 = strN;
        }
        aoVar.b(str2);
        if (TextUtils.isEmpty(strL)) {
            str4 = str;
            contentRecordA = null;
        } else {
            str4 = str;
            contentRecordA = r.a(context, str4, analysisEventReport.l(), analysisEventReport.o(), analysisEventReport.p(), analysisEventReport.q());
        }
        aoVar.e(str4, contentRecordA, strG);
        b(dVar);
    }
}
