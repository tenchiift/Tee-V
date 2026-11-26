package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AnalysisEventReport;
import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class fo extends gt {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15713b = "cmdReportImageLoadFailedEvent";

    public fo() {
        super("rptImageLoadFailedEvent");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        lw.a(f15713b, f15713b);
        AnalysisEventReport analysisEventReport = (AnalysisEventReport) bq.a(str3, AnalysisEventReport.class, new Class[0]);
        if (analysisEventReport == null) {
            return;
        }
        ao aoVar = new ao(context);
        String strL = analysisEventReport.l();
        String strM = analysisEventReport.m();
        String strN = analysisEventReport.n();
        TextUtils.isEmpty(strM);
        if (!TextUtils.isEmpty(strN)) {
            str2 = strN;
        }
        aoVar.b(str2);
        aoVar.a(analysisEventReport.b(), analysisEventReport.g(), !TextUtils.isEmpty(strL) ? r.a(context, str, analysisEventReport.l(), analysisEventReport.o(), analysisEventReport.p(), analysisEventReport.q()) : null, false, "unKnown");
        b(dVar);
    }
}
