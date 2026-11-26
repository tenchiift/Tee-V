package com.huawei.openalliance.ad.jsb;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.hms.ads.ag;
import com.huawei.hms.ads.ai;
import com.huawei.hms.ads.annotation.AllApi;
import com.huawei.hms.ads.eg;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import com.huawei.openalliance.ad.utils.g;

/* JADX INFO: loaded from: classes3.dex */
public class JsbNativeProxy extends ag {
    @AllApi
    public JsbNativeProxy() {
    }

    @Override // com.huawei.hms.ads.ag, com.huawei.hms.ads.ad
    @AllApi
    public void execute(Context context, String str, RemoteCallResultCallback<String> remoteCallResultCallback) {
        String strV = ai.V(str);
        if (context != null && !TextUtils.isEmpty(str) && !TextUtils.isEmpty(strV)) {
            g.Code(new ai.a(context, eg.Code().Code(strV), strV, str, remoteCallResultCallback));
        } else {
            ex.Z("JsbNativeProxy", "param is invalid, please check it!");
            ag.Code(remoteCallResultCallback, strV, -1, null, true);
        }
    }
}
