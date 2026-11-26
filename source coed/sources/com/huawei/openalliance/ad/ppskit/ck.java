package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.CountryCodeBean;
import com.huawei.openalliance.ad.ppskit.beans.server.ConsentConfigReq;
import com.huawei.openalliance.ad.ppskit.beans.server.ConsentConfigRsp;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.de;

/* JADX INFO: loaded from: classes3.dex */
public class ck extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f14078b = "CmdLookupConsentConfig";

    public ck() {
        super("consentlookup");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        lw.a(f14078b, "begin to lookup consent config");
        if (de.a(str3)) {
            lw.d(f14078b, "consent req is empty, please check it!");
            bk.a(dVar, this.f14037a, -1, "");
            return;
        }
        ConsentConfigReq consentConfigReq = (ConsentConfigReq) bq.b(str3, ConsentConfigReq.class, new Class[0]);
        if (consentConfigReq == null) {
            lw.d(f14078b, "req is null: " + str3);
            bk.a(dVar, this.f14037a, -1, "");
            return;
        }
        String strAC = com.huawei.openalliance.ad.ppskit.handlers.af.a(context).aC(str);
        if (!TextUtils.isEmpty(strAC)) {
            consentConfigReq.c(strAC);
        } else if (de.a(consentConfigReq.f())) {
            strAC = new CountryCodeBean(context).a();
            com.huawei.openalliance.ad.ppskit.utils.cp.a(context).k(strAC);
            lw.a(f14078b, "look up consent, countryCode is: %s", strAC);
            consentConfigReq.c(strAC);
        }
        consentConfigReq.d(com.huawei.openalliance.ad.ppskit.utils.f.a());
        String strD = com.huawei.openalliance.ad.ppskit.utils.n.d(context, str);
        if (TextUtils.isEmpty(consentConfigReq.e()) || !com.huawei.openalliance.ad.ppskit.constant.ga.a(str, strD)) {
            consentConfigReq.b(str);
            lw.a(f14078b, "app set app package name: %s", str);
        } else {
            str = consentConfigReq.e();
            lw.a(f14078b, "fast app set app package name: %s", str);
        }
        ConsentConfigRsp consentConfigRspA = com.huawei.openalliance.ad.ppskit.handlers.w.a(context).a(str, str2, consentConfigReq);
        if (consentConfigRspA == null || consentConfigRspA.responseCode != 0) {
            bk.a(dVar, this.f14037a, -1, "");
        } else {
            bk.a(dVar, this.f14037a, 200, bq.a(consentConfigRspA));
        }
    }
}
