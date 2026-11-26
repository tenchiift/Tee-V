package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.download.app.AppDownloadTask;

/* JADX INFO: loaded from: classes3.dex */
public abstract class gi implements gj {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f15736a = "DownloadChecker";

    private boolean a(AppDownloadTask appDownloadTask) {
        if (appDownloadTask == null) {
            return false;
        }
        if (appDownloadTask.W() != null) {
            return appDownloadTask.W().intValue() == 6;
        }
        return appDownloadTask.V() != null && appDownloadTask.V().intValue() == 6;
    }

    public abstract void a(Context context, ContentRecord contentRecord);

    @Override // com.huawei.openalliance.ad.ppskit.gj
    public boolean a(Context context, AppDownloadTask appDownloadTask, ContentRecord contentRecord) {
        if (!a(appDownloadTask)) {
            lw.a(f15736a, "not api download");
            return true;
        }
        if (!com.huawei.openalliance.ad.ppskit.utils.ay.b(context)) {
            lw.a(f15736a, "api control hms allowed");
            return true;
        }
        String strA = com.huawei.openalliance.ad.ppskit.utils.ae.a(appDownloadTask.aa());
        if (strA == null) {
            lw.a(f15736a, "cannot get control info by slotId %s", appDownloadTask.aa());
            return true;
        }
        int iC = tf.C(strA);
        lw.a(f15736a, "api control flag:%s", Integer.valueOf(iC));
        if (iC == 0) {
            return true;
        }
        if (iC == 1) {
            a(context, contentRecord);
            return false;
        }
        if (iC != 2) {
            lw.c(f15736a, "invalid apiDownloadFlag value!");
        }
        return false;
    }
}
