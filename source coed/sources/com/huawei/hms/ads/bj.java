package com.huawei.hms.ads;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.beans.inner.AdEventReport;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class bj extends bi {
    private static final String Z = "JsbReportClickEvent";

    public bj() {
        super(aj.f12667n);
    }

    @Override // com.huawei.hms.ads.ag, com.huawei.hms.ads.ad
    public void execute(final Context context, final String str, final RemoteCallResultCallback<String> remoteCallResultCallback) {
        ex.Code(Z, "start");
        final AdEventReport adEventReport = (AdEventReport) com.huawei.openalliance.ad.utils.aa.Code(str, AdEventReport.class, new Class[0]);
        final JSONObject jSONObject = new JSONObject(str);
        Code(context, str, true, new ac() { // from class: com.huawei.hms.ads.bj.1
            @Override // com.huawei.hms.ads.ac
            public void Code(AdContentData adContentData) {
                int i10;
                String strN;
                int i11;
                int i12;
                int iIntValue;
                if (adContentData == null) {
                    ex.V(bj.Z, "ad not exist");
                    i10 = br.f12682d;
                } else if (bj.this.Code(adContentData)) {
                    adContentData.Code(bj.this.S(jSONObject.optString(com.huawei.openalliance.ad.constant.av.aP)));
                    AdEventReport adEventReport2 = adEventReport;
                    String strH = com.huawei.openalliance.ad.constant.v.f13317a;
                    if (adEventReport2 != null) {
                        int iF = adEventReport2.f();
                        int iG = adEventReport.g();
                        if (!TextUtils.isEmpty(adEventReport.h())) {
                            strH = adEventReport.h();
                        }
                        i11 = iF;
                        iIntValue = adEventReport.D() != null ? adEventReport.D().intValue() : 13;
                        i12 = iG;
                        strN = adEventReport.n();
                    } else {
                        strN = null;
                        i11 = 0;
                        i12 = 0;
                        iIntValue = 13;
                    }
                    String str2 = strH;
                    Context context2 = context;
                    jh.Code(context2, adContentData, strN, i11, i12, str2, iIntValue, com.huawei.openalliance.ad.utils.b.Code(context2), bj.this.C(str));
                    i10 = 1000;
                } else {
                    ex.V(bj.Z, "ad is not in whitelist");
                    i10 = br.f12684f;
                }
                ag.Code(remoteCallResultCallback, bj.this.Code, i10, null, true);
            }
        });
    }
}
