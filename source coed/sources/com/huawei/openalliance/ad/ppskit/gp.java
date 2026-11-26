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
public class gp extends gb {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15742b = "StartDownloadCmd";

    public gp() {
        super(ez.f15668w);
    }

    private void a(Context context, AppDownloadTask appDownloadTask, AppDownloadTask appDownloadTask2, String str) {
        appDownloadTask.a(appDownloadTask2.V());
        appDownloadTask.a(appDownloadTask2.p());
        appDownloadTask.e(appDownloadTask2.l());
        appDownloadTask.c(appDownloadTask2.X());
        appDownloadTask.k(appDownloadTask2.Y());
        appDownloadTask.j(appDownloadTask2.U());
        appDownloadTask.a(appDownloadTask2.V());
        if (b(context, str)) {
            appDownloadTask.g(appDownloadTask2.ag());
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, final d dVar) throws JSONException {
        AppInfo appInfoP;
        JSONObject jSONObject = new JSONObject(str3);
        String string = jSONObject.getString("content");
        String strOptString = jSONObject.optString("unique_id");
        AppDownloadTask appDownloadTask = (AppDownloadTask) bq.a(string, AppDownloadTask.class, new Class[0]);
        if (lw.a()) {
            lw.a(f15742b, "content 1: %s", string);
            lw.a(f15742b, "callerPkgName: %s", str);
            lw.a(f15742b, "task.callerPkgName: %s", appDownloadTask.v());
            lw.a(f15742b, "task.isInHmsTaskStack: %s", Boolean.valueOf(appDownloadTask.ag()));
        }
        if (appDownloadTask.ag()) {
            lw.b(f15742b, "hms task");
        }
        String strB = b(context, str, appDownloadTask);
        String strAd = !TextUtils.isEmpty(appDownloadTask.ad()) ? appDownloadTask.ad() : str2;
        lw.b(f15742b, "callerSdkVersion=: %s, caller= %s, contentId= %s, data=%s", strAd, strB, appDownloadTask.A(), Boolean.valueOf(appDownloadTask.p()));
        ContentRecord contentRecordA = a(context, strB, appDownloadTask);
        fz fzVar = new fz(strB);
        if (!c(context, str) && !fzVar.a(context, appDownloadTask, contentRecordA)) {
            lw.c(f15742b, "StartDownloadCmd has no api Permission %s", strB);
            a(dVar);
            return;
        }
        ti tiVar = null;
        if (contentRecordA != null) {
            contentRecordA.c(appDownloadTask.ae());
            contentRecordA.C(appDownloadTask.aj());
            appInfoP = contentRecordA.P();
        } else {
            lw.b(f15742b, "contentRecord is empty");
            appInfoP = null;
        }
        if (appInfoP == null) {
            lw.b(f15742b, "appInfo is empty");
            bk.a(dVar, this.f14037a, -4, "");
            return;
        }
        appInfoP.D(appDownloadTask.U());
        appInfoP.s(strOptString);
        if (!com.huawei.openalliance.ad.ppskit.utils.ay.b(context) && appInfoP.a(appDownloadTask.V())) {
            lw.b(f15742b, "execute agd download in hms");
            com.huawei.openalliance.ad.ppskit.download.app.l.a(context, string, contentRecordA, strOptString, new lf<String>() { // from class: com.huawei.openalliance.ad.ppskit.gp.1
                @Override // com.huawei.openalliance.ad.ppskit.lf
                public void a(String str4, lb lbVar) {
                    lw.b(gp.f15742b, "start download on remote callback result: %s", Integer.valueOf(lbVar.b()));
                    bk.a(dVar, gp.this.f14037a, lbVar.b(), "");
                }
            }, String.class);
            return;
        }
        AppDownloadTask appDownloadTaskC = com.huawei.openalliance.ad.ppskit.download.app.g.a(context).c(appInfoP);
        if (appDownloadTaskC == null) {
            if (contentRecordA != null) {
                tiVar = new ti(context, ws.a(context, contentRecordA.a()));
                tiVar.a(contentRecordA);
            }
            AppDownloadTask appDownloadTaskF = new AppDownloadTask.a().a(true).a(appInfoP).a(tiVar).a(com.huawei.openalliance.ad.ppskit.download.app.g.a(context).d(appInfoP)).b(com.huawei.openalliance.ad.ppskit.download.app.g.a(context).e(appInfoP)).f();
            if (appDownloadTaskF != null) {
                a(context, appDownloadTaskF, appDownloadTask, str);
            }
            a(context, strB, strAd, appDownloadTaskF, contentRecordA);
            appDownloadTaskF.b(appDownloadTask.W());
            com.huawei.openalliance.ad.ppskit.download.app.g.a(context).c(appDownloadTaskF);
        } else {
            a(context, appDownloadTaskC, appDownloadTask, str);
            a(context, strB, strAd, appDownloadTaskC, contentRecordA);
            appDownloadTaskC.b(appDownloadTask.W());
            com.huawei.openalliance.ad.ppskit.download.app.g.a(context).a(appDownloadTaskC, true);
        }
        b(dVar);
    }
}
