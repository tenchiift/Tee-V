package com.huawei.hms.ads;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.text.TextUtils;
import com.huawei.openalliance.ad.beans.metadata.Location;
import com.huawei.openalliance.ad.beans.parameter.AdSlotParam;
import com.huawei.openalliance.ad.beans.server.AppConfigRsp;
import com.huawei.openalliance.ad.inter.HiAd;
import com.huawei.openalliance.ad.ipc.CallResult;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import com.huawei.openalliance.ad.utils.d;
import java.util.List;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class jd {
    public static int Code = 0;
    private static final String V = "AdRequester";

    public static class a<T> implements RemoteCallResultCallback<T> {
        private RemoteCallResultCallback<T> Code;
        private Context V;

        public a(Context context, RemoteCallResultCallback<T> remoteCallResultCallback) {
            this.Code = remoteCallResultCallback;
            this.V = context.getApplicationContext();
        }

        @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
        public void onRemoteCallResult(String str, CallResult<T> callResult) {
            if (callResult.getCode() == 201) {
                try {
                    ec.Code(this.V).I(new JSONObject(callResult.getMsg()).optInt("adPreloadIntv", 0));
                    return;
                } catch (JSONException unused) {
                    ex.I(jd.V, "parse ad config JSONException");
                    return;
                }
            }
            RemoteCallResultCallback<T> remoteCallResultCallback = this.Code;
            if (remoteCallResultCallback != null) {
                remoteCallResultCallback.onRemoteCallResult(str, callResult);
            }
        }
    }

    private static Boolean Code(Boolean bool) {
        return bool != null ? bool : Boolean.valueOf(com.huawei.openalliance.ad.utils.r.V());
    }

    public static void Code() {
        Code = 0;
    }

    private static void Code(final Context context, final AdSlotParam adSlotParam) {
        com.huawei.openalliance.ad.utils.g.Code(new Runnable() { // from class: com.huawei.hms.ads.jd.1
            @Override // java.lang.Runnable
            public void run() {
                List<String> listCode;
                String string;
                AdSlotParam adSlotParam2 = adSlotParam;
                if (adSlotParam2 == null || (listCode = adSlotParam2.Code()) == null || listCode.size() <= 0) {
                    return;
                }
                if (System.currentTimeMillis() - ec.Code(context).j() > jd.V(context)) {
                    try {
                        if (com.huawei.openalliance.ad.utils.w.I() || com.huawei.openalliance.ad.utils.w.F(context)) {
                            JSONObject jSONObject = new JSONObject();
                            jSONObject.put("slotid", listCode.get(0));
                            jSONObject.put("sdk_type", d.d(context));
                            jSONObject.put("uiEngineVer", g.Code());
                            jSONObject.put("sha256", ec.Code(context).al());
                            jSONObject.put("blackIdList", com.huawei.openalliance.ad.utils.aa.V(jd.I()));
                            string = jSONObject.toString();
                        } else {
                            string = listCode.get(0);
                        }
                        com.huawei.openalliance.ad.ipc.g.V(context).Code("reqConfig", string, new RemoteCallResultCallback<AppConfigRsp>() { // from class: com.huawei.hms.ads.jd.1.1
                            @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
                            public void onRemoteCallResult(String str, CallResult<AppConfigRsp> callResult) {
                                if (callResult.getData() != null) {
                                    AppConfigRsp data = callResult.getData();
                                    if (data.Code() == 206) {
                                        ec.Code(context).Code(System.currentTimeMillis());
                                    } else {
                                        ec.Code(context).Code(data);
                                    }
                                }
                            }
                        }, AppConfigRsp.class);
                    } catch (Throwable th2) {
                        ex.I(jd.V, "requestConfig err: %s", th2.getClass().getSimpleName());
                    }
                }
            }
        });
    }

    public static <T> void Code(Context context, String str, AdSlotParam adSlotParam, String str2, RemoteCallResultCallback<T> remoteCallResultCallback, Class<T> cls) {
        Context applicationContext = context.getApplicationContext();
        JSONObject jSONObject = new JSONObject();
        a aVar = new a(applicationContext, remoteCallResultCallback);
        try {
            adSlotParam.Code(ec.Code(applicationContext).r());
            adSlotParam.V(ec.Code(applicationContext).g());
            adSlotParam.D(HiAd.Code(context).I());
            adSlotParam.a(d.d(context));
            adSlotParam.Z(g.Code());
            RequestOptions requestOptionsB = adSlotParam.B();
            if (requestOptionsB == null) {
                requestOptionsB = new RequestOptions();
                adSlotParam.Code(requestOptionsB);
            }
            SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(context.getApplicationContext());
            if (TextUtils.isEmpty(requestOptionsB.getConsent())) {
                requestOptionsB.Code(defaultSharedPreferences.getString("IABTCF_TCString", ""));
            }
            requestOptionsB.V(defaultSharedPreferences.getString(com.huawei.openalliance.ad.constant.w.f13341ce, ""));
            requestOptionsB.I(defaultSharedPreferences.getString(com.huawei.openalliance.ad.constant.w.f13342cf, ""));
            Location locationCode = com.huawei.openalliance.ad.utils.af.Code(applicationContext, requestOptionsB, adSlotParam.Z() != null ? adSlotParam.Z().Code() : null);
            adSlotParam.Code(locationCode);
            com.huawei.openalliance.ad.beans.inner.b bVarS = locationCode.S();
            adSlotParam.C(Integer.valueOf(bVarS.Code()));
            adSlotParam.S(Integer.valueOf(bVarS.V()));
            adSlotParam.F(Integer.valueOf(bVarS.I()));
            if (!Code(applicationContext, applicationContext.getPackageName())) {
                adSlotParam.Code((App) null);
            }
            if (cl.Code(context).V()) {
                adSlotParam.I(com.huawei.openalliance.ad.utils.a.Code(context));
            }
            if (ec.Code(context).ae() && !TextUtils.equals(str, "reqSplashAd")) {
                adSlotParam.B(je.Code(context).Code());
            }
            requestOptionsB.Code(Code(requestOptionsB.D()));
            jSONObject.put("adSlotParam", com.huawei.openalliance.ad.utils.aa.V(adSlotParam));
            jSONObject.put("content", str2);
            jSONObject.put("sdk_kit_ipc_start_ts", System.currentTimeMillis());
            com.huawei.openalliance.ad.ipc.g.V(applicationContext).Code(str, jSONObject.toString(), aVar, cls);
        } catch (JSONException unused) {
            ex.I(V, "requestAd JSONException");
            CallResult<T> callResult = new CallResult<>();
            callResult.setCode(-1);
            callResult.setMsg("requestAd JSONException");
            aVar.onRemoteCallResult(str, callResult);
        }
        Code(applicationContext, adSlotParam);
    }

    private static boolean Code(Context context, String str) {
        return com.huawei.openalliance.ad.constant.cu.Code(str, com.huawei.openalliance.ad.utils.f.B(context, str));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static List<String> I() {
        try {
            if (g.V() != null) {
                return g.V().Code((Bundle) null);
            }
        } catch (Throwable th2) {
            ex.V(V, "get blackTptIdList err: %s", th2.getClass().getSimpleName());
        }
        return null;
    }

    private static boolean I(Context context) {
        return !TextUtils.isEmpty(ec.Code(context).u());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static long V(Context context) {
        int i10;
        ec ecVarCode = ec.Code(context);
        if (Z(context) && (i10 = Code) <= 10) {
            Code = i10 + 1;
            return 0L;
        }
        long jI = ecVarCode.i();
        if (I(context)) {
            jI = ecVarCode.v();
        }
        return jI * 60000;
    }

    private static boolean Z(Context context) {
        return HiAd.Code(context).Z();
    }
}
