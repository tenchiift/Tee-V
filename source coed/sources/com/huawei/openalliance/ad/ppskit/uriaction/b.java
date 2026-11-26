package com.huawei.openalliance.ad.ppskit.uriaction;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.download.app.AppDownloadTask;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.th;
import com.huawei.openalliance.ad.ppskit.ti;
import com.huawei.openalliance.ad.ppskit.ws;
import com.huawei.openalliance.ad.ppskit.xe;

/* JADX INFO: loaded from: classes3.dex */
public class b extends xe {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18089a = "AppDeepLinkAction";

    public b(Context context, ContentRecord contentRecord) {
        super(context, contentRecord);
    }

    private void e() {
        th.a(this.f20140c, this.f20141d, "intentFail", (Integer) 3, Integer.valueOf(com.huawei.openalliance.ad.ppskit.utils.n.a(this.f20140c, this.f20141d.P().m()) ? 2 : 1));
    }

    @Override // com.huawei.openalliance.ad.ppskit.xe
    public boolean a() {
        String str;
        lw.b(f18089a, "handle AppDeepLinkAction");
        try {
            ContentRecord contentRecord = this.f20141d;
            if (contentRecord != null && contentRecord.P() != null) {
                AppInfo appInfoP = this.f20141d.P();
                Intent intentA = com.huawei.openalliance.ad.ppskit.utils.n.a(this.f20140c, appInfoP.l(), appInfoP.m());
                if (intentA == null) {
                    lw.c(f18089a, "cannot find target activity");
                    e();
                    return c();
                }
                if (!(this.f20140c instanceof Activity)) {
                    intentA.addFlags(268435456);
                }
                intentA.setClipData(aw.ko);
                this.f20140c.startActivity(intentA);
                if (!TextUtils.isEmpty(appInfoP.getPackageName())) {
                    Context context = this.f20140c;
                    ti tiVar = new ti(context, ws.a(context, this.f20141d.a()));
                    tiVar.a(this.f20141d);
                    AppDownloadTask appDownloadTaskF = new AppDownloadTask.a().a(appInfoP).a(tiVar).f();
                    appDownloadTaskF.d(System.currentTimeMillis());
                    com.huawei.openalliance.ad.ppskit.download.app.m.a(this.f20140c).a(appInfoP.getPackageName(), appDownloadTaskF);
                }
                b("appmarket");
                th.a(this.f20140c, this.f20141d, "intentSuccess", (Integer) 3, (Integer) null);
                return true;
            }
            lw.b(f18089a, "getAppInfo is null");
            return c();
        } catch (ActivityNotFoundException unused) {
            str = "activity not exist";
            lw.c(f18089a, str);
        } catch (Exception unused2) {
            str = "handle intent url fail";
            lw.c(f18089a, str);
        }
    }
}
