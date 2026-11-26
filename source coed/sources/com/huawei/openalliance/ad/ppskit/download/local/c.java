package com.huawei.openalliance.ad.ppskit.download.local;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.text.TextUtils;
import androidx.appcompat.widget.q;
import com.huawei.hms.framework.common.hianalytics.WiseOpenHianalyticsData;
import com.huawei.openalliance.ad.ppskit.activity.SafeIntent;
import com.huawei.openalliance.ad.ppskit.annotations.OuterVisible;
import com.huawei.openalliance.ad.ppskit.download.local.base.LocalDownloadTask;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.msgnotify.PersistentMessageCenter;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.openalliance.ad.ppskit.utils.r;
import j$.util.concurrent.ConcurrentHashMap;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class c implements com.huawei.openalliance.ad.ppskit.download.local.base.a, e, com.huawei.openalliance.ad.ppskit.msgnotify.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f15490a = "AppLocalDownloadDelegate";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static Map<String, Method> f15491d = new HashMap();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Context f15492b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Map<String, Set<com.huawei.openalliance.ad.ppskit.download.local.base.e>> f15493c = new ConcurrentHashMap();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private BroadcastReceiver f15494e = new BroadcastReceiver() { // from class: com.huawei.openalliance.ad.ppskit.download.local.c.1
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (intent == null) {
                return;
            }
            try {
                String action = intent.getAction();
                lw.a(c.f15490a, "appRe action: %s", action);
                c.this.a(intent, action);
            } catch (Throwable th2) {
                q.e("appRe ", c.f15490a, th2);
            }
        }
    };

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private BroadcastReceiver f15495f = new BroadcastReceiver() { // from class: com.huawei.openalliance.ad.ppskit.download.local.c.2
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (intent == null) {
                return;
            }
            try {
                String action = intent.getAction();
                if (ah.z(context)) {
                    lw.a(c.f15490a, "itRe action: %s", action);
                } else {
                    lw.b(c.f15490a, "itRe action: %s", action);
                }
                String dataString = intent.getDataString();
                if (TextUtils.isEmpty(dataString)) {
                    lw.c(c.f15490a, "itRe dataString is empty, " + action);
                } else {
                    final String strSubstring = dataString.substring(8);
                    c.this.a(action, strSubstring);
                    if ("android.intent.action.PACKAGE_ADDED".equals(action)) {
                        r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.download.local.c.2.1
                            @Override // java.lang.Runnable
                            public void run() {
                                c.this.onAppInstalled(d.a().b(strSubstring));
                            }
                        });
                    }
                }
            } catch (Throwable th2) {
                q.e("itRe:", c.f15490a, th2);
            }
        }
    };

    public c(Context context) {
        this.f15492b = context.getApplicationContext();
        try {
            IntentFilter intentFilter = new IntentFilter();
            intentFilter.addAction(com.huawei.openalliance.ad.ppskit.download.app.d.f15296c);
            this.f15492b.registerReceiver(this.f15494e, intentFilter, "com.huawei.permission.app.DOWNLOAD", null);
            PersistentMessageCenter.getInstance().a(context.getPackageName(), "appInnerNotification", this);
            IntentFilter intentFilter2 = new IntentFilter("android.intent.action.PACKAGE_ADDED");
            intentFilter2.addAction("android.intent.action.PACKAGE_REMOVED");
            intentFilter2.addAction("android.intent.action.PACKAGE_REPLACED");
            intentFilter2.addDataScheme(WiseOpenHianalyticsData.UNION_PACKAGE);
            this.f15492b.registerReceiver(this.f15495f, intentFilter2);
            a();
        } catch (Throwable unused) {
            lw.c(f15490a, "registerReceiver Exception");
        }
    }

    private synchronized Set<com.huawei.openalliance.ad.ppskit.download.local.base.e> a(AppInfo appInfo) {
        if (appInfo != null) {
            if (!TextUtils.isEmpty(appInfo.getPackageName())) {
                return a(appInfo.getPackageName());
            }
        }
        return null;
    }

    private synchronized Set<com.huawei.openalliance.ad.ppskit.download.local.base.e> a(String str) {
        return this.f15493c.get(str);
    }

    private static void a() {
        try {
            for (Method method : c.class.getDeclaredMethods()) {
                Class<?>[] parameterTypes = method.getParameterTypes();
                if (parameterTypes.length == 1 && parameterTypes[0].isAssignableFrom(AppLocalDownloadTask.class)) {
                    f15491d.put(method.getName(), method);
                }
            }
        } catch (Throwable th2) {
            lw.a(f15490a, "transport=%s", th2.getClass().getSimpleName());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(Intent intent, String str) {
        String stringExtra;
        String stringExtra2 = "";
        if (com.huawei.openalliance.ad.ppskit.download.app.d.f15296c.equals(str)) {
            try {
                stringExtra = intent.getStringExtra(com.huawei.openalliance.ad.ppskit.download.app.d.f15304l);
            } catch (Throwable unused) {
                lw.c(f15490a, " get packageName occur errors.");
                stringExtra = "";
            }
            AppLocalDownloadTask appLocalDownloadTaskB = d.a().b(stringExtra);
            if (appLocalDownloadTaskB == null) {
                lw.b(f15490a, " task is null, pkg=" + stringExtra);
                b(stringExtra);
                return;
            }
            a(appLocalDownloadTaskB, intent);
            try {
                stringExtra2 = intent.getStringExtra(com.huawei.openalliance.ad.ppskit.download.app.d.f15305m);
            } catch (Throwable unused2) {
                lw.c(f15490a, " get methodName occur errors.");
            }
            if (TextUtils.isEmpty(stringExtra2)) {
                return;
            }
            if (stringExtra2.equals(com.huawei.openalliance.ad.ppskit.download.app.d.f15317z)) {
                d.a().c((LocalDownloadTask) appLocalDownloadTaskB);
                return;
            }
            Method method = f15491d.get(stringExtra2);
            if (method == null) {
                lw.b(f15490a, "method is not find".concat(stringExtra2));
                return;
            }
            try {
                lw.a(f15490a, "methodName:%s", stringExtra2);
                method.invoke(this, appLocalDownloadTaskB);
            } catch (Throwable unused3) {
                lw.a(f15490a, "itex=%s", stringExtra2);
            }
        }
    }

    private void a(AppLocalDownloadTask appLocalDownloadTask, int i10) {
        appLocalDownloadTask.b((appLocalDownloadTask.u() * ((long) i10)) / 100);
    }

    private void a(AppLocalDownloadTask appLocalDownloadTask, Intent intent) {
        SafeIntent safeIntent = new SafeIntent(intent);
        appLocalDownloadTask.c(safeIntent.getIntExtra(com.huawei.openalliance.ad.ppskit.download.app.d.j, 0));
        appLocalDownloadTask.e(safeIntent.getIntExtra(com.huawei.openalliance.ad.ppskit.download.app.d.f15303k, 0));
        appLocalDownloadTask.f(safeIntent.getIntExtra(com.huawei.openalliance.ad.ppskit.download.app.d.f15306n, 0));
        appLocalDownloadTask.a(safeIntent.getIntExtra("install_result", 0));
        a(appLocalDownloadTask, appLocalDownloadTask.getProgress());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(String str, String str2) {
        Set<com.huawei.openalliance.ad.ppskit.download.local.base.e> setA = a(str2);
        if (setA == null || setA.size() <= 0) {
            return;
        }
        if ("android.intent.action.PACKAGE_ADDED".equals(str)) {
            for (com.huawei.openalliance.ad.ppskit.download.local.base.e eVar : setA) {
                if (eVar != null) {
                    eVar.b(str2);
                }
            }
            return;
        }
        if ("android.intent.action.PACKAGE_REMOVED".equals(str)) {
            for (com.huawei.openalliance.ad.ppskit.download.local.base.e eVar2 : setA) {
                if (eVar2 != null) {
                    eVar2.c(str2);
                }
            }
        }
    }

    private void b(AppLocalDownloadTask appLocalDownloadTask) {
        Set<com.huawei.openalliance.ad.ppskit.download.local.base.e> setA = a(appLocalDownloadTask.a());
        if (setA == null || setA.size() <= 0) {
            return;
        }
        Iterator<com.huawei.openalliance.ad.ppskit.download.local.base.e> it = setA.iterator();
        while (it.hasNext()) {
            it.next().a(appLocalDownloadTask);
        }
    }

    private void b(String str) {
        if (TextUtils.isEmpty(str)) {
            lw.b(f15490a, " packageName is empty.");
            return;
        }
        Set<com.huawei.openalliance.ad.ppskit.download.local.base.e> setA = a(str);
        lw.a(f15490a, " findAndRefreshTask list:%s", setA);
        if (setA == null || setA.size() <= 0) {
            return;
        }
        Iterator<com.huawei.openalliance.ad.ppskit.download.local.base.e> it = setA.iterator();
        while (it.hasNext()) {
            it.next().a(str);
        }
    }

    private void c(AppLocalDownloadTask appLocalDownloadTask) {
        Set<com.huawei.openalliance.ad.ppskit.download.local.base.e> setA = a(appLocalDownloadTask.a());
        lw.b(f15490a, " list:" + setA);
        if (setA == null || setA.size() <= 0) {
            return;
        }
        Iterator<com.huawei.openalliance.ad.ppskit.download.local.base.e> it = setA.iterator();
        while (it.hasNext()) {
            it.next().b(appLocalDownloadTask);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.msgnotify.b
    public void a(String str, Intent intent) {
        if (TextUtils.isEmpty(str) || intent == null) {
            lw.b(f15490a, "msgName or msgData is empty!");
        } else {
            lw.a(f15490a, "onMessageNotify msgName:%s", str);
            this.f15494e.onReceive(this.f15492b, intent);
        }
    }

    public synchronized void a(String str, com.huawei.openalliance.ad.ppskit.download.local.base.e eVar) {
        try {
            Set<com.huawei.openalliance.ad.ppskit.download.local.base.e> hashSet = this.f15493c.get(str);
            if (hashSet == null) {
                hashSet = new HashSet<>();
                this.f15493c.put(str, hashSet);
            }
            hashSet.add(eVar);
        } catch (Throwable th2) {
            throw th2;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.e
    public boolean a(AppLocalDownloadTask appLocalDownloadTask) {
        return d.a().d(appLocalDownloadTask);
    }

    public synchronized void b(String str, com.huawei.openalliance.ad.ppskit.download.local.base.e eVar) {
        Set<com.huawei.openalliance.ad.ppskit.download.local.base.e> set = this.f15493c.get(str);
        if (set != null && set.size() > 0) {
            set.remove(eVar);
            if (set.size() <= 0) {
                this.f15493c.remove(str);
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.base.a
    @OuterVisible
    public void onAppInstalled(AppLocalDownloadTask appLocalDownloadTask) {
        if (appLocalDownloadTask != null) {
            appLocalDownloadTask.c(6);
            c(appLocalDownloadTask);
            d.a().b((LocalDownloadTask) appLocalDownloadTask);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.base.a
    @OuterVisible
    public void onAppUnInstalled(AppLocalDownloadTask appLocalDownloadTask) {
        String packageName;
        Set<com.huawei.openalliance.ad.ppskit.download.local.base.e> setA;
        if (appLocalDownloadTask == null || (setA = a((packageName = appLocalDownloadTask.a().getPackageName()))) == null || setA.size() <= 0) {
            return;
        }
        Iterator<com.huawei.openalliance.ad.ppskit.download.local.base.e> it = setA.iterator();
        while (it.hasNext()) {
            it.next().c(packageName);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.base.a
    @OuterVisible
    public void onDownloadDeleted(AppLocalDownloadTask appLocalDownloadTask) {
        appLocalDownloadTask.e(0);
        appLocalDownloadTask.b(0L);
        appLocalDownloadTask.c(4);
        c(appLocalDownloadTask);
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.base.a
    @OuterVisible
    public void onDownloadFail(AppLocalDownloadTask appLocalDownloadTask) {
        if (a(appLocalDownloadTask)) {
            return;
        }
        c(appLocalDownloadTask);
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.base.a
    @OuterVisible
    public void onDownloadPaused(AppLocalDownloadTask appLocalDownloadTask) {
        c(appLocalDownloadTask);
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.base.a
    @OuterVisible
    public void onDownloadProgress(AppLocalDownloadTask appLocalDownloadTask) {
        b(appLocalDownloadTask);
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.base.a
    @OuterVisible
    public void onDownloadResumed(AppLocalDownloadTask appLocalDownloadTask) {
        c(appLocalDownloadTask);
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.base.a
    @OuterVisible
    public void onDownloadStart(AppLocalDownloadTask appLocalDownloadTask) {
        c(appLocalDownloadTask);
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.base.a
    @OuterVisible
    public void onDownloadSuccess(AppLocalDownloadTask appLocalDownloadTask) {
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.base.a
    @OuterVisible
    public void onDownloadWaiting(AppLocalDownloadTask appLocalDownloadTask) {
        c(appLocalDownloadTask);
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.base.a
    @OuterVisible
    public void onSilentInstallFailed(AppLocalDownloadTask appLocalDownloadTask) {
        lw.c(f15490a, "install apk failed, reason: %s", Integer.valueOf(appLocalDownloadTask.n()));
        if (appLocalDownloadTask.n() != 1 && a(appLocalDownloadTask)) {
            return;
        }
        c(appLocalDownloadTask);
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.base.a
    @OuterVisible
    public void onSilentInstallStart(AppLocalDownloadTask appLocalDownloadTask) {
        c(appLocalDownloadTask);
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.base.a
    @OuterVisible
    public void onSilentInstallSuccess(AppLocalDownloadTask appLocalDownloadTask) {
        c(appLocalDownloadTask);
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.base.a
    @OuterVisible
    public void onSystemInstallStart(AppLocalDownloadTask appLocalDownloadTask) {
        c(appLocalDownloadTask);
    }
}
