package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.download.app.AppDownloadTask;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class gn extends gb {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15740b = "ResumeDownloadCmd";

    public gn() {
        super(ez.f15670y);
    }

    private void a(Context context, AppDownloadTask appDownloadTask, AppDownloadTask appDownloadTask2, String str) {
        appDownloadTask.a(appDownloadTask2.V());
        appDownloadTask.b(appDownloadTask2.W());
        appDownloadTask.c(appDownloadTask2.X());
        appDownloadTask.k(appDownloadTask2.Y());
        appDownloadTask.j(appDownloadTask2.U());
        appDownloadTask.e(appDownloadTask2.l());
        appDownloadTask.a(appDownloadTask2.p());
        if (b(context, str)) {
            appDownloadTask.g(appDownloadTask2.ag());
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) throws JSONException {
        AppInfo appInfoP;
        JSONObject jSONObject = new JSONObject(str3);
        String string = jSONObject.getString("content");
        AppDownloadTask appDownloadTask = (AppDownloadTask) bq.a(string, AppDownloadTask.class, new Class[0]);
        if (lw.a()) {
            lw.a(f15740b, "content: %s", string);
            lw.a(f15740b, "task.isInHmsTaskStack: %s", Boolean.valueOf(appDownloadTask.ag()));
        }
        String strV = !TextUtils.isEmpty(appDownloadTask.v()) ? appDownloadTask.v() : str;
        String strAd = !TextUtils.isEmpty(appDownloadTask.ad()) ? appDownloadTask.ad() : str2;
        ContentRecord contentRecordA = a(context, strV, appDownloadTask);
        fz fzVar = new fz(strV);
        if (!c(context, str) && !fzVar.a(context, appDownloadTask, contentRecordA)) {
            lw.b(f15740b, "ResumeDownloadCmd has no api Permission %s", strV);
            a(dVar);
            return;
        }
        if (contentRecordA != null) {
            contentRecordA.c(appDownloadTask.ae());
            contentRecordA.C(appDownloadTask.aj());
            appInfoP = contentRecordA.P();
        } else {
            appInfoP = null;
        }
        if (appInfoP == null) {
            String strOptString = jSONObject.optString("app_info");
            if (lw.a()) {
                lw.a(f15740b, "appInfo: %s", strOptString);
            }
            AppInfo appInfo = (AppInfo) bq.b(strOptString, AppInfo.class, new Class[0]);
            if (appInfo != null && appInfo.a(appDownloadTask.V())) {
                appInfoP = appInfo;
            }
        }
        if (appInfoP == null) {
            lw.b(f15740b, " appInfo is empty");
            bk.a(dVar, this.f14037a, -4, "");
            return;
        }
        appInfoP.D(appDownloadTask.U());
        AppDownloadTask appDownloadTaskC = com.huawei.openalliance.ad.ppskit.download.app.g.a(context).c(appInfoP);
        if (appDownloadTaskC != null) {
            a(context, appDownloadTaskC, appDownloadTask, str);
            a(context, strV, strAd, appDownloadTaskC, contentRecordA);
            com.huawei.openalliance.ad.ppskit.download.app.g.a(context).a(appDownloadTaskC, true);
        }
        b(dVar);
    }
}
