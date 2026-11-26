package com.huawei.hms.ads;

import android.content.Context;
import com.huawei.openalliance.ad.beans.metadata.MetaData;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.MaterialClickInfo;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import java.util.HashMap;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ae extends ag {
    private static final String Z = "JsbAdClick";

    public ae() {
        super(aj.C);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(com.huawei.openalliance.ad.uriaction.q qVar, Context context, AdContentData adContentData, MaterialClickInfo materialClickInfo, Integer num) {
        int iIntValue = num == null ? 12 : num.intValue();
        ex.V(Z, "source = %s", Integer.valueOf(iIntValue));
        jh.Code(context, adContentData, (String) null, 0, 0, qVar.I(), iIntValue, com.huawei.openalliance.ad.utils.b.Code(context), materialClickInfo);
    }

    @Override // com.huawei.hms.ads.ag, com.huawei.hms.ads.ad
    public void execute(final Context context, final String str, final RemoteCallResultCallback<String> remoteCallResultCallback) {
        ex.Code(Z, "start");
        final JSONObject jSONObject = new JSONObject(str);
        final int iOptInt = jSONObject.optInt("adType", -1);
        Code(context, str, true, new ac() { // from class: com.huawei.hms.ads.ae.1
            @Override // com.huawei.hms.ads.ac
            public void Code(AdContentData adContentData) {
                int i10;
                if (adContentData != null) {
                    MetaData metaDataS = adContentData.S();
                    if (metaDataS != null) {
                        HashMap map = new HashMap();
                        map.put("appId", metaDataS.a());
                        map.put("thirdId", metaDataS.L());
                        if (iOptInt == 3 && adContentData.s() != null) {
                            com.huawei.openalliance.ad.inter.data.u uVar = new com.huawei.openalliance.ad.inter.data.u(adContentData.s());
                            map.put("linked_custom_show_id", adContentData.F());
                            map.put("linked_custom_linked_video_mode", String.valueOf(adContentData.H()));
                            map.put("linked_custom_return_ad_direct", adContentData.G() ? "true" : "false");
                            map.put("linked_custom_mute_state", uVar.a());
                        }
                        com.huawei.openalliance.ad.uriaction.q qVarCode = com.huawei.openalliance.ad.uriaction.r.Code(ae.this.Code(context), adContentData, map);
                        if (!qVarCode.Code()) {
                            ex.Code(ae.Z, "fail open land page");
                            i10 = br.f12683e;
                        } else if (ae.this.Code(adContentData)) {
                            adContentData.Code(ae.this.S(jSONObject.optString(com.huawei.openalliance.ad.constant.av.aP)));
                            ae aeVar = ae.this;
                            aeVar.Code(qVarCode, context, adContentData, aeVar.C(str), ae.this.B(str));
                            i10 = 1000;
                        } else {
                            ex.V(ae.Z, "ad is not in whitelist");
                            i10 = br.f12684f;
                        }
                    } else {
                        i10 = 1000;
                    }
                } else {
                    ex.Code(ae.Z, "ad not exist");
                    i10 = br.f12682d;
                }
                ag.Code(remoteCallResultCallback, ae.this.Code, i10, null, true);
            }
        });
    }
}
