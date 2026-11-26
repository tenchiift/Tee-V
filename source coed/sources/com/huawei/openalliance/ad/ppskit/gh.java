package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Monitor;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.download.app.AppDownloadTask;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import java.util.List;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class gh extends gb {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15733b = "CmdReserveDownload";

    public class a implements lf<String> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final d f15735b;

        public a(d dVar) {
            this.f15735b = dVar;
        }

        @Override // com.huawei.openalliance.ad.ppskit.lf
        public void a(String str, lb lbVar) {
            lw.b(gh.f15733b, "start download on remote callback result: %s", Integer.valueOf(lbVar.b()));
            bk.a(this.f15735b, gh.this.f14037a, lbVar.b(), "");
        }
    }

    public gh() {
        super(ez.A);
    }

    private ContentRecord a(String str, String str2, JSONObject jSONObject, AppDownloadTask appDownloadTask) {
        String strOptString = jSONObject.optString(com.huawei.openalliance.ad.ppskit.constant.di.G);
        String strOptString2 = jSONObject.optString(com.huawei.openalliance.ad.ppskit.constant.di.H);
        String strOptString3 = jSONObject.optString("contentRecord");
        if (appDownloadTask == null) {
            lw.b(f15733b, "appDownloadTask is null");
            return null;
        }
        if (lw.a()) {
            lw.a(f15733b, " paramJsonObjString content=%s", com.huawei.openalliance.ad.ppskit.utils.dp.a(strOptString));
            lw.a(f15733b, " thirdMonitors content=%s", com.huawei.openalliance.ad.ppskit.utils.dp.a(strOptString2));
            lw.a(f15733b, " adContent content=%s", com.huawei.openalliance.ad.ppskit.utils.dp.a(strOptString3));
        }
        ContentRecord contentRecord = (ContentRecord) bq.a(strOptString3, ContentRecord.class, new Class[0]);
        contentRecord.x(str);
        contentRecord.B(str2);
        contentRecord.k(strOptString);
        if (!TextUtils.isEmpty(strOptString2)) {
            contentRecord.d((List<Monitor>) bq.a(strOptString2, List.class, Monitor.class));
        }
        contentRecord.c(appDownloadTask.ae());
        return contentRecord;
    }

    private AppDownloadTask a(Context context, AppDownloadTask appDownloadTask, AppInfo appInfo, ti tiVar) {
        AppDownloadTask appDownloadTaskF = new AppDownloadTask.a().a(true).a(appInfo).a(tiVar).a(com.huawei.openalliance.ad.ppskit.download.app.g.a(context).d(appInfo)).b(com.huawei.openalliance.ad.ppskit.download.app.g.a(context).e(appInfo)).f();
        if (appDownloadTaskF == null) {
            return null;
        }
        appDownloadTaskF.a(appDownloadTask.V());
        appDownloadTaskF.a(appDownloadTask.p());
        appDownloadTaskF.e(appDownloadTask.l());
        appDownloadTaskF.c(appDownloadTask.X());
        appDownloadTaskF.k(appDownloadTask.Y());
        appDownloadTaskF.j(appDownloadTask.U());
        return appDownloadTaskF;
    }

    private AppInfo a(JSONObject jSONObject, AppDownloadTask appDownloadTask, ContentRecord contentRecord) {
        if (jSONObject == null || appDownloadTask == null || contentRecord == null) {
            return null;
        }
        String strOptString = jSONObject.optString("unique_id");
        AppInfo appInfoP = contentRecord.P();
        appInfoP.D(appDownloadTask.U());
        appInfoP.s(strOptString);
        return appInfoP;
    }

    private ti a(Context context, ContentRecord contentRecord) {
        if (contentRecord == null) {
            return null;
        }
        ti tiVar = new ti(context, ws.a(context, contentRecord.a()));
        tiVar.a(contentRecord);
        return tiVar;
    }

    private void a(String str, String str2, String str3) {
        if (lw.a()) {
            lw.a(f15733b, " CmdReserveDownload content=%s", str3);
            lw.a(f15733b, " callerPkgName=%s", str);
            lw.a(f15733b, " callerSdkVersion=%s", str2);
        }
    }

    private ContentRecord c(Context context, String str, AppDownloadTask appDownloadTask) {
        if (appDownloadTask == null) {
            return null;
        }
        lw.a(f15733b, " contentId=%s", appDownloadTask.A());
        return a(context, str, appDownloadTask);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        JSONObject jSONObject = new JSONObject(str3);
        String strOptString = jSONObject.optString("content");
        a(str, str2, strOptString);
        AppDownloadTask appDownloadTask = (AppDownloadTask) bq.a(strOptString, AppDownloadTask.class, new Class[0]);
        String strB = b(context, str, appDownloadTask);
        ContentRecord contentRecordC = c(context, strB, appDownloadTask);
        if (contentRecordC == null) {
            contentRecordC = a(strB, str2, jSONObject, appDownloadTask);
        }
        ContentRecord contentRecord = contentRecordC;
        AppInfo appInfoA = a(jSONObject, appDownloadTask, contentRecord);
        AppDownloadTask appDownloadTaskA = a(context, appDownloadTask, appInfoA, a(context, contentRecord));
        a(context, strB, str2, appDownloadTaskA, contentRecord);
        if (appDownloadTaskA != null) {
            appDownloadTaskA.b(appDownloadTask.W());
        }
        if (appInfoA == null || contentRecord == null || appDownloadTaskA == null) {
            lw.b(f15733b, " invalid task");
            bk.a(dVar, this.f14037a, -4, "");
        } else if (!com.huawei.openalliance.ad.ppskit.utils.ay.b(context)) {
            lw.b(f15733b, "sdk call remote to reserve app");
            com.huawei.openalliance.ad.ppskit.download.app.l.b(context, strOptString, contentRecord, appInfoA.getUniqueId(), new a(dVar), String.class);
        } else {
            lw.b(f15733b, " reserve app");
            com.huawei.openalliance.ad.ppskit.download.app.a.a(context).c(appDownloadTaskA);
            b(dVar);
        }
    }
}
