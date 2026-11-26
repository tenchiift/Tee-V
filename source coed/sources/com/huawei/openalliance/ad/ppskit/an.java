package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.beans.inner.AnalysisEventReport;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class an {
    private static AnalysisEventReport a(ContentRecord contentRecord) {
        AnalysisEventReport analysisEventReport = new AnalysisEventReport();
        if (contentRecord != null) {
            analysisEventReport.f(contentRecord.h());
            analysisEventReport.g(contentRecord.ac());
            analysisEventReport.i(contentRecord.aU());
            analysisEventReport.h(contentRecord.aj());
            analysisEventReport.j(contentRecord.g());
            analysisEventReport.c(contentRecord.aV());
        }
        return analysisEventReport;
    }

    private static AnalysisEventReport a(ContentRecord contentRecord, long j, long j10) {
        AnalysisEventReport analysisEventReportA = a(contentRecord);
        analysisEventReportA.b(j);
        analysisEventReportA.c(j10);
        return analysisEventReportA;
    }

    public static void a(Context context, int i10, String str, String str2, String str3) {
        AnalysisEventReport analysisEventReport = new AnalysisEventReport();
        analysisEventReport.b(i10);
        analysisEventReport.c(str);
        analysisEventReport.d(str2);
        analysisEventReport.e(str3);
        le.b(context).a("rptReqAgPendingIntent", bq.b(analysisEventReport), null, null);
    }

    public static void a(Context context, ContentRecord contentRecord, int i10) {
        AnalysisEventReport analysisEventReportA = a(contentRecord);
        analysisEventReportA.b(i10);
        le.b(context).a(ez.aV, bq.b(analysisEventReportA), null, null);
    }

    public static void a(Context context, ContentRecord contentRecord, long j, long j10) {
        le.b(context).a("rptVideoStartCostTime", bq.b(a(contentRecord, j, j10)), null, null);
    }

    public static void a(Context context, ContentRecord contentRecord, long j, long j10, int i10) {
        AnalysisEventReport analysisEventReportA = a(contentRecord, j, j10);
        analysisEventReportA.c(String.valueOf(i10));
        le.b(context).a(ez.f15647ag, bq.b(analysisEventReportA), null, null);
    }

    public static void a(Context context, ContentRecord contentRecord, String str, ax axVar) {
        AnalysisEventReport analysisEventReportA = a(contentRecord);
        analysisEventReportA.c(str);
        if (axVar != null) {
            analysisEventReportA.d(axVar.e());
            analysisEventReportA.e(axVar.f());
        }
        le.b(context).a(ez.aK, bq.b(analysisEventReportA), null, null);
    }
}
