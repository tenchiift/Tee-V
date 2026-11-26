package com.huawei.openalliance.ad.utils;

import android.content.Context;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import java.util.concurrent.Callable;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class be {
    private static final String Code = "HUAApi";
    private static final String V = "handleUriAction";

    public static <T> T Code(final Context context, final AdContentData adContentData, final int i10, final Class<T> cls) {
        if (adContentData != null) {
            return (T) az.Code(new Callable<T>() { // from class: com.huawei.openalliance.ad.utils.be.1
                @Override // java.util.concurrent.Callable
                public T call() {
                    try {
                        JSONObject jSONObject = new JSONObject();
                        jSONObject.put("content_id", adContentData.L());
                        jSONObject.put("templateId", adContentData.aD());
                        jSONObject.put("slotid", adContentData.D());
                        jSONObject.put("apiVer", adContentData.aE());
                        jSONObject.put("click_action_type", i10);
                        jSONObject.put("param_content_ext", be.V(adContentData));
                        return com.huawei.openalliance.ad.ipc.b.Code(context).Code("handleUriAction", jSONObject.toString(), cls).getData();
                    } catch (Throwable unused) {
                        ex.I(be.Code, "handle harmony service enter action fail");
                        return null;
                    }
                }
            }, null);
        }
        ex.V(Code, "contentRecord is null");
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static JSONObject V(AdContentData adContentData) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("show_id_ext", adContentData.F());
            jSONObject.put("user_id_key", adContentData.at());
            jSONObject.put("custom_data_key", adContentData.as());
            return jSONObject;
        } catch (Throwable th2) {
            ex.I(Code, "getParamContent ex:%s", th2.getClass().getSimpleName());
            return jSONObject;
        }
    }
}
