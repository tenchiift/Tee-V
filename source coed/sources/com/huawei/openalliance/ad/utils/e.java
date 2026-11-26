package com.huawei.openalliance.ad.utils;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.beans.inner.SourceParam;
import com.huawei.openalliance.ad.beans.metadata.AdSource;
import com.huawei.openalliance.ad.constant.bx;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.ipc.CallResult;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import java.lang.ref.WeakReference;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class e {
    private static final String Code = "AdSourceUtil";

    public static class a implements RemoteCallResultCallback<String> {
        private final WeakReference<Context> Code;

        public a(Context context) {
            this.Code = new WeakReference<>(context);
        }

        @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
        public void onRemoteCallResult(String str, CallResult<String> callResult) {
            String data = callResult.getData();
            Context context = this.Code.get();
            if (context == null || TextUtils.isEmpty(data) || !data.startsWith(bx.CONTENT.toString())) {
                return;
            }
            SourceParam sourceParam = new SourceParam();
            sourceParam.V(false);
            sourceParam.I(true);
            sourceParam.I(data);
            z.Code(context, sourceParam, (am) null);
        }
    }

    public static void Code(Context context, AdContentData adContentData) {
        AdSource adSourceCode;
        if (adContentData != null) {
            try {
                if (adContentData.S() == null || adContentData.S().k() == null || (adSourceCode = AdSource.Code(adContentData.S().k())) == null || adSourceCode.V() == null) {
                    return;
                }
                ex.V(Code, "preloadDspLogo");
                String strV = adSourceCode.V();
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("video_download_url", strV);
                com.huawei.openalliance.ad.ipc.g.V(context).Code("checkCachedVideo", jSONObject.toString(), new a(context), String.class);
            } catch (Throwable unused) {
                ex.I(Code, "preloadDspLogo error");
            }
        }
    }
}
