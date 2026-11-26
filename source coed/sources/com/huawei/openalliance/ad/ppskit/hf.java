package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdEventReport;
import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class hf extends gt {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f16079b = "CmdReportShowStartEvent";

    public hf() {
        super("reportShowStartEvent");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        AdEventReport adEventReport = (AdEventReport) bq.a(str3, AdEventReport.class, new Class[0]);
        a(context, str, str2, adEventReport).a(adEventReport.F(), adEventReport.B());
        b(dVar);
        try {
            new cv().a(context, str, str2, str3, null);
        } catch (Throwable th2) {
            lw.c(f16079b, "preloadWebView error, %s", th2.getClass().getSimpleName());
        }
    }
}
