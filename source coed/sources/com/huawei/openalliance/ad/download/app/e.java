package com.huawei.openalliance.ad.download.app;

import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.text.TextUtils;
import androidx.appcompat.widget.x;
import com.huawei.hms.ads.annotation.AllApi;
import com.huawei.hms.ads.cz;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.gc;
import com.huawei.hms.ads.gj;
import com.huawei.hms.framework.common.hianalytics.WiseOpenHianalyticsData;
import com.huawei.openalliance.ad.activity.AgProtocolActivity;
import com.huawei.openalliance.ad.download.DownloadListener;
import com.huawei.openalliance.ad.download.DownloadTask;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.AppInfo;
import com.huawei.openalliance.ad.inter.listeners.AppDownloadListener;
import com.huawei.openalliance.ad.msgnotify.NotifyCallback;
import com.huawei.openalliance.ad.utils.SafeIntent;
import com.huawei.openalliance.ad.utils.aa;
import com.huawei.openalliance.ad.utils.bd;
import com.huawei.openalliance.ad.utils.bf;
import com.huawei.openalliance.ad.utils.w;
import j$.util.concurrent.ConcurrentHashMap;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class e implements DownloadListener, com.huawei.openalliance.ad.download.e, NotifyCallback {
    private static Map<String, Method> B = new HashMap();
    private static final String Code = "ApDnDe";
    private Context V;
    private AppDownloadListener Z;
    private Map<String, Set<com.huawei.openalliance.ad.download.g>> I = new ConcurrentHashMap();
    private BroadcastReceiver C = new BroadcastReceiver() { // from class: com.huawei.openalliance.ad.download.app.e.1
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, final Intent intent) {
            if (intent == null) {
                return;
            }
            com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.openalliance.ad.download.app.e.1.1
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        String action = intent.getAction();
                        ex.Code(e.Code, "appRe action: %s", action);
                        e.this.Code(intent, action);
                    } catch (IllegalStateException | Exception e10) {
                        ex.I(e.Code, "appRe ".concat(e10.getClass().getSimpleName()));
                    }
                }
            });
        }
    };
    private BroadcastReceiver S = new BroadcastReceiver() { // from class: com.huawei.openalliance.ad.download.app.e.2
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            Runnable runnable;
            String str;
            if (intent == null) {
                return;
            }
            try {
                String action = intent.getAction();
                ex.V(e.Code, "itRe action: %s", action);
                String dataString = intent.getDataString();
                if (TextUtils.isEmpty(dataString)) {
                    ex.I(e.Code, "itRe dataString is empty, " + action);
                    return;
                }
                final String strSubstring = dataString.substring(8);
                e.this.Code(action, strSubstring);
                if ("android.intent.action.PACKAGE_ADDED".equals(action)) {
                    com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.openalliance.ad.download.app.e.2.1
                        @Override // java.lang.Runnable
                        public void run() {
                            e.this.onAppInstalled(g.I().Code(strSubstring));
                        }
                    });
                    return;
                }
                if ("android.intent.action.PACKAGE_REMOVED".equals(action)) {
                    e.this.Code(strSubstring);
                    if (TextUtils.isEmpty(strSubstring)) {
                        str = "a bad removed intent";
                        ex.V(e.Code, str);
                    } else {
                        if (strSubstring.equals(com.huawei.openalliance.ad.utils.f.I(context))) {
                            runnable = new Runnable() { // from class: com.huawei.openalliance.ad.download.app.e.2.2
                                @Override // java.lang.Runnable
                                public void run() {
                                    g.I().V();
                                }
                            };
                            bd.Code(runnable);
                        }
                        return;
                    }
                }
                if ("android.intent.action.PACKAGE_DATA_CLEARED".equals(action)) {
                    String schemeSpecificPart = intent.getData().getSchemeSpecificPart();
                    if (TextUtils.isEmpty(schemeSpecificPart)) {
                        str = "a bad intent";
                        ex.V(e.Code, str);
                    } else if (schemeSpecificPart.equals(com.huawei.openalliance.ad.utils.f.I(context))) {
                        runnable = new Runnable() { // from class: com.huawei.openalliance.ad.download.app.e.2.3
                            @Override // java.lang.Runnable
                            public void run() {
                                g.I().V();
                            }
                        };
                        bd.Code(runnable);
                    }
                }
            } catch (IllegalStateException e10) {
                e = e10;
                ex.I(e.Code, "itRe:".concat(e.getClass().getSimpleName()));
            } catch (Exception e11) {
                e = e11;
                ex.I(e.Code, "itRe:".concat(e.getClass().getSimpleName()));
            }
        }
    };

    public e(Context context) {
        this.V = context.getApplicationContext();
        try {
            IntentFilter intentFilter = new IntentFilter();
            intentFilter.addAction(com.huawei.openalliance.ad.ppskit.download.app.d.f15296c);
            intentFilter.addAction(com.huawei.openalliance.ad.ppskit.download.app.d.f15298e);
            intentFilter.addAction("com.huawei.hms.pps.action.PPS_APP_OPEN");
            intentFilter.addAction("huawei.intent.action.PENDINGINTENT");
            intentFilter.addAction("huawei.intent.action.NOTIFICATON");
            intentFilter.addAction(com.huawei.openalliance.ad.ppskit.download.app.d.f15300g);
            this.V.registerReceiver(this.C, intentFilter, "com.huawei.permission.app.DOWNLOAD", null);
            if (w.B(this.V)) {
                com.huawei.openalliance.ad.msgnotify.b.Code(context, "appInnerNotification", this);
            } else {
                com.huawei.openalliance.ad.msgnotify.b.V(context, "appInnerNotification", this);
            }
            IntentFilter intentFilter2 = new IntentFilter("android.intent.action.PACKAGE_ADDED");
            intentFilter2.addAction("android.intent.action.PACKAGE_REMOVED");
            intentFilter2.addAction("android.intent.action.PACKAGE_REPLACED");
            intentFilter2.addAction("android.intent.action.PACKAGE_DATA_CLEARED");
            intentFilter2.addDataScheme(WiseOpenHianalyticsData.UNION_PACKAGE);
            this.V.registerReceiver(this.S, intentFilter2);
            gj.Code(context).Code();
            Code();
        } catch (Throwable th2) {
            x.g("registerReceiver ", Code, th2);
        }
    }

    private void B(Intent intent) {
        if (intent == null) {
            ex.V(Code, "msgData is empty!");
            return;
        }
        SafeIntent safeIntent = new SafeIntent(intent);
        String stringExtra = safeIntent.getStringExtra("source_package_name");
        if (stringExtra != null && !stringExtra.equals(this.V.getPackageName())) {
            ex.V(Code, "sourcePackageName not equals packageName.");
            return;
        }
        String stringExtra2 = safeIntent.getStringExtra("contentRecord");
        if (ex.Code()) {
            ex.Code(Code, "sendNotify content: %s", bf.Code(stringExtra2));
        }
        AdContentData adContentData = (AdContentData) aa.V(stringExtra2, AdContentData.class, new Class[0]);
        if (adContentData == null) {
            ex.V(Code, " contentData is empty.");
            return;
        }
        String stringExtra3 = safeIntent.getStringExtra("unique_id");
        AppInfo appInfoX = adContentData.x();
        if (appInfoX == null || appInfoX.n() != 1 || TextUtils.isEmpty(appInfoX.o())) {
            return;
        }
        int intExtra = safeIntent.getIntExtra("download_source", 1);
        gc gcVar = new gc(this.V, adContentData, stringExtra3);
        gcVar.Code(intExtra);
        gcVar.I();
    }

    private synchronized Set<com.huawei.openalliance.ad.download.g> Code(AppInfo appInfo) {
        if (appInfo != null) {
            if (!TextUtils.isEmpty(appInfo.Code())) {
                return V(appInfo.Code());
            }
        }
        return null;
    }

    private static void Code() {
        try {
            for (Method method : e.class.getDeclaredMethods()) {
                Class<?>[] parameterTypes = method.getParameterTypes();
                if (parameterTypes.length == 1 && parameterTypes[0].isAssignableFrom(AppDownloadTask.class)) {
                    B.put(method.getName(), method);
                }
            }
        } catch (Throwable th2) {
            ex.Code(Code, "transport=%s", th2.getMessage());
            ex.Z(Code, "transport=".concat(th2.getClass().getSimpleName()));
        }
    }

    private void Code(Intent intent) {
        com.huawei.openalliance.ad.download.a aVarCode;
        try {
            AppInfo appInfoV = V(intent);
            if (appInfoV == null || (aVarCode = com.huawei.openalliance.ad.download.a.Code()) == null) {
                return;
            }
            aVarCode.V(appInfoV);
        } catch (Throwable th2) {
            ex.I(Code, "onUserCancel ex: %s", th2.getClass().getSimpleName());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(Intent intent, String str) {
        SafeIntent safeIntent = new SafeIntent(intent);
        if (!com.huawei.openalliance.ad.ppskit.download.app.d.f15296c.equals(str)) {
            if (com.huawei.openalliance.ad.ppskit.download.app.d.f15298e.equals(str)) {
                String stringExtra = safeIntent.getStringExtra(com.huawei.openalliance.ad.ppskit.download.app.d.f15304l);
                AppDownloadListener appDownloadListener = this.Z;
                if (appDownloadListener != null) {
                    appDownloadListener.Code(stringExtra);
                    return;
                }
                return;
            }
            if ("com.huawei.hms.pps.action.PPS_APP_OPEN".equals(str)) {
                I(safeIntent);
                return;
            }
            if ("huawei.intent.action.PENDINGINTENT".equals(str)) {
                ex.V(Code, "request intent");
                Z(safeIntent);
                return;
            } else if ("huawei.intent.action.NOTIFICATON".equals(str)) {
                B(safeIntent);
                return;
            } else {
                if (com.huawei.openalliance.ad.ppskit.download.app.d.f15300g.equals(str)) {
                    Code(safeIntent);
                    return;
                }
                return;
            }
        }
        String stringExtra2 = safeIntent.getStringExtra(com.huawei.openalliance.ad.ppskit.download.app.d.f15304l);
        AppDownloadTask appDownloadTaskCode = g.I().Code(stringExtra2);
        if (appDownloadTaskCode == null) {
            ex.V(Code, " task is null, pkg=" + stringExtra2);
            I(stringExtra2);
            return;
        }
        String stringExtra3 = safeIntent.getStringExtra("appInfo");
        if (!TextUtils.isEmpty(stringExtra3)) {
            AppInfo appInfo = (AppInfo) aa.V(stringExtra3, AppInfo.class, new Class[0]);
            AppInfo appInfoL = appDownloadTaskCode.L();
            if (appInfo != null) {
                ex.V(Code, "update appInfo from remote task.");
                appInfoL.V(appInfo.e());
            }
        }
        Code(appDownloadTaskCode, safeIntent);
        String stringExtra4 = safeIntent.getStringExtra(com.huawei.openalliance.ad.ppskit.download.app.d.f15305m);
        if (TextUtils.isEmpty(stringExtra4)) {
            return;
        }
        if (stringExtra4.equals(com.huawei.openalliance.ad.ppskit.download.app.d.f15317z)) {
            g.I().I((DownloadTask) appDownloadTaskCode);
            return;
        }
        Method method = B.get(stringExtra4);
        if (method != null) {
            try {
                ex.Code(Code, "methodName:%s", stringExtra4);
                method.invoke(this, appDownloadTaskCode);
            } catch (IllegalAccessException unused) {
                ex.Code(Code, "ilex=%s", stringExtra4);
            } catch (InvocationTargetException unused2) {
                ex.Code(Code, "itex=%s", stringExtra4);
            }
        }
    }

    private void Code(AppDownloadTask appDownloadTask, int i10) {
        appDownloadTask.V((appDownloadTask.I() * ((long) i10)) / 100);
    }

    private void Code(AppDownloadTask appDownloadTask, Intent intent) {
        SafeIntent safeIntent = new SafeIntent(intent);
        appDownloadTask.Code(safeIntent.getIntExtra(com.huawei.openalliance.ad.ppskit.download.app.d.j, 0));
        appDownloadTask.I(safeIntent.getIntExtra(com.huawei.openalliance.ad.ppskit.download.app.d.f15303k, 0));
        appDownloadTask.Z(safeIntent.getIntExtra(com.huawei.openalliance.ad.ppskit.download.app.d.f15306n, 0));
        appDownloadTask.B(safeIntent.getIntExtra("install_result", 0));
        Code(appDownloadTask, appDownloadTask.S());
    }

    private void Code(k kVar, AppDownloadTask appDownloadTask) {
        AppDownloadListener appDownloadListener = this.Z;
        if (appDownloadListener != null) {
            appDownloadListener.Code(kVar, appDownloadTask.L());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(String str, String str2) {
        Set<com.huawei.openalliance.ad.download.g> setV = V(str2);
        if (setV != null && setV.size() > 0) {
            if ("android.intent.action.PACKAGE_ADDED".equals(str)) {
                for (com.huawei.openalliance.ad.download.g gVar : setV) {
                    if (gVar != null) {
                        gVar.V(str2);
                    }
                }
            } else if ("android.intent.action.PACKAGE_REMOVED".equals(str)) {
                for (com.huawei.openalliance.ad.download.g gVar2 : setV) {
                    if (gVar2 != null) {
                        gVar2.I(str2);
                    }
                }
            }
        }
        if (!"android.intent.action.PACKAGE_REMOVED".equals(str) || this.Z == null) {
            return;
        }
        AppInfo appInfo = new AppInfo();
        appInfo.L(str2);
        this.Z.Code(k.DOWNLOAD, appInfo);
    }

    private void I(Intent intent) {
        try {
            if ("com.huawei.hms.pps.action.PPS_APP_OPEN".equals(intent.getAction())) {
                AppInfo appInfoV = V(intent);
                if (appInfoV == null) {
                    ex.V(Code, "appInfo is null");
                    return;
                }
                com.huawei.openalliance.ad.download.a aVarCode = com.huawei.openalliance.ad.download.a.Code();
                if (aVarCode != null) {
                    aVarCode.Code(appInfoV);
                }
            }
        } catch (Throwable th2) {
            ex.I(Code, "exception: %s", th2.getClass().getSimpleName());
        }
    }

    private void I(AppDownloadTask appDownloadTask) {
        Set<com.huawei.openalliance.ad.download.g> setCode = Code(appDownloadTask.L());
        if (setCode == null || setCode.size() <= 0) {
            return;
        }
        Iterator<com.huawei.openalliance.ad.download.g> it = setCode.iterator();
        while (it.hasNext()) {
            it.next().V(appDownloadTask);
        }
    }

    private void I(String str) {
        if (TextUtils.isEmpty(str)) {
            ex.V(Code, " packageName is empty.");
            return;
        }
        Set<com.huawei.openalliance.ad.download.g> setV = V(str);
        ex.Code(Code, " findAndRefreshTask list:%s", setV);
        if (setV == null || setV.size() <= 0) {
            return;
        }
        Iterator<com.huawei.openalliance.ad.download.g> it = setV.iterator();
        while (it.hasNext()) {
            it.next().Code(str);
        }
    }

    private static AppInfo V(Intent intent) {
        return (AppInfo) aa.V(intent.getStringExtra("appInfo"), AppInfo.class, new Class[0]);
    }

    private synchronized Set<com.huawei.openalliance.ad.download.g> V(String str) {
        return this.I.get(str);
    }

    private void V(AppDownloadTask appDownloadTask) {
        Set<com.huawei.openalliance.ad.download.g> setCode = Code(appDownloadTask.L());
        if (setCode == null || setCode.size() <= 0) {
            return;
        }
        Iterator<com.huawei.openalliance.ad.download.g> it = setCode.iterator();
        while (it.hasNext()) {
            it.next().Code(appDownloadTask);
        }
    }

    private void Z(Intent intent) {
        String stringExtra;
        int intExtra;
        String stringExtra2;
        try {
            PendingIntent pendingIntent = (PendingIntent) intent.getParcelableExtra("pendingIntent");
            if (pendingIntent != null) {
                Intent intent2 = new Intent();
                intent2.setClass(this.V, AgProtocolActivity.class);
                intent2.putExtra("pendingIntent", pendingIntent);
                intExtra = intent.getIntExtra("pendingIntent.type", 6);
                intent2.putExtra("pendingIntent.type", intExtra);
                stringExtra = intent.getStringExtra("task.pkg");
                intent2.putExtra("task.pkg", stringExtra);
                stringExtra2 = intent.getStringExtra("ag_action_name");
                intent2.putExtra("ag_action_name", stringExtra2);
                intent2.addFlags(268959744);
                intent2.setClipData(com.huawei.openalliance.ad.constant.w.cH);
                this.V.startActivity(intent2);
            } else {
                stringExtra = null;
                intExtra = -1;
                stringExtra2 = null;
            }
            cz.Code(this.V, intExtra, stringExtra, stringExtra2, "reqAgPendingIntent");
        } catch (Throwable unused) {
            ex.V(Code, " requestAgProtocol error");
        }
    }

    public void Code(AppDownloadListener appDownloadListener) {
        this.Z = appDownloadListener;
    }

    public void Code(String str) {
        NotificationManager notificationManager;
        if (TextUtils.isEmpty(str) || (notificationManager = (NotificationManager) this.V.getSystemService("notification")) == null) {
            return;
        }
        notificationManager.cancel(str.hashCode());
    }

    public synchronized void Code(String str, com.huawei.openalliance.ad.download.g gVar) {
        try {
            Set<com.huawei.openalliance.ad.download.g> hashSet = this.I.get(str);
            if (hashSet == null) {
                hashSet = new HashSet<>();
                this.I.put(str, hashSet);
            }
            hashSet.add(gVar);
        } catch (Throwable th2) {
            throw th2;
        }
    }

    @Override // com.huawei.openalliance.ad.download.e
    public boolean Code(AppDownloadTask appDownloadTask) {
        return g.I().Z(appDownloadTask);
    }

    public synchronized void V(String str, com.huawei.openalliance.ad.download.g gVar) {
        Set<com.huawei.openalliance.ad.download.g> set = this.I.get(str);
        if (set != null && set.size() > 0) {
            set.remove(gVar);
            if (set.size() <= 0) {
                this.I.remove(str);
            }
        }
    }

    @Override // com.huawei.openalliance.ad.download.DownloadListener
    @AllApi
    public void onAppInstalled(AppDownloadTask appDownloadTask) {
        if (appDownloadTask != null) {
            appDownloadTask.Code(6);
            Code(k.INSTALLED, appDownloadTask);
            I(appDownloadTask);
            new n(appDownloadTask).Code();
        }
    }

    @Override // com.huawei.openalliance.ad.download.DownloadListener
    @AllApi
    public void onAppUnInstalled(AppDownloadTask appDownloadTask) {
        if (appDownloadTask != null) {
            String strCode = appDownloadTask.L().Code();
            Set<com.huawei.openalliance.ad.download.g> setV = V(strCode);
            if (setV != null && setV.size() > 0) {
                Iterator<com.huawei.openalliance.ad.download.g> it = setV.iterator();
                while (it.hasNext()) {
                    it.next().I(strCode);
                }
            }
            Code(k.DOWNLOAD, appDownloadTask);
        }
    }

    @Override // com.huawei.openalliance.ad.download.DownloadListener
    @AllApi
    public void onDownloadDeleted(AppDownloadTask appDownloadTask) {
        appDownloadTask.I(0);
        appDownloadTask.V(0L);
        appDownloadTask.Code(4);
        I(appDownloadTask);
        Code(k.DOWNLOADFAILED, appDownloadTask);
    }

    @Override // com.huawei.openalliance.ad.download.DownloadListener
    @AllApi
    public void onDownloadFail(AppDownloadTask appDownloadTask) {
        if (Code(appDownloadTask)) {
            return;
        }
        I(appDownloadTask);
        Code(k.DOWNLOADFAILED, appDownloadTask);
    }

    @Override // com.huawei.openalliance.ad.download.DownloadListener
    @AllApi
    public void onDownloadPaused(AppDownloadTask appDownloadTask) {
        I(appDownloadTask);
        Code(k.PAUSE, appDownloadTask);
    }

    @Override // com.huawei.openalliance.ad.download.DownloadListener
    @AllApi
    public void onDownloadProgress(AppDownloadTask appDownloadTask) {
        ex.Code(Code, "onDownloadProgress: %s", Boolean.valueOf(this.Z == null));
        V(appDownloadTask);
        AppDownloadListener appDownloadListener = this.Z;
        if (appDownloadListener != null) {
            appDownloadListener.Code(appDownloadTask.L(), appDownloadTask.S());
        }
    }

    @Override // com.huawei.openalliance.ad.download.DownloadListener
    @AllApi
    public void onDownloadResumed(AppDownloadTask appDownloadTask) {
        I(appDownloadTask);
        Code(k.RESUME, appDownloadTask);
    }

    @Override // com.huawei.openalliance.ad.download.DownloadListener
    @AllApi
    public void onDownloadStart(AppDownloadTask appDownloadTask) {
        I(appDownloadTask);
        Code(k.DOWNLOADING, appDownloadTask);
    }

    @Override // com.huawei.openalliance.ad.download.DownloadListener
    @AllApi
    public void onDownloadSuccess(AppDownloadTask appDownloadTask) {
        Code(k.DOWNLOADED, appDownloadTask);
    }

    @Override // com.huawei.openalliance.ad.download.DownloadListener
    @AllApi
    public void onDownloadWaiting(AppDownloadTask appDownloadTask) {
        I(appDownloadTask);
        Code(k.WAITING, appDownloadTask);
    }

    @Override // com.huawei.openalliance.ad.msgnotify.NotifyCallback
    public void onMessageNotify(String str, Intent intent) {
        if (TextUtils.isEmpty(str) || intent == null) {
            ex.V(Code, "msgName or msgData is empty!");
        } else {
            ex.Code(Code, "onMessageNotify msgName:%s", str);
            this.C.onReceive(this.V, intent);
        }
    }

    @Override // com.huawei.openalliance.ad.download.DownloadListener
    @AllApi
    public void onSilentInstallFailed(AppDownloadTask appDownloadTask) {
        ex.I(Code, "install apk failed, reason: %s", Integer.valueOf(appDownloadTask.n()));
        if (appDownloadTask.n() != 1 && Code(appDownloadTask)) {
            return;
        }
        I(appDownloadTask);
        Code(appDownloadTask.B() == 4 ? k.DOWNLOAD : k.INSTALL, appDownloadTask);
    }

    @Override // com.huawei.openalliance.ad.download.DownloadListener
    @AllApi
    public void onSilentInstallStart(AppDownloadTask appDownloadTask) {
        I(appDownloadTask);
        Code(k.INSTALLING, appDownloadTask);
    }

    @Override // com.huawei.openalliance.ad.download.DownloadListener
    @AllApi
    public void onSilentInstallSuccess(AppDownloadTask appDownloadTask) {
        I(appDownloadTask);
        Code(k.INSTALLED, appDownloadTask);
    }

    @Override // com.huawei.openalliance.ad.download.DownloadListener
    @AllApi
    public void onSystemInstallStart(AppDownloadTask appDownloadTask) {
        I(appDownloadTask);
        Code(k.INSTALL, appDownloadTask);
    }
}
