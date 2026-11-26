package com.huawei.openalliance.ad.download.app;

import android.content.Context;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.AppInfo;
import com.huawei.openalliance.ad.ipc.CallResult;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import com.huawei.openalliance.ad.utils.aa;
import com.huawei.openalliance.ad.utils.w;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class c {
    private static final String B = "getDownloadStatus";
    private static final String C = "trafficReminderExceptionEvent";
    private static final String Code = "ApDnApi";
    private static final String D = "AutoOpenForbidden";
    private static final String F = "reportFullScreenNotify";
    private static final String I = "pauseDownloadApp";
    private static final String L = "remoteSharedPrefSet";
    private static final String S = "syncAgProtocolStatus";
    private static final String V = "startDownloadApp";
    private static final String Z = "cancelDownloadApp";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f13390a = "reportInstallPermission";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f13391b = "reserveDownloadApp";

    public static <T> T Code(Context context, AppInfo appInfo, Class<T> cls) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("content", aa.V(appInfo));
            return com.huawei.openalliance.ad.ipc.b.Code(context).Code("getDownloadStatus", jSONObject.toString(), cls, Code(appInfo)).getData();
        } catch (JSONException unused) {
            ex.I(Code, "queryTask JSONException");
            return null;
        }
    }

    public static <T> void Code(Context context, int i10, String str, String str2, Class<T> cls) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("ag_protocol_status", i10);
            jSONObject.put("download_app_package", str);
            jSONObject.put("ag_action_name", str2);
            com.huawei.openalliance.ad.ipc.b.Code(context).Code("syncAgProtocolStatus", jSONObject.toString(), cls, true);
        } catch (JSONException unused) {
            ex.I(Code, "syncAgProcolAgreeStatus JSONException");
        }
    }

    public static <T> void Code(Context context, AppDownloadTask appDownloadTask, RemoteCallResultCallback<T> remoteCallResultCallback, Class<T> cls) {
        JSONObject jSONObject = new JSONObject();
        try {
            Code(appDownloadTask, jSONObject);
            com.huawei.openalliance.ad.ipc.g.V(context).Code("startDownloadApp", jSONObject.toString(), remoteCallResultCallback, cls);
        } catch (JSONException unused) {
            Code(remoteCallResultCallback, "startDownload JSONException", "startDownloadApp");
        }
    }

    public static <T> void Code(Context context, String str, AdContentData adContentData, RemoteCallResultCallback<T> remoteCallResultCallback, Class<T> cls) {
        JSONObject jSONObject = new JSONObject();
        if (adContentData != null) {
            try {
                jSONObject.put("content_id", adContentData.L());
                jSONObject.put("templateId", adContentData.aD());
                jSONObject.put("slotid", adContentData.D());
                jSONObject.put("apiVer", adContentData.aE());
            } catch (JSONException unused) {
                Code(remoteCallResultCallback, "reportAnalysisEvent JSONException", "trafficReminderExceptionEvent");
                return;
            }
        }
        jSONObject.put("exception_id", str);
        com.huawei.openalliance.ad.ipc.g.V(context).Code("trafficReminderExceptionEvent", jSONObject.toString(), remoteCallResultCallback, cls);
    }

    public static <T> void Code(Context context, boolean z10, int i10, String str, RemoteCallResultCallback<T> remoteCallResultCallback, Class<T> cls) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("full_screen_notify", z10);
            jSONObject.put("activate_style", i10);
            jSONObject.put("param_key", str);
            com.huawei.openalliance.ad.ipc.h.Code(context, true).Code("reportFullScreenNotify", jSONObject.toString(), remoteCallResultCallback, cls);
            if (w.I()) {
                com.huawei.openalliance.ad.ipc.g.V(context).Code("reportFullScreenNotify", jSONObject.toString(), remoteCallResultCallback, cls);
            }
        } catch (JSONException unused) {
            ex.I(Code, "reportFullScreenNotify JSONException");
        }
    }

    public static <T> void Code(Context context, boolean z10, RemoteCallResultCallback<T> remoteCallResultCallback, Class<T> cls) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("remote_shared_pref_key", D);
            jSONObject.put("remote_shared_pref_value", z10);
            com.huawei.openalliance.ad.ipc.g.V(context).Code("remoteSharedPrefSet", jSONObject.toString(), remoteCallResultCallback, cls);
            if (w.I()) {
                com.huawei.openalliance.ad.ipc.h.Code(context, true).Code("remoteSharedPrefSet", jSONObject.toString(), remoteCallResultCallback, cls);
            }
        } catch (JSONException unused) {
            ex.I(Code, "setAutoOpenForbidden JSONException");
        }
    }

    private static void Code(AppDownloadTask appDownloadTask, JSONObject jSONObject) throws JSONException {
        String strV = aa.V(appDownloadTask);
        ex.Code(Code, "appdownload=%s", strV);
        jSONObject.put("content", strV);
        jSONObject.put("unique_id", (appDownloadTask == null || appDownloadTask.L() == null || appDownloadTask.L().e() == null) ? "" : appDownloadTask.L().e());
    }

    private static <T> void Code(RemoteCallResultCallback<T> remoteCallResultCallback, String str, String str2) {
        ex.I(Code, str);
        if (remoteCallResultCallback != null) {
            CallResult<T> callResult = new CallResult<>();
            callResult.setCode(-1);
            callResult.setMsg(str);
            remoteCallResultCallback.onRemoteCallResult(str2, callResult);
        }
    }

    private static boolean Code(AppDownloadTask appDownloadTask) {
        return appDownloadTask != null && appDownloadTask.m();
    }

    private static boolean Code(AppInfo appInfo) {
        return appInfo != null && appInfo.u();
    }

    public static <T> void I(Context context, AppDownloadTask appDownloadTask, RemoteCallResultCallback<T> remoteCallResultCallback, Class<T> cls) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("content", aa.V(appDownloadTask));
            AppInfo appInfoV = V(appDownloadTask);
            if (appInfoV != null) {
                jSONObject.put("app_info", aa.V(appInfoV));
            }
            com.huawei.openalliance.ad.ipc.h.Code(context, Code(appDownloadTask)).Code("cancelDownloadApp", jSONObject.toString(), remoteCallResultCallback, cls);
        } catch (JSONException unused) {
            Code(remoteCallResultCallback, "cancelDownload JSONException", "cancelDownloadApp");
        }
    }

    private static AppInfo V(AppDownloadTask appDownloadTask) {
        if (appDownloadTask == null || appDownloadTask.L() == null) {
            return null;
        }
        AppInfo appInfo = new AppInfo();
        appInfo.L(appDownloadTask.L().Code());
        appInfo.I(appDownloadTask.L().i());
        appInfo.b(appDownloadTask.j());
        appInfo.j(appDownloadTask.L().Q());
        return appInfo;
    }

    public static <T> void V(Context context, AppDownloadTask appDownloadTask, RemoteCallResultCallback<T> remoteCallResultCallback, Class<T> cls) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("content", aa.V(appDownloadTask));
            AppInfo appInfoV = V(appDownloadTask);
            if (appInfoV != null) {
                jSONObject.put("app_info", aa.V(appInfoV));
            }
            com.huawei.openalliance.ad.ipc.h.Code(context, Code(appDownloadTask)).Code("pauseDownloadApp", jSONObject.toString(), remoteCallResultCallback, cls);
        } catch (JSONException unused) {
            Code(remoteCallResultCallback, "pauseDownload JSONException", "pauseDownloadApp");
        }
    }

    public static <T> void V(Context context, boolean z10, RemoteCallResultCallback<T> remoteCallResultCallback, Class<T> cls) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("has_install_permission", z10);
            com.huawei.openalliance.ad.ipc.h.Code(context, true).Code("reportInstallPermission", jSONObject.toString(), remoteCallResultCallback, cls);
            if (w.I()) {
                com.huawei.openalliance.ad.ipc.g.V(context).Code("reportInstallPermission", jSONObject.toString(), remoteCallResultCallback, cls);
            }
        } catch (JSONException unused) {
            ex.I(Code, "reportInstallPermission JSONException");
        }
    }

    public static <T> void Z(Context context, AppDownloadTask appDownloadTask, RemoteCallResultCallback<T> remoteCallResultCallback, Class<T> cls) {
        JSONObject jSONObject = new JSONObject();
        try {
            Code(appDownloadTask, jSONObject);
            com.huawei.openalliance.ad.ipc.g.V(context).Code("reserveDownloadApp", jSONObject.toString(), remoteCallResultCallback, cls);
        } catch (JSONException unused) {
            Code(remoteCallResultCallback, "reserveDownloadApp JSONException", "reserveDownloadApp");
        }
    }
}
