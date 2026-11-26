package com.huawei.openalliance.ad.ppskit.uriaction;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.download.local.AppLocalDownloadTask;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.xe;

/* JADX INFO: loaded from: classes3.dex */
public class m extends xe {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18113a = "OpenMiniPageAction";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f18114b;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private String f18115f;

    public m(Context context, ContentRecord contentRecord) {
        super(context, contentRecord);
        this.f18114b = 1;
    }

    private AppLocalDownloadTask a(AppInfo appInfo) {
        AppLocalDownloadTask appLocalDownloadTaskB = com.huawei.openalliance.ad.ppskit.download.local.d.a().b(appInfo);
        if (appLocalDownloadTaskB != null) {
            appLocalDownloadTaskB.a(Integer.valueOf(this.f18114b));
            ContentRecord contentRecord = this.f20141d;
            if (contentRecord != null) {
                appLocalDownloadTaskB.d(contentRecord.g());
                appLocalDownloadTaskB.e(this.f20141d.W());
                appLocalDownloadTaskB.h(this.f20141d.h());
                appLocalDownloadTaskB.b(this.f20141d.f());
                appLocalDownloadTaskB.a(this.f20141d.aE());
                if (TextUtils.isEmpty(appLocalDownloadTaskB.h())) {
                    appLocalDownloadTaskB.f(this.f20141d.ac());
                    appLocalDownloadTaskB.g(this.f20141d.aj());
                }
                appLocalDownloadTaskB.k(this.f20141d.aU());
                appLocalDownloadTaskB.b(this.f20141d.aV());
            }
            appLocalDownloadTaskB.a(this.f18115f);
            return appLocalDownloadTaskB;
        }
        AppLocalDownloadTask appLocalDownloadTaskA = new AppLocalDownloadTask.a().a(appInfo).a();
        if (appLocalDownloadTaskA != null) {
            appLocalDownloadTaskA.a(Integer.valueOf(this.f18114b));
            appLocalDownloadTaskA.a(this.f18115f);
            appLocalDownloadTaskA.a(this.f20141d);
            ContentRecord contentRecord2 = this.f20141d;
            if (contentRecord2 != null) {
                appLocalDownloadTaskA.e(contentRecord2.W());
                appLocalDownloadTaskA.d(this.f20141d.g());
                appLocalDownloadTaskA.h(this.f20141d.h());
                appLocalDownloadTaskA.b(this.f20141d.f());
                appLocalDownloadTaskA.f(this.f20141d.ac());
                appLocalDownloadTaskA.g(this.f20141d.aj());
                appLocalDownloadTaskA.a(this.f20141d.aE());
                appLocalDownloadTaskA.k(this.f20141d.aU());
                appLocalDownloadTaskA.b(this.f20141d.aV());
            }
        }
        return appLocalDownloadTaskA;
    }

    public void a(int i10) {
        this.f18114b = i10;
    }

    public void a(String str) {
        this.f18115f = str;
    }

    @Override // com.huawei.openalliance.ad.ppskit.xe
    public boolean a() {
        lw.b(f18113a, "handle OpenMiniPageAction");
        ContentRecord contentRecord = this.f20141d;
        if (contentRecord == null || contentRecord.P() == null) {
            lw.b(f18113a, "getAppInfo is null");
            return c();
        }
        AppInfo appInfoP = this.f20141d.P();
        if (appInfoP != null && com.huawei.openalliance.ad.ppskit.utils.n.a(this.f20140c, appInfoP.getPackageName())) {
            lw.b(f18113a, "app installed");
            return c();
        }
        AppLocalDownloadTask appLocalDownloadTaskA = a(appInfoP);
        if (appLocalDownloadTaskA == null) {
            lw.b(f18113a, "downloadTask is null");
            return c();
        }
        com.huawei.openalliance.ad.ppskit.download.local.d.a().a(appLocalDownloadTaskA);
        b("appminimarket");
        return true;
    }
}
