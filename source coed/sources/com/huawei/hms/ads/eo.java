package com.huawei.hms.ads;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.hms.ads.jsb.inner.data.JsbCallBackData;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.RewardItem;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class eo extends ag {

    public static class a implements com.huawei.openalliance.ad.inter.listeners.g {
        RewardItem Code;
        private RemoteCallResultCallback<String> I;
        private String V;

        public a(RemoteCallResultCallback<String> remoteCallResultCallback, String str, RewardItem rewardItem) {
            this.Code = rewardItem;
            this.I = remoteCallResultCallback;
            this.V = str;
        }

        @Override // com.huawei.openalliance.ad.inter.listeners.g
        public void B() {
            ag.Code(this.I, this.V, 1000, new JsbCallBackData(this.Code, false, ah.Z));
        }

        @Override // com.huawei.openalliance.ad.inter.listeners.g
        public void Code() {
            ag.Code(this.I, this.V, 1000, new JsbCallBackData(null, false, ah.I));
        }

        @Override // com.huawei.openalliance.ad.inter.listeners.g
        public void Code(int i10, int i11) {
            ag.Code(this.I, this.V, 1000, new JsbCallBackData(null, false, ah.B));
        }

        @Override // com.huawei.openalliance.ad.inter.listeners.g
        public void I() {
            ag.Code(this.I, this.V, 1000, new JsbCallBackData(null, false, ah.S));
        }

        @Override // com.huawei.openalliance.ad.inter.listeners.g
        public void V() {
            ag.Code(this.I, this.V, 1000, new JsbCallBackData(null, false, ah.C));
        }

        @Override // com.huawei.openalliance.ad.inter.listeners.g
        public void Z() {
            ag.Code(this.I, this.V, 1000, new JsbCallBackData(null, false, ah.V));
        }
    }

    public eo() {
        super(aj.j);
    }

    @Override // com.huawei.hms.ads.ag, com.huawei.hms.ads.ad
    public void execute(final Context context, final String str, final RemoteCallResultCallback<String> remoteCallResultCallback) {
        Code(context, str, true, new ac() { // from class: com.huawei.hms.ads.eo.1
            @Override // com.huawei.hms.ads.ac
            public void Code(AdContentData adContentData) {
                if (adContentData == null) {
                    ex.V("JsbStartRewardAdActivity", "adContentData is null, start activity failed");
                    ag.Code(remoteCallResultCallback, eo.this.Code, br.f12682d, null, true);
                    return;
                }
                com.huawei.openalliance.ad.inter.data.r rVar = new com.huawei.openalliance.ad.inter.data.r(adContentData);
                try {
                    JSONObject jSONObject = new JSONObject(str);
                    String strOptString = jSONObject.optString(com.huawei.openalliance.ad.constant.av.f13216t);
                    String strOptString2 = jSONObject.optString(com.huawei.openalliance.ad.constant.av.f13213q);
                    boolean zOptBoolean = jSONObject.optBoolean(com.huawei.openalliance.ad.constant.av.aw, false);
                    int iOptInt = jSONObject.optInt("audioFocusType", 1);
                    if (!TextUtils.isEmpty(strOptString)) {
                        rVar.Code(strOptString);
                    }
                    if (!TextUtils.isEmpty(strOptString2)) {
                        rVar.V(strOptString2);
                    }
                    if (iOptInt == 1 || iOptInt == 2 || iOptInt == 0) {
                        rVar.Code(iOptInt);
                    }
                    rVar.a_(zOptBoolean);
                } catch (Throwable unused) {
                    ex.I("JsbStartRewardAdActivity", "content parse error");
                }
                rVar.Code(eo.this.Code(context), new a(remoteCallResultCallback, eo.this.Code, rVar.B()));
                eo.this.V(remoteCallResultCallback, false);
            }
        });
    }
}
