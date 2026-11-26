package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.download.app.AppDownloadTask;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.tf;

/* JADX INFO: loaded from: classes3.dex */
public class bm {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18446a = "InstallAuthorUtil";

    public static boolean a(AppDownloadTask appDownloadTask, Context context) {
        if (appDownloadTask != null) {
            ContentRecord contentRecordA = appDownloadTask.R().a();
            String strT = contentRecordA.T();
            int iA = tf.A(strT);
            boolean zE = tf.e(strT);
            int iK = dh.K(context);
            boolean zA = di.a(context, contentRecordA.ac());
            if ((iA <= 3 || zE) && com.huawei.openalliance.ad.ppskit.download.app.c.a(iA, iK, zA) > 0) {
                return true;
            }
        }
        return false;
    }

    public static boolean b(AppDownloadTask appDownloadTask, Context context) {
        boolean zB = tf.B(appDownloadTask.R().a().T());
        String packageName = !ay.b(context) ? context.getPackageName() : appDownloadTask.v();
        if (dh.e(context, packageName) || dh.e(context, context.getPackageName())) {
            return true;
        }
        lw.b(f18446a, "app is backGround, caller:%s", packageName);
        return zB;
    }
}
