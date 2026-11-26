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
public class gl extends gb {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15738b = "PauseDownloadCmd";

    public gl() {
        super(ez.f15669x);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) throws JSONException {
        AppInfo appInfoP;
        JSONObject jSONObject = new JSONObject(str3);
        String string = jSONObject.getString("content");
        lw.a(f15738b, " PauseDownloadCmd content=%s", string);
        AppDownloadTask appDownloadTask = (AppDownloadTask) bq.a(string, AppDownloadTask.class, new Class[0]);
        String strV = !TextUtils.isEmpty(appDownloadTask.v()) ? appDownloadTask.v() : str;
        String strAd = !TextUtils.isEmpty(appDownloadTask.ad()) ? appDownloadTask.ad() : str2;
        lw.b(f15738b, " caller=" + strV);
        lw.b(f15738b, " contentId=" + appDownloadTask.A());
        ContentRecord contentRecordA = a(context, strV, appDownloadTask);
        fy fyVar = new fy();
        if (!c(context, str) && !fyVar.a(context, appDownloadTask, contentRecordA)) {
            lw.c(f15738b, "PauseDownloadCmd has no api Permission %s", strV);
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
                lw.a(f15738b, "appInfo: %s", strOptString);
            }
            AppInfo appInfo = (AppInfo) bq.b(strOptString, AppInfo.class, new Class[0]);
            if (appInfo != null && appInfo.a(appDownloadTask.V())) {
                appInfoP = appInfo;
            }
        }
        if (appInfoP == null) {
            lw.b(f15738b, " appInfo is empty");
            bk.a(dVar, this.f14037a, -4, "");
            return;
        }
        appInfoP.D(appDownloadTask.U());
        AppDownloadTask appDownloadTaskC = com.huawei.openalliance.ad.ppskit.download.app.g.a(context).c(appInfoP);
        a(context, strV, strAd, appDownloadTaskC, contentRecordA);
        if (appDownloadTaskC != null) {
            appDownloadTaskC.b(appDownloadTask.W());
        }
        com.huawei.openalliance.ad.ppskit.download.app.g.a(context).c(appDownloadTaskC);
        b(dVar);
    }
}
