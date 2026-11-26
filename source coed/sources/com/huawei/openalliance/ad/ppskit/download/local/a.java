package com.huawei.openalliance.ad.ppskit.download.local;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.beans.metadata.LocalChannelInfo;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.kz;
import com.huawei.openalliance.ad.ppskit.lb;
import com.huawei.openalliance.ad.ppskit.lc;
import com.huawei.openalliance.ad.ppskit.le;
import com.huawei.openalliance.ad.ppskit.lf;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f15447a = "ApDnApi";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15448b = "startDownloadApp";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f15449c = "pauseDownloadApp";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f15450d = "cancelDownloadApp";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f15451e = "getDownloadStatus";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f15452f = "trafficReminderExceptionEvent";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f15453g = "installDialogException";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final String f15454h = "syncAgProtocolStatus";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final String f15455i = "reserveDownloadApp";

    private static AppInfo a(AppLocalDownloadTask appLocalDownloadTask) {
        if (appLocalDownloadTask == null || appLocalDownloadTask.a() == null) {
            return null;
        }
        AppInfo appInfo = new AppInfo();
        appInfo.a(appLocalDownloadTask.a().getPackageName());
        appInfo.o(appLocalDownloadTask.a().c());
        appInfo.D(appLocalDownloadTask.o());
        appInfo.p(appLocalDownloadTask.a().d());
        return appInfo;
    }

    private static le a(Context context, AppLocalDownloadTask appLocalDownloadTask) {
        return (appLocalDownloadTask == null || !appLocalDownloadTask.r()) ? le.b(context) : lc.a(context);
    }

    public static <T> T a(Context context, AppInfo appInfo, Class<T> cls) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("content", bq.b(appInfo));
            return (T) kz.a(context).a("getDownloadStatus", jSONObject.toString(), cls, a(appInfo)).a();
        } catch (JSONException unused) {
            lw.c(f15447a, "queryTask JSONException");
            return null;
        }
    }

    public static <T> void a(Context context, int i10, String str, String str2, Class<T> cls) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("ag_protocol_status", i10);
            jSONObject.put("download_app_package", str);
            jSONObject.put("ag_action_name", str2);
            kz.a(context).a("syncAgProtocolStatus", jSONObject.toString(), cls, true);
        } catch (JSONException unused) {
            lw.c(f15447a, "syncAgProcolAgreeStatus JSONException");
        }
    }

    public static <T> void a(Context context, AppLocalDownloadTask appLocalDownloadTask, lf<T> lfVar, Class<T> cls) {
        JSONObject jSONObject = new JSONObject();
        try {
            a(appLocalDownloadTask, jSONObject);
            le.b(context).a("startDownloadApp", jSONObject.toString(), lfVar, cls);
        } catch (JSONException unused) {
            a(lfVar, "startDownload JSONException", "startDownloadApp");
        }
    }

    public static <T> void a(Context context, String str, ContentRecord contentRecord, lf<T> lfVar, Class<T> cls) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("content_id", contentRecord.h());
            jSONObject.put("exception_id", str);
            jSONObject.put("sdk_version", contentRecord.aj());
            jSONObject.put("package_name", contentRecord.ac());
            jSONObject.put("slotid", contentRecord.g());
            le.b(context).a("trafficReminderExceptionEvent", jSONObject.toString(), lfVar, cls);
        } catch (JSONException unused) {
            a(lfVar, "reportAnalysisEvent JSONException", "trafficReminderExceptionEvent");
        }
    }

    public static <T> void a(Context context, String str, String str2, String str3, LocalChannelInfo localChannelInfo, lf<T> lfVar, Class<T> cls) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("content", bq.b(localChannelInfo));
            jSONObject.put("exception_id", str);
            jSONObject.put("sdk_version", str3);
            jSONObject.put("package_name", str2);
            le.b(context).a("installDialogException", jSONObject.toString(), lfVar, cls);
        } catch (JSONException unused) {
            a(lfVar, "reportInstallDialogStatus JSONException", "installDialogException");
        }
    }

    private static void a(AppLocalDownloadTask appLocalDownloadTask, JSONObject jSONObject) throws JSONException {
        String strB = bq.b(appLocalDownloadTask);
        lw.a(f15447a, "appdownload=%s", strB);
        jSONObject.put("content", strB);
        jSONObject.put("unique_id", (appLocalDownloadTask == null || appLocalDownloadTask.a() == null || appLocalDownloadTask.a().getUniqueId() == null) ? "" : appLocalDownloadTask.a().getUniqueId());
    }

    private static <T> void a(lf<T> lfVar, String str, String str2) {
        lw.c(f15447a, str);
        if (lfVar == null) {
            return;
        }
        lb<T> lbVar = new lb();
        lbVar.a(-1);
        lbVar.a(str);
        lfVar.a(str2, lbVar);
    }

    private static boolean a(AppInfo appInfo) {
        return appInfo != null && appInfo.a((Integer) 5);
    }

    public static <T> void b(Context context, AppLocalDownloadTask appLocalDownloadTask, lf<T> lfVar, Class<T> cls) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("content", bq.b(appLocalDownloadTask));
            AppInfo appInfoA = a(appLocalDownloadTask);
            if (appInfoA != null) {
                jSONObject.put("app_info", bq.b(appInfoA));
            }
            a(context, appLocalDownloadTask).a("pauseDownloadApp", jSONObject.toString(), lfVar, cls);
        } catch (JSONException unused) {
            a(lfVar, "pauseDownload JSONException", "pauseDownloadApp");
        }
    }

    public static <T> void c(Context context, AppLocalDownloadTask appLocalDownloadTask, lf<T> lfVar, Class<T> cls) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("content", bq.b(appLocalDownloadTask));
            AppInfo appInfoA = a(appLocalDownloadTask);
            if (appInfoA != null) {
                jSONObject.put("app_info", bq.b(appInfoA));
            }
            a(context, appLocalDownloadTask).a("cancelDownloadApp", jSONObject.toString(), lfVar, cls);
        } catch (JSONException unused) {
            a(lfVar, "cancelDownload JSONException", "cancelDownloadApp");
        }
    }

    public static <T> void d(Context context, AppLocalDownloadTask appLocalDownloadTask, lf<T> lfVar, Class<T> cls) {
        JSONObject jSONObject = new JSONObject();
        try {
            a(appLocalDownloadTask, jSONObject);
            le.b(context).a("reserveDownloadApp", jSONObject.toString(), lfVar, cls);
        } catch (JSONException unused) {
            a(lfVar, "reserveDownloadApp JSONException", "reserveDownloadApp");
        }
    }
}
