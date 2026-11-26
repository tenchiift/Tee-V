package com.huawei.hms.ads;

import android.app.Activity;
import android.content.Context;
import android.text.TextUtils;
import com.huawei.hms.ads.jsb.inner.data.JsbCallBackData;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.MaterialClickInfo;
import com.huawei.openalliance.ad.ipc.CallResult;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import java.lang.ref.WeakReference;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public abstract class ag implements ad {
    private static final byte[] B = new byte[0];
    private static WeakReference<Activity> C = null;
    private static final String Z = "JsbBaseCommand";
    protected String Code;
    protected String I;
    protected String V;

    public ag() {
    }

    public ag(String str) {
        this.Code = str;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(AdContentData adContentData, String str) {
        if (adContentData != null) {
            try {
                JSONObject jSONObject = new JSONObject(str);
                String strOptString = TextUtils.isEmpty(jSONObject.optString(com.huawei.openalliance.ad.constant.av.C)) ? "" : jSONObject.optString(com.huawei.openalliance.ad.constant.av.C);
                if (!TextUtils.isEmpty(strOptString)) {
                    adContentData.I(strOptString);
                }
                if (!TextUtils.isEmpty(jSONObject.optString("requestId"))) {
                    adContentData.D(jSONObject.optString("requestId"));
                }
                String strOptString2 = jSONObject.optString(com.huawei.openalliance.ad.constant.av.f13216t);
                String strOptString3 = jSONObject.optString(com.huawei.openalliance.ad.constant.av.f13213q);
                String strOptString4 = jSONObject.optString(com.huawei.openalliance.ad.constant.av.f13217v);
                if (!TextUtils.isEmpty(strOptString2)) {
                    adContentData.q(strOptString2);
                }
                if (!TextUtils.isEmpty(strOptString3)) {
                    adContentData.r(strOptString3);
                }
                if (!TextUtils.isEmpty(strOptString4)) {
                    adContentData.S(strOptString4);
                }
                long jOptLong = jSONObject.optLong(com.huawei.openalliance.ad.constant.av.aQ);
                Long lValueOf = Long.valueOf(jOptLong);
                if (jOptLong == 0) {
                    lValueOf = Long.valueOf(com.huawei.openalliance.ad.utils.ax.Code(strOptString, 0L));
                }
                if (lValueOf.longValue() != 0) {
                    adContentData.Z(lValueOf.longValue());
                }
            } catch (Throwable unused) {
                ex.I(Z, "update content failed");
            }
        }
    }

    public static void Code(RemoteCallResultCallback<String> remoteCallResultCallback, String str, int i10, JsbCallBackData jsbCallBackData) {
        if (remoteCallResultCallback != null) {
            CallResult<String> callResult = new CallResult<>();
            callResult.setCode(i10);
            try {
                callResult.setData(com.huawei.openalliance.ad.utils.aa.V(jsbCallBackData));
            } catch (Throwable th2) {
                androidx.appcompat.widget.x.g("onCallResult ", Z, th2);
            }
            remoteCallResultCallback.onRemoteCallResult(str, callResult);
        }
    }

    public static <T> void Code(RemoteCallResultCallback<String> remoteCallResultCallback, String str, int i10, T t10, boolean z10) {
        Code(remoteCallResultCallback, str, i10, new JsbCallBackData(t10, z10, null));
    }

    public Integer B(String str) {
        try {
            int iOptInt = new JSONObject(str).optInt("source", -111111);
            if (iOptInt != -111111) {
                return Integer.valueOf(iOptInt);
            }
            return null;
        } catch (Throwable unused) {
            ex.Code(Z, "getDownloadSource error");
            return null;
        }
    }

    public MaterialClickInfo C(String str) {
        try {
            JSONObject jSONObject = new JSONObject(str);
            int iOptInt = jSONObject.optInt(com.huawei.openalliance.ad.constant.ba.aj, -111111);
            Integer numValueOf = Integer.valueOf(iOptInt);
            int iOptInt2 = jSONObject.optInt(com.huawei.openalliance.ad.constant.ba.ak, -111111);
            Integer numValueOf2 = Integer.valueOf(iOptInt2);
            String strOptString = jSONObject.optString(com.huawei.openalliance.ad.constant.ba.al, "");
            Float fCode = com.huawei.openalliance.ad.utils.ax.Code(jSONObject.optString(com.huawei.openalliance.ad.constant.ba.ap, "-111111"), Float.valueOf(-111111.0f));
            int iOptInt3 = jSONObject.optInt(com.huawei.openalliance.ad.constant.ba.an, -111111);
            Integer numValueOf3 = Integer.valueOf(iOptInt3);
            int iOptInt4 = jSONObject.optInt(com.huawei.openalliance.ad.constant.ba.ao, -111111);
            Integer numValueOf4 = Integer.valueOf(iOptInt4);
            int iOptInt5 = jSONObject.optInt(com.huawei.openalliance.ad.constant.ba.am, -111111);
            Integer numValueOf5 = Integer.valueOf(iOptInt5);
            if (iOptInt == -111111) {
                numValueOf = null;
            }
            if (iOptInt2 == -111111) {
                numValueOf2 = null;
            }
            if (!com.huawei.openalliance.ad.utils.ax.D(strOptString)) {
                strOptString = null;
            }
            if (fCode.floatValue() == -111111.0f) {
                fCode = null;
            }
            if (iOptInt3 == -111111) {
                numValueOf3 = null;
            }
            if (iOptInt4 == -111111) {
                numValueOf4 = null;
            }
            if (iOptInt5 == -111111) {
                numValueOf5 = null;
            }
            return new MaterialClickInfo.a().Code(numValueOf).V(numValueOf2).Code(strOptString).I(numValueOf5).Code(fCode).Z(numValueOf3).B(numValueOf4).Code();
        } catch (Throwable unused) {
            ex.Code(Z, "getClickInfo error");
            return null;
        }
    }

    @Override // com.huawei.hms.ads.ad
    public Context Code(Context context) {
        synchronized (B) {
            WeakReference<Activity> weakReference = C;
            if (weakReference != null && weakReference.get() != null) {
                context = C.get();
            }
        }
        return context;
    }

    @Override // com.huawei.hms.ads.ad
    public com.huawei.openalliance.ad.utils.g.a Code() {
        return com.huawei.openalliance.ad.utils.g.a.IO;
    }

    @Override // com.huawei.hms.ads.ad
    public Object Code(Context context, String str) {
        ex.I(Z, "direct call is not implemented!");
        throw new IllegalStateException("direct call is not implemented!");
    }

    @Override // com.huawei.hms.ads.ad
    public void Code(Activity activity) {
        synchronized (B) {
            try {
                WeakReference<Activity> weakReference = C;
                if (weakReference == null || weakReference.get() == null) {
                    C = new WeakReference<>(activity);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void Code(Context context, String str, ac acVar) {
        Code(context, str, false, acVar);
    }

    public void Code(Context context, final String str, boolean z10, final ac acVar) {
        JSONObject jSONObject = new JSONObject();
        try {
            JSONObject jSONObject2 = new JSONObject(str);
            jSONObject.put("content_id", jSONObject2.optString("contentId"));
            jSONObject.put("unique_id", jSONObject2.optString(com.huawei.openalliance.ad.constant.av.f13217v));
            jSONObject.put("is_verify_url", z10);
            jSONObject.put("h5_url", this.V);
            if (!TextUtils.isEmpty(jSONObject2.optString("apiVer"))) {
                jSONObject.put("apiVer", jSONObject2.optString("apiVer"));
            }
            if (!TextUtils.isEmpty(jSONObject2.optString("templateId"))) {
                jSONObject.put("templateId", jSONObject2.optString("templateId"));
            }
            if (!TextUtils.isEmpty(jSONObject2.optString("slotid"))) {
                jSONObject.put("slotid", jSONObject2.optString("slotid"));
            }
            com.huawei.openalliance.ad.ipc.g.V(context).Code("queryAdContentData", jSONObject.toString(), new RemoteCallResultCallback<String>() { // from class: com.huawei.hms.ads.ag.1
                @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
                public void onRemoteCallResult(String str2, CallResult<String> callResult) {
                    if (callResult.getCode() != 200) {
                        ex.I(ag.Z, "request ad content, retCode: %s", Integer.valueOf(callResult.getCode()));
                        acVar.Code(null);
                        return;
                    }
                    AdContentData adContentData = (AdContentData) com.huawei.openalliance.ad.utils.aa.V(callResult.getData(), AdContentData.class, new Class[0]);
                    ag.this.Code(adContentData, str);
                    if (adContentData == null) {
                        ex.I(ag.Z, "request ad content is null");
                    }
                    acVar.Code(adContentData);
                }
            }, String.class);
        } catch (Throwable unused) {
            ex.I(Z, "request ad content error");
        }
    }

    public void Code(RemoteCallResultCallback<String> remoteCallResultCallback, boolean z10) {
        Code(remoteCallResultCallback, this.Code, br.f12680b, "", z10);
    }

    @Override // com.huawei.hms.ads.ad
    public void Code(String str) {
        this.V = str;
    }

    public boolean Code(AdContentData adContentData) {
        return adContentData != null && adContentData.av() && jf.Z(adContentData.u());
    }

    public boolean S(String str) {
        try {
            return !com.huawei.openalliance.ad.utils.ax.Code(str) && Integer.parseInt(str.trim()) >= 10000300;
        } catch (Throwable th2) {
            ex.Z("H5Ad", "isSupportImpCtrl() exception: %s", th2.getClass().getSimpleName());
        }
    }

    public void V(RemoteCallResultCallback<String> remoteCallResultCallback, boolean z10) {
        Code(remoteCallResultCallback, this.Code, 1000, "ok", z10);
    }

    @Override // com.huawei.hms.ads.ad
    public void V(String str) {
        this.I = str;
    }

    @Override // com.huawei.hms.ads.ad
    public void execute(Context context, String str, RemoteCallResultCallback<String> remoteCallResultCallback) {
        ex.I(Z, "async execute is not implemented!");
        throw new IllegalStateException("async execute is not implemented!");
    }
}
