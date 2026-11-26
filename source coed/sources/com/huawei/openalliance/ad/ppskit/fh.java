package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AnalysisEventReport;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.download.app.AppDownloadTask;
import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class fh extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15709b = "CmdReportAgApiCalledEvent";

    public fh() {
        this("rptAgApiCalledEvt");
    }

    public fh(String str) {
        super(str);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        ContentRecord contentRecord;
        String str4;
        String strT;
        AnalysisEventReport analysisEventReport = (AnalysisEventReport) bq.a(str3, AnalysisEventReport.class, new Class[0]);
        if (analysisEventReport == null) {
            a(dVar);
            return;
        }
        int iC = analysisEventReport.c();
        String strG = analysisEventReport.g();
        String strH = analysisEventReport.h();
        String strI = analysisEventReport.i();
        if (TextUtils.isEmpty(strI)) {
            strI = "reqAgPendingIntent";
        }
        String str5 = strI;
        if (lw.a()) {
            lw.a(c(), "pending intent type: %s , agAppPkgName: %s", Integer.valueOf(iC), strG);
        }
        ao aoVar = new ao(context);
        AppDownloadTask appDownloadTaskA = com.huawei.openalliance.ad.ppskit.download.app.g.a(context).a(strG);
        if (appDownloadTaskA != null) {
            ve veVarR = appDownloadTaskA.R();
            ContentRecord contentRecordA = veVarR != null ? veVarR.a() : null;
            String strAn = appDownloadTaskA.an();
            strT = appDownloadTaskA.T();
            contentRecord = contentRecordA;
            str4 = strAn;
        } else {
            contentRecord = null;
            str4 = null;
            strT = null;
        }
        aoVar.a(str, strG, contentRecord, strH, iC, str5, str4, strT);
        b(dVar);
    }

    public String c() {
        return f15709b;
    }
}
