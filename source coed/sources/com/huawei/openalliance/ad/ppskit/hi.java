package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdEventReport;
import com.huawei.openalliance.ad.ppskit.constant.bj;
import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class hi extends gt {
    public hi() {
        super("rptVideoStateEvent");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        AdEventReport adEventReport = (AdEventReport) bq.a(str3, AdEventReport.class, new Class[0]);
        ve veVarA = a(context, str, str2, adEventReport);
        String strH = adEventReport.h();
        long jLongValue = adEventReport.i() != null ? adEventReport.i().longValue() : -111111L;
        long jLongValue2 = adEventReport.j() != null ? adEventReport.j().longValue() : -111111L;
        int iIntValue = adEventReport.k() != null ? adEventReport.k().intValue() : -111111;
        int iIntValue2 = adEventReport.l() != null ? adEventReport.l().intValue() : -111111;
        if (TextUtils.equals("playStart", strH)) {
            veVarA.d();
        } else if (TextUtils.equals("playPause", strH)) {
            veVarA.b(jLongValue, jLongValue2, iIntValue, iIntValue2);
        } else {
            long j = jLongValue;
            if (TextUtils.equals("playResume", strH)) {
                veVarA.h();
            } else if (TextUtils.equals("playEnd", strH)) {
                veVarA.c(j, jLongValue2, iIntValue, iIntValue2);
            } else if (TextUtils.equals(bj.f14424s, strH)) {
                veVarA.i();
            } else if (TextUtils.equals(bj.f14426v, strH)) {
                veVarA.e();
            } else if (TextUtils.equals(bj.f14427w, strH)) {
                veVarA.a(j, jLongValue2, iIntValue, iIntValue2);
            } else if (TextUtils.equals(bj.f14428x, strH)) {
                veVarA.f();
            } else if (TextUtils.equals("easterEggEnd", strH)) {
                veVarA.g();
            } else if (TextUtils.equals("interactEnd", strH)) {
                veVarA.a(j, jLongValue2, iIntValue, iIntValue2, adEventReport.x());
            } else {
                lw.b(com.huawei.openalliance.ad.ppskit.constant.fv.j, "report video play state event no eventType match: %s", strH);
            }
        }
        b(dVar);
    }
}
