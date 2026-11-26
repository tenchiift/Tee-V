package com.huawei.openalliance.ad.download.app;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.hms.ads.ch;
import com.huawei.hms.ads.dq;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.download.DownloadTask;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.AppInfo;
import com.huawei.openalliance.ad.inter.listeners.AppDownloadListener;
import com.huawei.openalliance.ad.ipc.CallResult;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import com.huawei.openalliance.ad.utils.w;

/* JADX INFO: loaded from: classes3.dex */
public class g extends com.huawei.openalliance.ad.download.b<AppDownloadTask> {
    private static final byte[] B = new byte[0];
    private static g C = null;
    private static final String Z = "ApDnMgr";
    private e F;
    private Context S;

    public interface a {
        void Code(boolean z10);
    }

    private g(Context context) {
        super(context);
        super.Code();
        this.S = context.getApplicationContext();
        e eVar = new e(context);
        this.F = eVar;
        super.Code(eVar);
    }

    private boolean B(AppDownloadTask appDownloadTask) {
        if (appDownloadTask == null) {
            return false;
        }
        while (appDownloadTask.l()) {
            ex.V(Z, "switch next install way succ, curInstallWay:%s", appDownloadTask.j());
            if (!appDownloadTask.m() || w.S(this.Code)) {
                return true;
            }
        }
        ex.V(Z, "switch next install way fail, curInstallWay:%s", appDownloadTask.j());
        return false;
    }

    private boolean C(AppDownloadTask appDownloadTask) {
        AdContentData adContentDataF = appDownloadTask.f();
        if (adContentDataF != null) {
            return new com.huawei.openalliance.ad.uriaction.b(this.Code, adContentDataF).Code();
        }
        return false;
    }

