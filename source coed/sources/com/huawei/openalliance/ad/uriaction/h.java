package com.huawei.openalliance.ad.uriaction;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.AppInfo;
import com.huawei.openalliance.ad.utils.be;

/* JADX INFO: loaded from: classes3.dex */
public class h extends q {
    private static final String Code = "HarmonyServiceAction";

    public h(Context context, AdContentData adContentData) {
        super(context, adContentData);
    }

    @Override // com.huawei.openalliance.ad.uriaction.q
    public boolean Code() {
        try {
            ex.V(Code, "handle harmony service action");
            AppInfo appInfoX = this.Z.x();
            if (appInfoX == null || TextUtils.isEmpty(appInfoX.Code()) || TextUtils.isEmpty(appInfoX.y())) {
                ex.V(Code, "parameters occur error");
            } else if (Boolean.parseBoolean((String) be.Code(this.I, this.Z, 12, String.class))) {
                Code("harmonyService");
                return true;
            }
        } catch (Throwable th2) {
            ex.I(Code, "handle uri exception: %s", th2.getClass().getSimpleName());
        }
        return V();
    }
}
