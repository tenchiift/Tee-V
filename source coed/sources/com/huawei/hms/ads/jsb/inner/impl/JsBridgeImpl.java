package com.huawei.hms.ads.jsb.inner.impl;

import android.app.Activity;
import android.content.Context;
import android.text.TextUtils;
import androidx.appcompat.widget.x;
import com.huawei.hms.ads.ad;
import com.huawei.hms.ads.ag;
import com.huawei.hms.ads.ai;
import com.huawei.hms.ads.annotation.AllApi;
import com.huawei.hms.ads.br;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.jsb.JsbConfig;
import com.huawei.hms.ads.jsb.constant.Constant;
import com.huawei.openalliance.ad.constant.av;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import com.huawei.openalliance.ad.utils.bf;
import com.huawei.openalliance.ad.utils.g;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class JsBridgeImpl {
    private static final String Code = "JsBridgeImpl";

    public static class a<T> implements Runnable {
        private ad B;
        private final Context Code;
        private final String I;
        private final String V;
        private final RemoteCallResultCallback<String> Z;

        public a(Context context, ad adVar, String str, String str2, RemoteCallResultCallback<String> remoteCallResultCallback) {
            this.Code = context;
            this.V = str;
            this.I = str2;
            this.Z = remoteCallResultCallback;
            this.B = adVar;
        }

        @Override // java.lang.Runnable
        public void run() {
            JsBridgeImpl.V(this.Code, this.B, this.V, this.I, this.Z);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void V(Context context, ad adVar, String str, String str2, RemoteCallResultCallback<String> remoteCallResultCallback) {
        if (adVar == null) {
            String strB = a0.a.b("api for ", str, " is not found");
            ex.V(Code, "call " + strB);
            ag.Code(remoteCallResultCallback, str, br.f12680b, strB, true);
            return;
        }
        ex.V(Code, "call method: " + str);
        if (ex.Code()) {
            ex.Code(Code, "param: %s", bf.Code(str2));
        }
        try {
            JSONObject jSONObject = new JSONObject(str2);
            jSONObject.optString("content");
            adVar.Code(jSONObject.optString("url"));
            adVar.V(jSONObject.optString(av.D));
        } catch (Throwable th2) {
            ex.I(Code, "call method %s, ex: %s", str, th2.getClass().getSimpleName());
            ag.Code(remoteCallResultCallback, str, br.f12680b, th2.getClass().getSimpleName() + ":" + th2.getMessage(), true);
            ex.Code(3, th2);
        }
    }

    @AllApi
    public static void initConfig(Context context, JsbConfig jsbConfig) {
        com.huawei.hms.ads.jsb.a.Code(context).Code(jsbConfig);
    }

    @AllApi
    public static String invoke(Context context, String str, String str2) {
        Object objCode;
        JSONObject jSONObject = new JSONObject();
        int i10 = br.f12680b;
        if (context != null) {
            try {
                if (!TextUtils.isEmpty(str2)) {
                    ad adVarCode = ai.Code().Code(str);
                    if (adVarCode != null) {
                        ex.V(Code, "call api: " + str);
                        objCode = adVarCode.Code(context.getApplicationContext(), new JSONObject(str2).optString("content"));
                        i10 = 1000;
                    } else {
                        objCode = null;
                    }
                    try {
                        jSONObject.put(Constant.CALLBACK_KEY_CODE, i10);
                        jSONObject.put("data", objCode);
                    } catch (Throwable th2) {
                        x.g("call method : ", Code, th2);
                    }
                    return jSONObject.toString();
                }
            } catch (Throwable th3) {
                ex.I(Code, "call method : ".concat(th3.getClass().getSimpleName()));
                objCode = "call " + str + " " + th3.getClass().getSimpleName() + ":" + th3.getMessage();
            }
        }
        ex.Z(Code, "param is invalid, please check it!");
        jSONObject.put(Constant.CALLBACK_KEY_MSG, "invalid params");
        jSONObject.put(Constant.CALLBACK_KEY_CODE, br.f12680b);
        return jSONObject.toString();
    }

    @AllApi
    public static void invoke(Context context, String str, String str2, RemoteCallResultCallback<String> remoteCallResultCallback, Class<String> cls) throws IllegalAccessException, InstantiationException {
        if (context == null || TextUtils.isEmpty(str2)) {
            ex.Z(Code, "param is invalid, please check it!");
            ag.Code(remoteCallResultCallback, str, 1001, null, true);
            return;
        }
        ad adVarCode = ai.Code().Code(str);
        g.a aVarCode = g.a.IO;
        if (adVarCode != null) {
            aVarCode = adVarCode.Code();
            if (ai.Code().Code(str, context)) {
                adVarCode.Code((Activity) context);
            }
        }
        g.Code(new a(context.getApplicationContext(), adVarCode, str, str2, remoteCallResultCallback), aVarCode, false);
    }
}