    public static void Code(Context context) {
        synchronized (B) {
            try {
                if (C == null) {
                    C = new g(context);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public static g I() {
        g gVar;
        synchronized (B) {
            try {
                gVar = C;
                if (gVar == null) {
                    throw new dq("AppDownloadManager instance is not init!");
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return gVar;
    }

    private static boolean V(AppInfo appInfo) {
        return appInfo == null || TextUtils.isEmpty(appInfo.Code());
    }

    public AppDownloadTask Code(AppInfo appInfo) {
        RemoteAppDownloadTask remoteAppDownloadTask;
        if (V(appInfo)) {
            return null;
        }
        AppDownloadTask appDownloadTask = (AppDownloadTask) super.Code(appInfo.Code());
        if (appDownloadTask != null || (remoteAppDownloadTask = (RemoteAppDownloadTask) c.Code(this.S, appInfo, RemoteAppDownloadTask.class)) == null) {
            return appDownloadTask;
        }
        ex.Code(Z, " remote task is exist, create proxy task by appInfo");
        ex.V(Z, " remote task is exist, create proxy task");
        AppDownloadTask appDownloadTaskCode = remoteAppDownloadTask.Code(appInfo);
        super.Code((DownloadTask) appDownloadTaskCode);
        return appDownloadTaskCode;
    }

    @Override // com.huawei.openalliance.ad.download.b
    public void Code(final AppDownloadTask appDownloadTask) {
        if (!appDownloadTask.k()) {
            c.Code(this.S, appDownloadTask, new RemoteCallResultCallback<String>() { // from class: com.huawei.openalliance.ad.download.app.g.1
                @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
                public void onRemoteCallResult(String str, CallResult<String> callResult) {
                    if (callResult.getCode() != -1) {
                        g.super.Code((DownloadTask) appDownloadTask);
                    }
                }
            }, String.class);
            return;
        }
        AppInfo appInfoL = appDownloadTask.L();
        if (appInfoL == null || TextUtils.isEmpty(appInfoL.j()) || !C(appDownloadTask)) {
            ex.V(Z, "can not open Ag detail");
            Z(appDownloadTask);
        }
    }

    public void Code(AppInfo appInfo, final a aVar) {
        if (V(appInfo)) {
            return;
        }
        final AppDownloadTask appDownloadTaskCode = Code(appInfo);
        if (appDownloadTaskCode != null) {
            c.I(this.S, appDownloadTaskCode, new RemoteCallResultCallback<String>() { // from class: com.huawei.openalliance.ad.download.app.g.4
                @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
                public void onRemoteCallResult(String str, CallResult<String> callResult) {
                    if (callResult.getCode() == 200 && String.valueOf(Boolean.TRUE).equals(callResult.getData())) {
                        g.super.I((DownloadTask) appDownloadTaskCode);
                        a aVar2 = aVar;
                        if (aVar2 != null) {
                            aVar2.Code(true);
                        }
                        ex.V(g.Z, " removeTask task is success:" + appDownloadTaskCode.F());
                    }
                }
            }, String.class);
            return;
        }
        ex.V(Z, " removeTask failed:" + appInfo.Code());
    }

    public void Code(AppInfo appInfo, com.huawei.openalliance.ad.download.g gVar) {
        if (!V(appInfo)) {
            this.F.Code(appInfo.Code(), gVar);
        }
        if (ch.Code(appInfo)) {
            b.Code(this.Code).Code(appInfo.O(), gVar);
        }
    }

    public void Code(AppDownloadListener appDownloadListener) {
        this.F.Code(appDownloadListener);
    }

    public void I(final AppDownloadTask appDownloadTask) {
        if (appDownloadTask == null) {
            return;
        }
        c.Code(this.S, appDownloadTask, new RemoteCallResultCallback<String>() { // from class: com.huawei.openalliance.ad.download.app.g.3
            @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
            public void onRemoteCallResult(String str, CallResult<String> callResult) {
                if (callResult.getCode() != -1) {
                    ex.V(g.Z, " resume task is success:" + appDownloadTask.F());
                }
            }
        }, String.class);
    }

    @Override // com.huawei.openalliance.ad.download.b
    /* JADX INFO: renamed from: V, reason: merged with bridge method [inline-methods] */
    public AppDownloadTask Code(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        AppDownloadTask appDownloadTask = (AppDownloadTask) super.Code(str);
        if (appDownloadTask == null) {
            AppInfo appInfo = new AppInfo();
            appInfo.L(str);
            appInfo.I("5");
            RemoteAppDownloadTask remoteAppDownloadTask = (RemoteAppDownloadTask) c.Code(this.S, appInfo, RemoteAppDownloadTask.class);
            if (remoteAppDownloadTask != null) {
                ex.V(Z, " remote task is exist, create proxy task");
                AppDownloadTask appDownloadTaskCode = remoteAppDownloadTask.Code(appInfo);
                super.Code((DownloadTask) appDownloadTaskCode);
                return appDownloadTaskCode;
            }
        }
        return appDownloadTask;
    }

    public void V(final AppDownloadTask appDownloadTask) {
        if (appDownloadTask == null) {
            return;
        }
        c.V(this.S, appDownloadTask, new RemoteCallResultCallback<String>() { // from class: com.huawei.openalliance.ad.download.app.g.2
            @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
            public void onRemoteCallResult(String str, CallResult<String> callResult) {
                if (callResult.getCode() != -1) {
                    ex.V(g.Z, " pause task is success:" + appDownloadTask.F());
                }
            }
        }, String.class);
    }

    public void V(AppInfo appInfo, com.huawei.openalliance.ad.download.g gVar) {
        if (!V(appInfo)) {
            this.F.V(appInfo.Code(), gVar);
        }
        if (ch.Code(appInfo)) {
            b.Code(this.Code).V(appInfo.O(), gVar);
        }
    }

    public boolean Z(AppDownloadTask appDownloadTask) {
        if (!B(appDownloadTask)) {
            return false;
        }
        V((DownloadTask) appDownloadTask);
        Code(appDownloadTask);
        return true;
    }
}
