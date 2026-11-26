package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AnalysisEventReport;
import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class fq extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15714b = "CmdReportNoCachePlayInCacheMode";

    public fq() {
        super(ez.aV);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        AnalysisEventReport analysisEventReport = (AnalysisEventReport) bq.a(str3, AnalysisEventReport.class, new Class[0]);
        if (analysisEventReport == null) {
            return;
        }
        lw.b(f15714b, "execute");
        ao aoVar = new ao(context);
        String strL = analysisEventReport.l();
        String strN = analysisEventReport.n();
        String strM = analysisEventReport.m();
        if (!TextUtils.isEmpty(strN)) {
            str2 = strN;
        }
        String str4 = TextUtils.isEmpty(strM) ? str : strM;
        aoVar.b(str2);
        aoVar.a(!TextUtils.isEmpty(strL) ? r.a(context, str4, analysisEventReport.l(), analysisEventReport.o(), analysisEventReport.p(), analysisEventReport.q()) : null, analysisEventReport.c());
        b(dVar);
    }
}
