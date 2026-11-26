package com.huawei.hms.ads;

import android.content.Context;
import android.text.TextUtils;
import com.TryRoom;
import com.huawei.hms.ads.inter.listeners.IInterstitialAdStatusListener;
import com.huawei.hms.ads.jsb.inner.data.JsbCallBackData;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class en extends ag {

    public static class a implements IInterstitialAdStatusListener {
        private String Code;
        private RemoteCallResultCallback<String> V;

        public a(RemoteCallResultCallback<String> remoteCallResultCallback, String str) {
            this.V = remoteCallResultCallback;
            this.Code = str;
        }

        @Override // com.huawei.hms.ads.inter.listeners.IInterstitialAdStatusListener
        public void onAdClicked() {
            ag.Code(this.V, this.Code, 1000, new JsbCallBackData(null, false, ah.f12654b));
        }

        @Override // com.huawei.hms.ads.inter.listeners.IInterstitialAdStatusListener
        public void onAdClosed() {
            ag.Code(this.V, this.Code, 1000, new JsbCallBackData(null, false, ah.F));
        }

        @Override // com.huawei.hms.ads.inter.listeners.IInterstitialAdStatusListener
        public void onAdCompleted() {
            ag.Code(this.V, this.Code, 1000, new JsbCallBackData(null, false, ah.f12653a));
        }

        @Override // com.huawei.hms.ads.inter.listeners.IInterstitialAdStatusListener
        public void onAdError(int i10, int i11) {
            ag.Code(this.V, this.Code, 1000, new JsbCallBackData(null, false, ah.L));
        }

        @Override // com.huawei.hms.ads.inter.listeners.IInterstitialAdStatusListener
        public void onAdShown() {
            ag.Code(this.V, this.Code, 1000, new JsbCallBackData(null, false, ah.D));
        }

        @Override // com.huawei.hms.ads.inter.listeners.IInterstitialAdStatusListener
        public void onLeftApp() {
        }

        @Override // com.huawei.hms.ads.inter.listeners.IInterstitialAdStatusListener
        public void onRewarded() {
        }
    }

    public en() {
        super(aj.f12664k);
    }

    @Override // com.huawei.hms.ads.ag, com.huawei.hms.ads.ad
    public void execute(final Context context, final String str, final RemoteCallResultCallback<String> remoteCallResultCallback) {
        Code(context, str, true, new ac() { // from class: com.huawei.hms.ads.en.1
            @Override // com.huawei.hms.ads.ac
            public void Code(AdContentData adContentData) {
                if (adContentData == null) {
                    ag.Code(remoteCallResultCallback, en.this.Code, br.f12682d, null, true);
                    ex.Code("JsbStartInterstitialAdActivity", "adContentData is null, start activity failed");
                    return;
                }
                com.huawei.hms.ads.inter.data.a aVar = new com.huawei.hms.ads.inter.data.a(adContentData);
                try {
                    JSONObject jSONObject = new JSONObject(str);
                    String strOptString = jSONObject.optString(com.huawei.openalliance.ad.constant.av.f13216t);
                    String strOptString2 = jSONObject.optString(com.huawei.openalliance.ad.constant.av.f13213q);
                    if (!TextUtils.isEmpty(strOptString)) {
                        aVar.Code(strOptString);
                    }
                    if (!TextUtils.isEmpty(strOptString2)) {
                        aVar.V(strOptString2);
                    }
                } catch (Throwable unused) {
                    ex.I("JsbStartInterstitialAdActivity", "content parse error");
                }
                en.this.Code(context);
                new a(remoteCallResultCallback, en.this.Code);
                TryRoom.DianePie();
                en.this.V(remoteCallResultCallback, false);
            }
        });
    }
}
