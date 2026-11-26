package com.huawei.openalliance.ad.ppskit.download.app;

import android.content.Context;
import android.content.Intent;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.msgnotify.PersistentMessageCenter;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f15366a = "AppOpenNotification";

    private static void a(Context context, AppInfo appInfo) {
        Intent intent = new Intent();
        intent.setAction(d.f15298e);
        intent.putExtra(d.f15304l, appInfo == null ? "" : appInfo.getPackageName());
        if (ay.b(context)) {
            context.sendBroadcast(intent);
        } else {
            PersistentMessageCenter.getInstance().notifyMessage(context.getPackageName(), "appInnerNotification", intent);
        }
    }

    public static void a(Context context, AppInfo appInfo, ContentRecord contentRecord) {
        if (context == null || contentRecord == null) {
            lw.c(f15366a, "onAppOpen, param error");
        } else {
            a(context, appInfo);
            b(context, appInfo, contentRecord);
        }
    }

    private static void b(Context context, AppInfo appInfo, ContentRecord contentRecord) {
        Intent intent = new Intent("com.huawei.hms.pps.action.PPS_APP_OPEN");
        intent.setPackage(contentRecord.ac());
        intent.putExtra("appInfo", bq.b(appInfo));
        if (ay.b(context)) {
            context.sendBroadcast(intent);
        } else {
            PersistentMessageCenter.getInstance().notifyMessage(context.getPackageName(), "appInnerNotification", intent);
        }
    }
}
