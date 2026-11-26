package com.huawei.hms.ads;

import android.content.Context;
import com.huawei.openalliance.ad.beans.inner.AdEventReport;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class bp extends bi {
    private static final String Z = "JsbReportShowEvent";

    public bp() {
        super(aj.f12665l);
    }

    @Override // com.huawei.hms.ads.ag, com.huawei.hms.ads.ad
    public void execute(final Context context, String str, final RemoteCallResultCallback<String> remoteCallResultCallback) {
        ex.Code(Z, "start");
        final AdEventReport adEventReport = (AdEventReport) com.huawei.openalliance.ad.utils.aa.Code(str, AdEventReport.class, new Class[0]);
        final JSONObject jSONObject = new JSONObject(str);
        Code(context, str, true, new ac() { // from class: com.huawei.hms.ads.bp.1
            @Override // com.huawei.hms.ads.ac
            public void Code(AdContentData adContentData) {
                int i10;
                AdEventReport adEventReport2 = adEventReport;
                if (adEventReport2 != null) {
                    if (adEventReport2.C()) {
                        jh.Code(context, adContentData, adEventReport.S().longValue(), adEventReport.F().intValue());
                    } else if (adContentData != null) {
                        adContentData.Code(bp.this.S(jSONObject.optString(com.huawei.openalliance.ad.constant.av.aP)));
                        if (bp.this.Code(adContentData)) {
                            jh.Code(context, adContentData, adEventReport.S(), adEventReport.F(), adEventReport.D(), adEventReport.p());
                        } else {
                            ex.V(bp.Z, "ad is not in whitelist");
                            i10 = br.f12684f;
                        }
                    } else {
                        i10 = br.f12682d;
                    }
                    i10 = 1000;
                } else {
                    i10 = br.f12681c;
                }
                ag.Code(remoteCallResultCallback, bp.this.Code, i10, null, true);
            }
        });
    }
}
