package com.huawei.hms.ads;

import android.content.Context;
import com.huawei.hms.ads.jsb.inner.data.H5Ad;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class el extends af {

    public static class a implements com.huawei.openalliance.ad.inter.listeners.q {
        private String Code;
        private String I;
        private Context V;
        private RemoteCallResultCallback<String> Z;

        public a(Context context, String str, RemoteCallResultCallback<String> remoteCallResultCallback, String str2) {
            this.Code = str;
            this.V = context;
            this.Z = remoteCallResultCallback;
            this.I = str2;
        }

        private List<H5Ad> Code(List<com.huawei.openalliance.ad.inter.data.i> list) {
            ArrayList arrayList = new ArrayList(4);
            if (list != null && list.size() > 0) {
                for (com.huawei.openalliance.ad.inter.data.i iVar : list) {
                    if (iVar != null) {
                        arrayList.add(new H5Ad(iVar.m()));
                    }
                }
            }
            return arrayList;
        }

        @Override // com.huawei.openalliance.ad.inter.listeners.q
        public void Code(int i10) {
            ag.Code(this.Z, this.I, bs.Code(i10), null, true);
        }

        @Override // com.huawei.openalliance.ad.inter.listeners.q
        public void Code(Map<String, List<com.huawei.openalliance.ad.inter.data.i>> map) {
            if (map == null || map.size() <= 0) {
                ex.V("JsbReqRewardAd", " ads map is empty.");
                ag.Code(this.Z, this.I, 1005, null, true);
                return;
            }
            List<H5Ad> listCode = Code(map.get(this.Code));
            if (listCode.size() > 0) {
                ag.Code(this.Z, this.I, 1000, com.huawei.openalliance.ad.utils.aa.V(listCode), true);
            } else {
                ex.V("JsbReqRewardAd", " ads map is empty.");
                ag.Code(this.Z, this.I, 1005, null, true);
            }
        }
    }

    public el() {
        super(aj.I);
    }

    @Override // com.huawei.hms.ads.af
    public void Code(Context context, String str, RemoteCallResultCallback<String> remoteCallResultCallback) {
        JSONObject jSONObject = new JSONObject(str);
        String strOptString = jSONObject.optString("slotId");
        String strOptString2 = jSONObject.optString(com.huawei.openalliance.ad.constant.av.U);
        int iOptInt = jSONObject.optInt(com.huawei.openalliance.ad.constant.av.f13202e, 4);
        RequestOptions requestOptionsV = V(context, str);
        com.huawei.openalliance.ad.inter.p pVar = new com.huawei.openalliance.ad.inter.p(context, new String[]{strOptString});
        pVar.Code(requestOptionsV);
        pVar.Code((Integer) 3);
        pVar.Code(Z(strOptString2));
        pVar.Code(I(str));
        pVar.Code(new a(context, strOptString, remoteCallResultCallback, this.Code));
        pVar.Code(iOptInt, false);
    }
}
