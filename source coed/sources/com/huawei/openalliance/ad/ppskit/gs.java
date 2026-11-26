package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ApkInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ContentExt;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ImageInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MediaFile;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Monitor;
import com.huawei.openalliance.ad.ppskit.beans.metadata.VideoInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.v3.Asset;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.download.app.AppDownloadTask;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import java.util.List;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class gs extends gb {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15755b = "StartFatDownloadCmd";

    public gs() {
        super(ez.f15642ab);
    }

    private void a(ContentRecord contentRecord) {
        MetaData metaDataD = contentRecord.d();
        if (metaDataD != null) {
            ApkInfo apkInfoP = metaDataD.p();
            if (apkInfoP != null) {
                apkInfoP.d((String) null);
                apkInfoP.h((String) null);
                apkInfoP.q(null);
                apkInfoP.r(null);
                apkInfoP.b((List<Integer>) null);
            }
            metaDataD.d((String) null);
            metaDataD.a((List<ImageInfo>) null);
            metaDataD.b((List<ImageInfo>) null);
            metaDataD.a((MediaFile) null);
            metaDataD.d((List<MediaFile>) null);
            metaDataD.h(null);
            metaDataD.m(null);
            metaDataD.o(null);
            metaDataD.f((List<String>) null);
            metaDataD.a((ImageInfo) null);
            metaDataD.a((VideoInfo) null);
            contentRecord.b(bq.b(metaDataD));
        }
        contentRecord.j((List<ContentExt>) null);
        contentRecord.l((List<Asset>) null);
        contentRecord.j((String) null);
        contentRecord.w((String) null);
        contentRecord.z(null);
        contentRecord.e(false);
        contentRecord.l((String) null);
        contentRecord.R(null);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        gs gsVar;
        JSONObject jSONObject = new JSONObject(str3);
        String strOptString = jSONObject.optString("content");
        if (lw.a()) {
            lw.a(f15755b, " StartFatDownloadCmd content=%s", strOptString);
        }
        AppDownloadTask appDownloadTask = (AppDownloadTask) bq.a(strOptString, AppDownloadTask.class, new Class[0]);
        String strOptString2 = jSONObject.optString(com.huawei.openalliance.ad.ppskit.constant.di.G);
        String strOptString3 = jSONObject.optString(com.huawei.openalliance.ad.ppskit.constant.di.H);
        String strOptString4 = jSONObject.optString("contentRecord");
        String strOptString5 = jSONObject.optString("unique_id");
        ContentRecord contentRecord = (ContentRecord) bq.a(strOptString4, ContentRecord.class, new Class[0]);
        if (lw.a()) {
            lw.a(f15755b, " paramJsonObjString content=%s", com.huawei.openalliance.ad.ppskit.utils.dp.a(strOptString2));
            lw.a(f15755b, " thirdMonitors content=%s", com.huawei.openalliance.ad.ppskit.utils.dp.a(strOptString3));
            lw.a(f15755b, " adContent content=%s", com.huawei.openalliance.ad.ppskit.utils.dp.a(strOptString4));
        }
        contentRecord.x(str);
        contentRecord.B(str2);
        contentRecord.k(strOptString2);
        if (!TextUtils.isEmpty(strOptString3)) {
            contentRecord.d((List<Monitor>) bq.a(strOptString3, List.class, Monitor.class));
        }
        a(contentRecord);
        if (contentRecord.aV() == 3) {
            com.huawei.openalliance.ad.ppskit.handlers.n.b(context).b(contentRecord);
        } else {
            com.huawei.openalliance.ad.ppskit.handlers.m.a(context).a(contentRecord);
        }
        if (lw.a()) {
            lw.a(f15755b, " callerPkgName=%s", str);
            lw.a(f15755b, " callerSdkVersion=%s", str2);
            lw.a(f15755b, " contentId=%s", appDownloadTask.A());
        }
        contentRecord.c(appDownloadTask.ae());
        AppInfo appInfoP = contentRecord.P();
        if (appInfoP == null) {
            lw.b(f15755b, " appInfo is empty");
            bk.a(dVar, this.f14037a, -4, "");
            return;
        }
        appInfoP.D(appDownloadTask.U());
        appInfoP.s(strOptString5);
        AppDownloadTask appDownloadTaskC = com.huawei.openalliance.ad.ppskit.download.app.g.a(context).c(appInfoP);
        if (appDownloadTaskC == null) {
            ti tiVar = new ti(context, ws.a(context, contentRecord.a()));
            tiVar.a(contentRecord);
            AppDownloadTask appDownloadTaskF = new AppDownloadTask.a().a(true).a(appInfoP).a(tiVar).a(com.huawei.openalliance.ad.ppskit.download.app.g.a(context).d(appInfoP)).b(com.huawei.openalliance.ad.ppskit.download.app.g.a(context).e(appInfoP)).f();
            if (appDownloadTaskF != null) {
                appDownloadTaskF.a(appDownloadTask.V());
                appDownloadTaskF.a(appDownloadTask.p());
                appDownloadTaskF.e(appDownloadTask.l());
                appDownloadTaskF.c(appDownloadTask.X());
                appDownloadTaskF.k(appDownloadTask.Y());
                appDownloadTaskF.j(appDownloadTask.U());
            }
            a(context, str, str2, appDownloadTaskF, contentRecord);
            if (appDownloadTaskF != null) {
                appDownloadTaskF.b(appDownloadTask.W());
            }
            com.huawei.openalliance.ad.ppskit.download.app.g.a(context).c(appDownloadTaskF);
            gsVar = this;
        } else {
            appDownloadTaskC.a(appDownloadTask.V());
            appDownloadTaskC.c(appDownloadTask.X());
            appDownloadTaskC.k(appDownloadTask.Y());
            appDownloadTaskC.j(appDownloadTask.U());
            appDownloadTaskC.e(appDownloadTask.l());
            appDownloadTaskC.a(appDownloadTask.p());
            appDownloadTaskC.b(appDownloadTask.W());
            gsVar = this;
            gsVar.a(context, str, str2, appDownloadTaskC, contentRecord);
            com.huawei.openalliance.ad.ppskit.download.app.g.a(context).a(appDownloadTaskC, true);
        }
        gsVar.b(dVar);
    }
}
