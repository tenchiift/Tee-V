package com.huawei.openalliance.ad.ppskit.download.local;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.download.local.base.LocalDownloadTask;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.jc;
import com.huawei.openalliance.ad.ppskit.lb;
import com.huawei.openalliance.ad.ppskit.lf;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ay;

/* JADX INFO: loaded from: classes3.dex */
public class d extends com.huawei.openalliance.ad.ppskit.download.local.base.b<AppLocalDownloadTask> {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f15500d = "ApDnMgr";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final byte[] f15501e = new byte[0];

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static d f15502f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private c f15503g;

    public static class a implements lf<String> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private AppLocalDownloadTask f15508a;

        public a(AppLocalDownloadTask appLocalDownloadTask) {
            this.f15508a = appLocalDownloadTask;
        }

        @Override // com.huawei.openalliance.ad.ppskit.lf
        public void a(String str, lb<String> lbVar) {
            if (lbVar.b() == -1 || this.f15508a == null) {
                return;
            }
            lw.b(d.f15500d, " onRemoteCallResult task is success:" + this.f15508a.g());
        }
    }

    private d(Context context) {
        super(context);
        super.b();
        c cVar = new c(context);
        this.f15503g = cVar;
        super.a(cVar);
    }

    public static d a() {
        d dVar;
        synchronized (f15501e) {
            try {
                dVar = f15502f;
                if (dVar == null) {
                    throw new jc("AppLocalDownloadManager instance is not init!");
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return dVar;
    }

    public static void a(Context context) {
        synchronized (f15501e) {
            try {
                if (f15502f == null) {
                    f15502f = new d(context);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private static boolean c(AppInfo appInfo) {
        return appInfo == null || TextUtils.isEmpty(appInfo.getPackageName());
    }

    private boolean e(AppLocalDownloadTask appLocalDownloadTask) {
        if (appLocalDownloadTask == null) {
            return false;
        }
        while (appLocalDownloadTask.q()) {
            lw.b(f15500d, "switch next install way succ, curInstallWay:%s", appLocalDownloadTask.o());
            if (!appLocalDownloadTask.r() || ay.f(this.f15478a)) {
                return true;
            }
        }
        lw.b(f15500d, "switch next install way fail, curInstallWay:%s", appLocalDownloadTask.o());
        return false;
    }

    private boolean f(AppLocalDownloadTask appLocalDownloadTask) {
        ContentRecord contentRecordM = appLocalDownloadTask.m();
        if (contentRecordM != null) {
            return new com.huawei.openalliance.ad.ppskit.uriaction.b(this.f15478a, contentRecordM).a();
        }
        return false;
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.base.b
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public AppLocalDownloadTask b(String str) {
        LocalDownloadTask localDownloadTaskB = super.b(str);
        AppLocalDownloadTask appLocalDownloadTask = localDownloadTaskB instanceof AppLocalDownloadTask ? (AppLocalDownloadTask) localDownloadTaskB : null;
        if (appLocalDownloadTask == null) {
            AppInfo appInfo = new AppInfo();
            appInfo.a(str);
            appInfo.o("5");
            RemoteAppDownloadTask remoteAppDownloadTask = (RemoteAppDownloadTask) com.huawei.openalliance.ad.ppskit.download.local.a.a(this.f15478a, appInfo, RemoteAppDownloadTask.class);
            if (remoteAppDownloadTask != null) {
                lw.b(f15500d, " remote task is exist, create proxy task");
                AppLocalDownloadTask appLocalDownloadTaskA = remoteAppDownloadTask.a(appInfo);
                super.a((LocalDownloadTask) appLocalDownloadTaskA);
                return appLocalDownloadTaskA;
            }
        }
        return appLocalDownloadTask;
    }

    public void a(ContentRecord contentRecord) {
        lw.b(f15500d, "user cancel");
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.base.b
    public void a(final AppLocalDownloadTask appLocalDownloadTask) {
        if (appLocalDownloadTask == null) {
            return;
        }
        if (!appLocalDownloadTask.p()) {
            com.huawei.openalliance.ad.ppskit.download.local.a.a(this.f15478a, appLocalDownloadTask, new lf<String>() { // from class: com.huawei.openalliance.ad.ppskit.download.local.d.1
                @Override // com.huawei.openalliance.ad.ppskit.lf
                public void a(String str, lb lbVar) {
                    if (lbVar.b() != -1) {
                        d.super.a((LocalDownloadTask) appLocalDownloadTask);
                    }
                }
            }, String.class);
            return;
        }
        AppInfo appInfoA = appLocalDownloadTask.a();
        if (appInfoA == null || TextUtils.isEmpty(appInfoA.l()) || !f(appLocalDownloadTask)) {
            lw.b(f15500d, "can not open Ag detail");
            d(appLocalDownloadTask);
        }
    }

    public void a(AppInfo appInfo) {
        if (c(appInfo)) {
            return;
        }
        final AppLocalDownloadTask appLocalDownloadTaskB = b(appInfo);
        if (appLocalDownloadTaskB != null) {
            com.huawei.openalliance.ad.ppskit.download.local.a.c(this.f15478a, appLocalDownloadTaskB, new lf<String>() { // from class: com.huawei.openalliance.ad.ppskit.download.local.d.2
                @Override // com.huawei.openalliance.ad.ppskit.lf
                public void a(String str, lb<String> lbVar) {
                    if (lbVar.b() == 200 && String.valueOf(Boolean.TRUE).equals(lbVar.a())) {
                        d.super.c((LocalDownloadTask) appLocalDownloadTaskB);
                        lw.b(d.f15500d, " removeTask task is success:" + appLocalDownloadTaskB.g());
                    }
                }
            }, String.class);
            return;
        }
        lw.b(f15500d, " removeTask failed:" + appInfo.getPackageName());
    }

    public void a(AppInfo appInfo, com.huawei.openalliance.ad.ppskit.download.local.base.e eVar) {
        if (c(appInfo)) {
            return;
        }
        this.f15503g.a(appInfo.getPackageName(), eVar);
    }

    public AppLocalDownloadTask b(AppInfo appInfo) {
        if (c(appInfo)) {
            return null;
        }
        LocalDownloadTask localDownloadTaskB = super.b(appInfo.getPackageName());
        if (localDownloadTaskB != null && (localDownloadTaskB instanceof AppLocalDownloadTask)) {
            return (AppLocalDownloadTask) localDownloadTaskB;
        }
        RemoteAppDownloadTask remoteAppDownloadTask = (RemoteAppDownloadTask) com.huawei.openalliance.ad.ppskit.download.local.a.a(this.f15478a, appInfo, RemoteAppDownloadTask.class);
        if (remoteAppDownloadTask == null) {
            return null;
        }
        lw.b(f15500d, " remote task is exist, create proxy task");
        AppLocalDownloadTask appLocalDownloadTaskA = remoteAppDownloadTask.a(appInfo);
        super.a((LocalDownloadTask) appLocalDownloadTaskA);
        return appLocalDownloadTaskA;
    }

    public void b(AppLocalDownloadTask appLocalDownloadTask) {
        if (appLocalDownloadTask == null) {
            return;
        }
        com.huawei.openalliance.ad.ppskit.download.local.a.b(this.f15478a, appLocalDownloadTask, new a(appLocalDownloadTask), String.class);
    }

    public void b(AppInfo appInfo, com.huawei.openalliance.ad.ppskit.download.local.base.e eVar) {
        if (c(appInfo)) {
            return;
        }
        this.f15503g.b(appInfo.getPackageName(), eVar);
    }

    public void c(AppLocalDownloadTask appLocalDownloadTask) {
        if (appLocalDownloadTask == null) {
            return;
        }
        com.huawei.openalliance.ad.ppskit.download.local.a.a(this.f15478a, appLocalDownloadTask, new a(appLocalDownloadTask), String.class);
    }

    public boolean d(AppLocalDownloadTask appLocalDownloadTask) {
        if (!e(appLocalDownloadTask)) {
            return false;
        }
        b((LocalDownloadTask) appLocalDownloadTask);
        a(appLocalDownloadTask);
        return true;
    }
}
