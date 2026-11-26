package com.huawei.hms.ads;

import android.content.Context;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ee extends ag {
    public ee() {
        super(aj.F);
    }

    @Override // com.huawei.hms.ads.ag, com.huawei.hms.ads.ad
    public void execute(final Context context, String str, final RemoteCallResultCallback<String> remoteCallResultCallback) {
        if (ex.Code()) {
            ex.Code("JsbClickComplianceEle", "start");
        }
        final String strOptString = new JSONObject(str).optString(com.huawei.openalliance.ad.constant.av.aM, "");
        Code(context, str, true, new ac() { // from class: com.huawei.hms.ads.ee.1
            @Override // com.huawei.hms.ads.ac
            public void Code(AdContentData adContentData) {
                String str2;
                int i10 = br.f12682d;
                if (adContentData != null) {
                    com.huawei.openalliance.ad.inter.data.AppInfo appInfoX = adContentData.x();
                    if (appInfoX != null) {
                        String str3 = strOptString;
                        str3.getClass();
                        switch (str3) {
                            case "privacyUrl":
                                appInfoX.Code(context);
                                break;
                            case "permissionUrl":
                                appInfoX.V(context);
                                break;
                            case "appDetailUrl":
                                new com.huawei.openalliance.ad.inter.data.m(adContentData).V(ee.this.Code(context));
                                break;
                        }
                        i10 = 1000;
                    } else {
                        str2 = "appInfo not exist";
                    }
                    ag.Code(remoteCallResultCallback, ee.this.Code, i10, null, true);
                }
                str2 = "ad not exist";
                ex.Code("JsbClickComplianceEle", str2);
                ag.Code(remoteCallResultCallback, ee.this.Code, i10, null, true);
            }
        });
    }
}
