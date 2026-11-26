package com.huawei.openalliance.ad.jsb;

import android.app.Activity;
import android.content.Context;
import android.text.TextUtils;
import com.huawei.hms.ads.ad;
import com.huawei.hms.ads.ag;
import com.huawei.hms.ads.ai;
import com.huawei.hms.ads.annotation.AllApi;
import com.huawei.hms.ads.ef;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import com.huawei.openalliance.ad.utils.g;

/* JADX INFO: loaded from: classes3.dex */
public class JsbInterstitialProxy extends ag {
    @AllApi
    public JsbInterstitialProxy() {
    }

    @Override // com.huawei.hms.ads.ag, com.huawei.hms.ads.ad
    @AllApi
    public void execute(Context context, String str, RemoteCallResultCallback<String> remoteCallResultCallback) throws IllegalAccessException, InstantiationException {
        String strV = ai.V(str);
        if (context == null || TextUtils.isEmpty(str) || TextUtils.isEmpty(strV)) {
            ex.Z("JsbInterstitialProxy", "param is invalid, please check it!");
            ag.Code(remoteCallResultCallback, strV, -1, null, true);
            return;
        }
        ad adVarCode = ef.Code().Code(strV);
        if (adVarCode != null) {
            if (ai.Code().Code(strV, Code(context))) {
                adVarCode.Code((Activity) Code(context));
            }
            adVarCode.Code(this.V);
        }
        g.Code(new ai.a(context, adVarCode, strV, str, remoteCallResultCallback));
    }
}
