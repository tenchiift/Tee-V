package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AnalysisEventReport;
import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class fm extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15712b = "CmdReportEventFullScrnNotify";

    public fm() {
        super(ez.aK);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        AnalysisEventReport analysisEventReport = (AnalysisEventReport) bq.b(str3, AnalysisEventReport.class, new Class[0]);
        ao aoVar = new ao(context);
        String strL = analysisEventReport.l();
        String strM = analysisEventReport.m();
        String strG = analysisEventReport.g();
        ax axVar = new ax();
        axVar.d(analysisEventReport.h());
        axVar.e(analysisEventReport.i());
        String str4 = TextUtils.isEmpty(strM) ? str : strM;
        aoVar.a(str4, !TextUtils.isEmpty(strL) ? r.a(context, str4, strL, analysisEventReport.o(), analysisEventReport.p(), analysisEventReport.q()) : null, strG, axVar);
        b(dVar);
    }
}
