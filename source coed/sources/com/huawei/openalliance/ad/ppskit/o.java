package com.huawei.openalliance.ad.ppskit;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import com.huawei.openalliance.ad.ppskit.activity.InnerPPSActivity;
import com.huawei.openalliance.ad.ppskit.activity.InnerPPSArActivity;
import com.huawei.openalliance.ad.ppskit.activity.SafeIntent;
import com.huawei.openalliance.ad.ppskit.activity.TransparencyStatementActivity;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.GlobalShareData;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17195a = "ActivityStarter";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f17196b = 1;

    public static void a(Context context, ContentRecord contentRecord, String str, boolean z10, lr lrVar, boolean z11) {
        try {
            Intent intent = new Intent(context, (Class<?>) InnerPPSActivity.class);
            GlobalShareData globalShareData = new GlobalShareData(contentRecord.h(), str, contentRecord.ac(), false);
            intent.putExtra("content_id", contentRecord.h());
            intent.putExtra("sdk_version", str);
            intent.putExtra("caller_package_name", contentRecord.ac());
            intent.putExtra("need_app_download", z10);
            intent.putExtra("request_id", contentRecord.ak());
            intent.putExtra("show_id", contentRecord.f());
            intent.putExtra("custom_data_key", contentRecord.aG());
            intent.putExtra("user_id_key", contentRecord.aH());
            intent.putExtra("add_flag_activity_new_task", contentRecord.aE() || !(context instanceof Activity) || z11);
            if (!(context instanceof Activity) || z11) {
                intent.addFlags(268959744);
            }
            AppInfo appInfoP = contentRecord.P();
            if (appInfoP != null) {
                intent.putExtra("unique_id", appInfoP.getUniqueId());
            }
            a(intent, lrVar);
            if (!com.huawei.openalliance.ad.ppskit.utils.br.a(contentRecord.ax())) {
                intent.putExtra("contentRecord", bq.b(contentRecord));
            }
            if (1 == contentRecord.ap()) {
                intent.putExtra(com.huawei.openalliance.ad.ppskit.constant.di.Q, 1);
            }
            ic.b(globalShareData);
            intent.setClipData(com.huawei.openalliance.ad.ppskit.constant.aw.ko);
            if (context instanceof Activity) {
                ((Activity) context).startActivityForResult(intent, 1);
            } else {
                context.startActivity(intent);
            }
        } catch (Throwable th2) {
            lw.a(3, th2);
            lw.b(f17195a, "startAdActivity error, %s", th2.getClass().getSimpleName());
        }
    }

    public static void a(Context context, ContentRecord contentRecord, String str, boolean z10, Map<String, String> map) {
        try {
            Intent intent = new Intent(context, (Class<?>) InnerPPSArActivity.class);
            GlobalShareData globalShareData = new GlobalShareData(contentRecord.h(), str, contentRecord.ac(), false);
            intent.putExtra("content_id", contentRecord.h());
            intent.putExtra("sdk_version", str);
            intent.putExtra("caller_package_name", contentRecord.ac());
            intent.putExtra("need_app_download", z10);
            intent.putExtra("request_id", contentRecord.ak());
            intent.putExtra("show_id", contentRecord.f());
            intent.putExtra("custom_data_key", contentRecord.aG());
            intent.putExtra("user_id_key", contentRecord.aH());
            intent.putExtra("add_flag_activity_new_task", contentRecord.aE() || !(context instanceof Activity));
            a(intent, map);
            if (1 == contentRecord.ap()) {
                intent.putExtra(com.huawei.openalliance.ad.ppskit.constant.di.Q, 1);
            }
            ic.b(globalShareData);
            intent.setClipData(com.huawei.openalliance.ad.ppskit.constant.aw.ko);
            if (context instanceof Activity) {
                ((Activity) context).startActivityForResult(intent, 1);
            } else {
                intent.addFlags(268435456);
                context.startActivity(intent);
            }
        } catch (Throwable th2) {
            lw.a(3, th2);
            lw.b(f17195a, "startArActivity error, %s", th2.getClass().getSimpleName());
        }
    }

    private static void a(Intent intent, lr lrVar) {
        lw.a(f17195a, "parseLinkedAdConfig");
        if (intent == null || lrVar == null) {
            return;
        }
        intent.putExtra("linked_custom_linked_video_mode", lrVar.d());
        intent.putExtra("linked_custom_show_id", lrVar.e());
        intent.putExtra("linked_custom_video_progress", lrVar.a());
        intent.putExtra("linked_custom_return_ad_direct", lrVar.c());
        intent.putExtra("linked_custom_mute_state", lrVar.b());
    }

    private static void a(Intent intent, Map<String, String> map) {
        if (map == null || map.isEmpty()) {
            return;
        }
        String str = map.get("arLinkedParams");
        if (de.a(str)) {
            return;
        }
        intent.putExtra("arLinkedParams", str);
    }

    public static boolean a(Context context, AdContentData adContentData) {
        if (context != null && adContentData != null) {
            try {
                lw.b(f17195a, "start transparency activity start.");
                SafeIntent safeIntent = new SafeIntent(new Intent(context, (Class<?>) TransparencyStatementActivity.class));
                safeIntent.putExtra("dsa_url", adContentData.aC());
                if (!(context instanceof Activity)) {
                    safeIntent.addFlags(268435456);
                }
                context.startActivity(safeIntent);
                return true;
            } catch (Throwable th2) {
                lw.c(f17195a, "start transparency err: %s", th2.getClass().getSimpleName());
            }
        }
        return false;
    }

    public static boolean a(Context context, ContentRecord contentRecord) {
        if (context != null && contentRecord != null) {
            try {
                lw.b(f17195a, "start transparency activity start.");
                SafeIntent safeIntent = new SafeIntent(new Intent(context, (Class<?>) TransparencyStatementActivity.class));
                safeIntent.putExtra("dsa_url", contentRecord.bk());
                if (!(context instanceof Activity)) {
                    safeIntent.addFlags(268435456);
                }
                context.startActivity(safeIntent);
                return true;
            } catch (Throwable th2) {
                lw.c(f17195a, "start transparency err: %s", th2.getClass().getSimpleName());
            }
        }
        return false;
    }
}
