package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdEventReport;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;

/* JADX INFO: loaded from: classes3.dex */
public abstract class gt extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15756b = "BaseCmdReportEvent";

    public gt(String str) {
        super(str);
    }

    public ve a(Context context, String str, String str2, AdEventReport adEventReport) {
        if (!TextUtils.isEmpty(adEventReport.t())) {
            str = adEventReport.t();
        }
        String str3 = str;
        if (!TextUtils.isEmpty(adEventReport.u())) {
            str2 = adEventReport.u();
        }
        ContentRecord contentRecordA = r.a(context, str3, adEventReport.a(), adEventReport.O(), adEventReport.P(), adEventReport.N());
        if (contentRecordA != null) {
            contentRecordA.B(str2);
            contentRecordA.c(adEventReport.s());
            contentRecordA.C(adEventReport.w());
            contentRecordA.G(adEventReport.A());
            contentRecordA.g(adEventReport.K());
        }
        ti tiVar = new ti(context, ws.a(context, adEventReport.b()));
        tiVar.a(contentRecordA);
        return tiVar;
    }
}
