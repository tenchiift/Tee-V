package com.huawei.openalliance.ad.uriaction;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.hag.abilitykit.api.KitSdkManager;
import com.huawei.hag.abilitykit.dispatch.callback.StartAbilityCallBack;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.jh;
import com.huawei.hms.ads.jq;
import com.huawei.openalliance.ad.fadata.PPSAbilityDataContent;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.utils.aa;

/* JADX INFO: loaded from: classes3.dex */
public class e extends q {
    private static final String Code = "FeatureAbilityAction";

    public e(Context context, AdContentData adContentData) {
        super(context, adContentData);
    }

    @Override // com.huawei.openalliance.ad.uriaction.q
    public boolean Code() {
        String str;
        try {
            ex.V(Code, "handle Feature ability action");
            if (com.huawei.openalliance.ad.utils.r.V()) {
                AdContentData adContentData = this.Z;
                if (adContentData == null || TextUtils.isEmpty(adContentData.aF())) {
                    str = "parameters is empty!";
                } else {
                    ex.Code(Code, "AbilityDetailInfo is %s", this.Z.aF());
                    ex.Code(Code, "HwChannelID is %s", this.Z.aG());
                    PPSAbilityDataContent pPSAbilityDataContent = (PPSAbilityDataContent) aa.V(this.Z.aF(), PPSAbilityDataContent.class, new Class[0]);
                    if (pPSAbilityDataContent != null) {
                        pPSAbilityDataContent.Code(new FaParams(this.I.getPackageName(), this.Z.aG()).I());
                        KitSdkManager.getInstance().startAbilityByAbilityInfo(this.I, aa.V(new RequestMsgBuilder.a().Code(this.I.getPackageName()).V("com.huawei.ads").Code(pPSAbilityDataContent).Code()), new StartAbilityCallBack() { // from class: com.huawei.openalliance.ad.uriaction.e.1
                            public void onFailed(int i10, String str2) {
                                ex.V(e.Code, "start ability failed, retErrCode is %s, errMsg is %s", Integer.valueOf(i10), str2);
                                e eVar = e.this;
                                jh.Code(eVar.I, eVar.Z, "faOpenFail", (Integer) 1, Integer.valueOf(i10));
                                jq jqVar = e.this.B;
                                if (jqVar != null) {
                                    jqVar.Code(-1);
                                }
                                e.this.V();
                            }

                            public void onSuccess(int i10) {
                                ex.V(e.Code, "start ability success, retCode is %s", Integer.valueOf(i10));
                                e eVar = e.this;
                                jh.Code(eVar.I, eVar.Z, "faOpenSuccess", (Integer) 1, (Integer) null);
                            }
                        });
                        Code("harmonyService");
                        return true;
                    }
                    str = "abilityDataContent is not json!";
                }
            } else {
                str = "UnSupport HAG!";
            }
            ex.V(Code, str);
            return V();
        } catch (Throwable th2) {
            ex.I(Code, "handle uri exception: %s", th2.getClass().getSimpleName());
            return V();
        }
    }
}
