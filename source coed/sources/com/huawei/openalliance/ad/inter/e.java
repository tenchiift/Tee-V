package com.huawei.openalliance.ad.inter;

import android.content.Context;
import android.os.Bundle;
import android.text.TextUtils;
import com.huawei.hms.ads.ce;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.uiengine.IGlobalUtil;
import com.huawei.hms.ads.uiengine.IPPSUiEngineCallback;
import com.huawei.openalliance.ad.constant.bk;
import com.huawei.openalliance.ad.constant.bx;
import com.huawei.openalliance.ad.ipc.CallResult;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import com.huawei.openalliance.ad.utils.ax;
import com.huawei.openalliance.ad.utils.az;
import com.huawei.openalliance.ad.utils.w;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Callable;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class e extends IGlobalUtil.b {
    private static final String D = "onActivityStartFinish";
    private static final byte[] F = new byte[0];
    private static e L = null;
    private static final String S = "GlobalUtil";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private List<IPPSUiEngineCallback> f13474a = new ArrayList();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Context f13475b;

    public static class a implements RemoteCallResultCallback<String> {
        private Context Code;
        private String I;
        private final IPPSUiEngineCallback V;

        public a(Context context, IPPSUiEngineCallback iPPSUiEngineCallback, String str) {
            this.Code = context;
            this.V = iPPSUiEngineCallback;
            this.I = str;
        }

        private String Code() {
            if (!com.huawei.openalliance.ad.utils.f.Code(com.huawei.openalliance.ad.ipc.g.V(this.Code).Z())) {
                try {
                    if (TextUtils.isEmpty(this.I)) {
                        return null;
                    }
                    try {
                        JSONObject jSONObject = new JSONObject();
                        jSONObject.put("url", this.I);
                        CallResult callResultCode = com.huawei.openalliance.ad.ipc.b.Code(this.Code).Code("queryFilePath", jSONObject.toString(), String.class, true);
                        if (callResultCode != null && 200 == callResultCode.getCode()) {
                            ex.V(e.S, "getFilePathFromKit success");
                            String strOptString = new JSONObject((String) callResultCode.getData()).optString("filePath");
                            ex.V(e.S, "filepath from kit : %s", strOptString);
                            return strOptString;
                        }
                    } catch (Throwable th2) {
                        ex.I(e.S, "getFilePathFromKit err: %s", th2.getClass().getSimpleName());
                    }
                } catch (Throwable th3) {
                    ex.V(e.S, "get path err: %s", th3.getClass().getSimpleName());
                }
            }
            return null;
        }

        private void Code(String str) {
            Bundle bundle = new Bundle();
            bundle.putString("filePath", str);
            this.V.onCallResult(bk.d.V, bundle);
        }

        @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
        public void onRemoteCallResult(String str, CallResult<String> callResult) {
            String strCode;
            try {
                if (ax.Code(callResult.getData()) || !callResult.getData().startsWith(bx.CONTENT.toString())) {
                    strCode = Code();
                    if (TextUtils.isEmpty(strCode)) {
                        this.V.onCallResult(bk.d.V, null);
                        return;
                    }
                } else {
                    strCode = callResult.getData();
                }
                Code(strCode);
            } catch (Throwable th2) {
                ex.V(e.S, "getFilePath err: %s", th2.getClass().getSimpleName());
            }
        }
    }

    private e(Context context) {
        this.f13475b = context;
    }

    public static e Code(Context context) {
        return V(context);
    }

    private static e V(Context context) {
        e eVar;
        synchronized (F) {
            try {
                if (L == null) {
                    L = new e(context);
                }
                eVar = L;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return eVar;
    }

    public void V() {
        for (IPPSUiEngineCallback iPPSUiEngineCallback : this.f13474a) {
            if (iPPSUiEngineCallback != null) {
                try {
                    iPPSUiEngineCallback.onCallResult(D, null);
                } catch (Throwable th2) {
                    ex.V(S, "onCallResult err: %s", th2.getClass().getSimpleName());
                }
            }
        }
    }

    @Override // com.huawei.hms.ads.uiengine.IGlobalUtil
    public void getFilePath(String str, IPPSUiEngineCallback iPPSUiEngineCallback) {
        com.huawei.openalliance.ad.ipc.g.V(this.f13475b).Code("queryContentPath", str, new a(this.f13475b, iPPSUiEngineCallback, str), String.class);
    }

    @Override // com.huawei.hms.ads.uiengine.IGlobalUtil
    public String getFilePathDirect(final String str) {
        try {
            String str2 = (String) az.Code(new Callable<String>() { // from class: com.huawei.openalliance.ad.inter.e.1
                @Override // java.util.concurrent.Callable
                /* JADX INFO: renamed from: Code, reason: merged with bridge method [inline-methods] */
                public String call() {
                    return (String) com.huawei.openalliance.ad.ipc.b.Code(e.this.f13475b).Code("queryContentPath", str, String.class).getData();
                }
            }, null);
            ex.Code(S, "filePath = %s", str2);
            if (TextUtils.isEmpty(str2)) {
                return null;
            }
            return str2;
        } catch (Throwable th2) {
            ex.V(S, "getFilePath err: %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.hms.ads.uiengine.IGlobalUtil
    public String getFilePathDirectByCacheType(final String str, final int i10) {
        try {
            String str2 = (String) az.Code(new Callable<String>() { // from class: com.huawei.openalliance.ad.inter.e.2
                @Override // java.util.concurrent.Callable
                /* JADX INFO: renamed from: Code, reason: merged with bridge method [inline-methods] */
                public String call() {
                    CallResult callResultCode;
                    if (w.D(e.this.f13475b)) {
                        JSONObject jSONObject = new JSONObject();
                        try {
                            jSONObject.put("url", str);
                            jSONObject.put("apiVer", i10);
                        } catch (Throwable th2) {
                            ex.V(e.S, "make param err: %s", th2.getClass().getSimpleName());
                        }
                        callResultCode = com.huawei.openalliance.ad.ipc.b.Code(e.this.f13475b).Code("queryContentPath", jSONObject.toString(), String.class);
                    } else {
                        callResultCode = com.huawei.openalliance.ad.ipc.b.Code(e.this.f13475b).Code("queryContentPath", str, String.class);
                    }
                    return (String) callResultCode.getData();
                }
            }, null);
            ex.Code(S, "filePath = %s", str2);
            if (TextUtils.isEmpty(str2)) {
                return null;
            }
            return str2;
        } catch (Throwable th2) {
            ex.V(S, "getFilePath err: %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.hms.ads.uiengine.IGlobalUtil
    public com.huawei.hms.ads.uiengine.b getMultiMediaPlayingManager() {
        ce.Code(this.f13475b).Code(HiAd.Code(this.f13475b).V());
        return ce.Code(this.f13475b);
    }

    @Override // com.huawei.hms.ads.uiengine.IGlobalUtil
    public void registerActivityStartCallBack(IPPSUiEngineCallback iPPSUiEngineCallback) {
        ex.V(S, "registerActivityStartCallBack");
        if (iPPSUiEngineCallback != null) {
            this.f13474a.add(iPPSUiEngineCallback);
        }
    }

    @Override // com.huawei.hms.ads.uiengine.IGlobalUtil
    public void unregisterActivityStartCallBack(IPPSUiEngineCallback iPPSUiEngineCallback) {
        ex.V(S, "unregisterActivityStartCallBack");
        if (iPPSUiEngineCallback != null) {
            this.f13474a.remove(iPPSUiEngineCallback);
        }
    }
}
