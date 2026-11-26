package com.huawei.hms.ads;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.hms.ads.jsb.inner.data.H5Ad;
import com.huawei.hms.ads.jsb.inner.data.JsbCallBackData;
import com.huawei.openalliance.ad.beans.metadata.ImpEX;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.FeedbackInfo;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ej extends af {

    public static class a implements com.huawei.openalliance.ad.inter.listeners.n {
        private int B;
        private String Code;
        private String I;
        private Context V;
        private RemoteCallResultCallback<String> Z;

        public a(Context context, String str, RemoteCallResultCallback<String> remoteCallResultCallback, String str2, int i10) {
            this.Code = str;
            this.V = context;
            this.Z = remoteCallResultCallback;
            this.I = str2;
            this.B = i10;
        }

        private ArrayList<FeedbackInfo> Code(com.huawei.openalliance.ad.inter.data.g gVar) {
            if (!com.huawei.openalliance.ad.utils.ad.Code(gVar.f_()) || com.huawei.openalliance.ad.utils.ad.Code(gVar.l()) || com.huawei.openalliance.ad.utils.ad.Code(gVar.o()) || gVar.l().size() != gVar.o().size()) {
                return null;
            }
            ArrayList<FeedbackInfo> arrayList = new ArrayList<>();
            for (int i10 = 0; i10 < gVar.l().size(); i10++) {
                FeedbackInfo feedbackInfo = new FeedbackInfo();
                feedbackInfo.Code(gVar.l().get(i10));
                feedbackInfo.Code(com.huawei.openalliance.ad.utils.ax.Code(gVar.o().get(i10), -1L));
                feedbackInfo.Code(1);
                arrayList.add(feedbackInfo);
            }
            return arrayList;
        }

        private void Code(List<com.huawei.openalliance.ad.inter.data.g> list) {
            ArrayList arrayList = new ArrayList();
            Code(list, arrayList);
            I(arrayList);
        }

        private <T> void Code(List<com.huawei.openalliance.ad.inter.data.g> list, List<T> list2) {
            if (com.huawei.openalliance.ad.utils.ad.Code(list)) {
                return;
            }
            for (com.huawei.openalliance.ad.inter.data.g gVar : list) {
                if (gVar != null && gVar.m() != null) {
                    int i10 = this.B;
                    if (i10 == 3) {
                        AdContentData adContentDataM = gVar.m();
                        adContentDataM.L(adContentDataM.aB());
                        if (!com.huawei.openalliance.ad.utils.ad.Code(Code(gVar))) {
                            adContentDataM.L(Code(gVar));
                        }
                        adContentDataM.a(adContentDataM.aP());
                        list2.add(gVar.m());
                    } else if (i10 == 2) {
                        list2.add(new H5Ad(gVar.m()));
                    }
                }
            }
        }

        private <T> void I(List<T> list) {
            if (!com.huawei.openalliance.ad.utils.ad.Code(list)) {
                ag.Code(this.Z, this.I, 1000, list, true);
            } else {
                ex.V("JsbReqNativeAd", " ads list is empty.");
                ag.Code(this.Z, this.I, 1005, null, true);
            }
        }

        private void V(List<com.huawei.openalliance.ad.inter.data.g> list) {
            ArrayList arrayList = new ArrayList();
            Code(list, arrayList);
            I(arrayList);
        }

        @Override // com.huawei.openalliance.ad.inter.listeners.n
        public void Code(int i10) {
            ag.Code(this.Z, this.I, bs.Code(i10), null, true);
        }

        @Override // com.huawei.openalliance.ad.inter.listeners.n
        public void Code(Map<String, List<com.huawei.openalliance.ad.inter.data.g>> map) {
            if (com.huawei.openalliance.ad.utils.ai.Code(map)) {
                ex.Code("JsbReqNativeAd", " ads map is empty.");
                ag.Code(this.Z, this.I, 1005, null, true);
                return;
            }
            List<com.huawei.openalliance.ad.inter.data.g> list = map.get(this.Code);
            int i10 = this.B;
            if (i10 == 2) {
                Code(list);
            } else {
                if (i10 != 3) {
                    return;
                }
                V(list);
            }
        }
    }

    public static class b implements com.huawei.openalliance.ad.inter.listeners.e {
        private String Code;
        private RemoteCallResultCallback<String> V;

        public b(RemoteCallResultCallback<String> remoteCallResultCallback, String str) {
            this.V = remoteCallResultCallback;
            this.Code = str;
        }

        @Override // com.huawei.openalliance.ad.inter.listeners.e
        public void Code(List<String> list) {
            ag.Code(this.V, this.Code, 200, new JsbCallBackData(com.huawei.openalliance.ad.utils.aa.V(list), false, ah.Code));
        }
    }

    public ej() {
        super(aj.V);
    }

    private List<Integer> Code(JSONArray jSONArray) {
        ArrayList arrayList = new ArrayList();
        if (jSONArray != null) {
            for (int i10 = 0; i10 < jSONArray.length(); i10++) {
                int iOptInt = jSONArray.optInt(i10, -111111);
                if (iOptInt != -111111) {
                    arrayList.add(Integer.valueOf(iOptInt));
                }
            }
        }
        return arrayList;
    }

    private String F(String str) {
        HashMap map = new HashMap();
        Map map2 = (Map) com.huawei.openalliance.ad.utils.aa.V(str, Map.class, new Class[0]);
        if (map2 != null && map2.size() > 0) {
            ArrayList arrayList = new ArrayList();
            for (Map.Entry entry : map2.entrySet()) {
                if (entry != null) {
                    arrayList.add(new ImpEX((String) entry.getKey(), com.huawei.openalliance.ad.utils.ax.S((String) entry.getValue())));
                }
            }
            if (arrayList.size() > 0) {
                map.put("contentBundle", arrayList);
            }
        }
        if (map.size() > 0) {
            return com.huawei.openalliance.ad.utils.aa.V(map);
        }
        return null;
    }

    private List<String> V(JSONArray jSONArray) {
        ArrayList arrayList = new ArrayList();
        if (jSONArray != null) {
            for (int i10 = 0; i10 < jSONArray.length(); i10++) {
                String strOptString = jSONArray.optString(i10);
                if (!TextUtils.isEmpty(strOptString)) {
                    arrayList.add(strOptString);
                }
            }
        }
        return arrayList;
    }

    @Override // com.huawei.hms.ads.af
    public void Code(Context context, String str, RemoteCallResultCallback<String> remoteCallResultCallback) {
        JSONObject jSONObject = new JSONObject(str);
        String strOptString = jSONObject.optString("slotId");
        String strOptString2 = jSONObject.optString(com.huawei.openalliance.ad.constant.av.U);
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray(com.huawei.openalliance.ad.constant.av.W);
        int iOptInt = jSONObject.optInt(com.huawei.openalliance.ad.constant.av.aK, 2);
        int iOptInt2 = jSONObject.optInt("adType", 3);
        int iOptInt3 = jSONObject.optInt(com.huawei.openalliance.ad.constant.av.f13199b, -111111);
        int iOptInt4 = jSONObject.optInt(com.huawei.openalliance.ad.constant.av.f13200c, -111111);
        int iOptInt5 = jSONObject.optInt(com.huawei.openalliance.ad.constant.av.f13201d, -111111);
        int iOptInt6 = jSONObject.optInt(com.huawei.openalliance.ad.constant.av.f13202e, 4);
        int iOptInt7 = jSONObject.optInt(com.huawei.openalliance.ad.constant.av.f13204g, -111111);
        int iOptInt8 = jSONObject.optInt("maxCount", 0);
        List<String> listV = V(jSONObject.optJSONArray(com.huawei.openalliance.ad.constant.av.f13203f));
        boolean zOptBoolean = jSONObject.optBoolean(com.huawei.openalliance.ad.constant.av.aD, true);
        boolean zOptBoolean2 = jSONObject.optBoolean(com.huawei.openalliance.ad.constant.av.aC, false);
        boolean zOptBoolean3 = jSONObject.optBoolean(com.huawei.openalliance.ad.constant.av.aE, false);
        RequestOptions requestOptionsCode = cj.Code(V(context, str));
        com.huawei.openalliance.ad.inter.m mVar = new com.huawei.openalliance.ad.inter.m(context, new String[]{strOptString}, iOptInt2, listV);
        if (iOptInt7 != -111111) {
            mVar.Z(Integer.valueOf(iOptInt7));
        }
        if (iOptInt3 != -111111) {
            mVar.Code(Integer.valueOf(iOptInt3));
        }
        if (iOptInt4 != -111111) {
            mVar.V(Integer.valueOf(iOptInt4));
        }
        if (iOptInt5 != -111111) {
            mVar.I(Integer.valueOf(iOptInt5));
        }
        if (iOptInt8 > 0) {
            mVar.V(iOptInt8);
        }
        mVar.Code(requestOptionsCode);
        mVar.Code(F(strOptString2));
        mVar.Z(Z(strOptString2));
        mVar.Code(Code(jSONArrayOptJSONArray));
        mVar.Code(zOptBoolean);
        mVar.V(zOptBoolean2);
        mVar.Code(new b(remoteCallResultCallback, this.Code));
        mVar.Code(new a(context, strOptString, remoteCallResultCallback, this.Code, iOptInt));
        mVar.B((Integer) 3);
        mVar.Code(I(str));
        mVar.Z(zOptBoolean3);
        mVar.Code(iOptInt6, false);
    }
}
