package com.huawei.openalliance.ad.ppskit.download.app;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.text.TextUtils;
import android.widget.Toast;
import androidx.appcompat.widget.q;
import com.huawei.hms.framework.common.hianalytics.WiseOpenHianalyticsData;
import com.huawei.openalliance.ad.ppskit.activity.PPSFullScreenNotifyActivity;
import com.huawei.openalliance.ad.ppskit.ao;
import com.huawei.openalliance.ad.ppskit.ax;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.inner.DownloadBlockInfo;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.download.DownloadTask;
import com.huawei.openalliance.ad.ppskit.download.s;
import com.huawei.openalliance.ad.ppskit.handlers.af;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.msgnotify.PersistentMessageCenter;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.utils.r;
import com.huawei.openalliance.ad.ppskit.ve;
import j$.util.concurrent.ConcurrentHashMap;
import java.util.Map;
import java.util.WeakHashMap;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class e implements com.huawei.openalliance.ad.ppskit.download.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f15318a = "AppDownloadDelegate";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15319b = "com.huawei.browser";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f15320c = "packageName";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f15321f = "autoOpen";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Context f15322d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private AppDownloadTask f15323e;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f15324g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private Map<String, WeakHashMap<s, Object>> f15325h = new ConcurrentHashMap();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private BroadcastReceiver f15326i = new BroadcastReceiver() { // from class: com.huawei.openalliance.ad.ppskit.download.app.e.5
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            final com.huawei.openalliance.ad.ppskit.download.n nVarI;
            Runnable runnable;
            String str;
            final com.huawei.openalliance.ad.ppskit.download.n nVarI2;
            if (intent == null) {
                return;
            }
            try {
                String action = intent.getAction();
                String dataString = intent.getDataString();
                if (TextUtils.isEmpty(dataString)) {
                    lw.c(e.f15318a, "installReceiver.onReceive, dataString is empty, action:" + action);
                    return;
                }
                final String strSubstring = dataString.substring(8);
                boolean booleanExtra = false;
                if (ah.z(context)) {
                    lw.a(e.f15318a, "installReceiver.onReceive, action:%s, pkg: %s", action, strSubstring);
                } else {
                    lw.b(e.f15318a, "installReceiver.onReceive, action:%s, pkg: %s", action, strSubstring);
                }
                e.this.a(action, strSubstring);
                if ("android.intent.action.PACKAGE_ADDED".equals(action)) {
                    r.e(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.download.app.e.5.1
                        @Override // java.lang.Runnable
                        public void run() {
                            e.this.b(strSubstring);
                        }
                    });
                    return;
                }
                if ("android.intent.action.PACKAGE_DATA_CLEARED".equals(action)) {
                    String schemeSpecificPart = intent.getData().getSchemeSpecificPart();
                    if (TextUtils.isEmpty(schemeSpecificPart)) {
                        str = "a bad intent";
                        lw.b(e.f15318a, str);
                    } else {
                        if (!schemeSpecificPart.equals("com.huawei.appmarket") || (nVarI2 = g.a(context).i()) == null) {
                            return;
                        }
                        runnable = new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.download.app.e.5.2
                            @Override // java.lang.Runnable
                            public void run() {
                                nVarI2.b();
                            }
                        };
                        r.g(runnable);
                    }
                }
                if ("android.intent.action.PACKAGE_REMOVED".equals(action)) {
                    if (TextUtils.isEmpty(strSubstring)) {
                        str = "a bad removed intent";
                        lw.b(e.f15318a, str);
                    } else if (strSubstring.equals("com.huawei.appmarket")) {
                        try {
                            booleanExtra = intent.getBooleanExtra("android.intent.extra.REPLACING", false);
                        } catch (Throwable unused) {
                            lw.d(e.f15318a, "get param from intent error");
                        }
                        if (booleanExtra || (nVarI = g.a(context).i()) == null) {
                            return;
                        }
                        runnable = new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.download.app.e.5.3
                            @Override // java.lang.Runnable
                            public void run() {
                                nVarI.b();
                            }
                        };
                        r.g(runnable);
                    }
                }
            } catch (IllegalStateException e10) {
                lw.c(e.f15318a, "installReceiver.onReceive IllegalStateException:".concat(e10.getClass().getSimpleName()));
            } catch (Throwable th2) {
                q.e("installReceiver.onReceive Exception:", e.f15318a, th2);
            }
        }
    };
    private BroadcastReceiver j = new BroadcastReceiver() { // from class: com.huawei.openalliance.ad.ppskit.download.app.e.6
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            lw.b(e.f15318a, "get back is need auto open app");
            if (intent.getBooleanExtra(e.f15321f, true)) {
                e eVar = e.this;
                eVar.a(context, eVar.f15323e.o(), e.this.f15323e);
            }
        }
    };

    public e(Context context) {
        String str;
        this.f15322d = context.getApplicationContext();
        try {
            IntentFilter intentFilter = new IntentFilter("android.intent.action.PACKAGE_ADDED");
            intentFilter.addAction("android.intent.action.PACKAGE_REMOVED");
            intentFilter.addAction("android.intent.action.PACKAGE_REPLACED");
            intentFilter.addAction("android.intent.action.PACKAGE_DATA_CLEARED");
            intentFilter.addDataScheme(WiseOpenHianalyticsData.UNION_PACKAGE);
            this.f15322d.registerReceiver(this.f15326i, intentFilter);
        } catch (IllegalStateException unused) {
            str = "registerReceiver IllegalStateException";
            lw.c(f15318a, str);
        } catch (Exception unused2) {
            str = "registerReceiver Exception";
            lw.c(f15318a, str);
        }
    }

    private synchronized WeakHashMap<s, Object> a(AppInfo appInfo) {
        if (appInfo != null) {
            if (!TextUtils.isEmpty(appInfo.getPackageName())) {
                return a(appInfo.getPackageName());
            }
        }
        return null;
    }

    private synchronized WeakHashMap<s, Object> a(String str) {
        return this.f15325h.get(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(Context context, String str, AppDownloadTask appDownloadTask) {
        if (str == null || appDownloadTask == null || appDownloadTask.Q() == null) {
            lw.c(f15318a, "auto open invalid para");
            return;
        }
        if (af.a(context).bJ(appDownloadTask.v())) {
            lw.b(f15318a, "media forbidden auto open after install caller %s", appDownloadTask.v());
            return;
        }
        if (appDownloadTask.Q().E() != 1) {
            lw.b(f15318a, "no need auto open");
            return;
        }
        String packageName = !ay.b(context) ? context.getPackageName() : appDownloadTask.v();
        if (!dh.e(context, packageName) && !dh.e(context, context.getPackageName())) {
            lw.b(f15318a, "no need auto open due to caller background, caller:%s", packageName);
            return;
        }
        h hVarB = h.b(context, str);
        if (hVarB != null) {
            lw.b(f15318a, "auto open app package target %s, caller %s.", str, packageName);
            hVarB.a(context, appDownloadTask.Q(), appDownloadTask.D(), appDownloadTask.V());
        }
    }

    private void a(AppDownloadTask appDownloadTask, String str) {
        Intent intent = new Intent();
        intent.setAction(d.f15296c);
        intent.putExtra(d.f15305m, str);
        intent.putExtra(d.f15304l, appDownloadTask.Q().getPackageName());
        intent.putExtra(d.f15303k, appDownloadTask.m());
        intent.putExtra(d.j, appDownloadTask.j());
        intent.putExtra("appInfo", bq.b(appDownloadTask.Q()));
        intent.putExtra(d.f15306n, appDownloadTask.q());
        if (str.equals(d.f15310r)) {
            intent.putExtra(d.T, appDownloadTask.O());
            intent.putExtra(d.U, appDownloadTask.an());
        }
        if (d.f15315x.equals(str)) {
            intent.putExtra("install_result", appDownloadTask.Z());
        }
        if (ay.b(this.f15322d) || appDownloadTask.af()) {
            this.f15322d.sendBroadcast(intent);
        } else {
            PersistentMessageCenter.getInstance().notifyMessage(this.f15322d.getPackageName(), "appInnerNotification", intent);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(String str, String str2) {
        WeakHashMap<s, Object> weakHashMapA = a(str2);
        if (weakHashMapA == null || weakHashMapA.size() <= 0) {
            return;
        }
        for (s sVar : weakHashMapA.keySet()) {
            if (sVar != null) {
                if ("android.intent.action.PACKAGE_ADDED".equals(str)) {
                    sVar.a(str2);
                } else if ("android.intent.action.PACKAGE_REMOVED".equals(str)) {
                    sVar.b(str2);
                }
            }
        }
    }

    private boolean a(ContentRecord contentRecord, AppDownloadTask appDownloadTask) {
        if (appDownloadTask != null && appDownloadTask.S() == 2) {
            lw.b(f15318a, "not show fullScreen dialog: install source is 2");
            return false;
        }
        ao aoVar = new ao(this.f15322d);
        if (!af.a(this.f15322d).bt(contentRecord.ac())) {
            lw.b(f15318a, "not show fullScreen dialog: media not allow show dialog");
            aoVar.a("", contentRecord, "6", (ax) null);
            return false;
        }
        Context context = this.f15322d;
        if (dh.e(context, context.getPackageName()) || dh.e(this.f15322d, contentRecord.ac())) {
            return true;
        }
        lw.b(f15318a, "not show fullScreen dialog: app status is not Foreground");
        aoVar.a("", contentRecord, "7", (ax) null);
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(String str) {
        AppDownloadTask appDownloadTaskA = g.a(this.f15322d).a(str);
        this.f15323e = appDownloadTaskA;
        if (appDownloadTaskA != null) {
            appDownloadTaskA.c(6);
            ve veVarR = this.f15323e.R();
            if (veVarR != null) {
                veVarR.a(Integer.valueOf(this.f15323e.S()), this.f15323e.V(), this.f15323e.O(), this.f15323e.an(), this.f15323e.Y());
                new ao(this.f15322d).a(veVarR.a(), (String) null);
            }
            o(this.f15323e);
            if (veVarR != null && com.huawei.openalliance.ad.ppskit.s.b(this.f15322d)) {
                a(this.f15322d, veVarR.a(), this.f15323e);
            }
            lw.b(f15318a, "auto open app");
            if ("com.huawei.browser".equals(this.f15323e.v()) && this.f15324g) {
                lw.b(f15318a, "auto open app from browser");
                IntentFilter intentFilter = new IntentFilter();
                intentFilter.addAction(d.f15295b);
                this.f15322d.registerReceiver(this.j, intentFilter);
                lw.b(f15318a, "send broadcast");
                Intent intent = new Intent();
                intent.setAction(d.f15293a);
                intent.setPackage(this.f15323e.v());
                intent.putExtra("packageName", this.f15323e.o());
                this.f15322d.sendBroadcast(intent);
            } else {
                lw.b(f15318a, "auto open app from other");
                a(this.f15322d, str, this.f15323e);
            }
            g.a(this.f15322d).f(this.f15323e);
        }
    }

    private void m(AppDownloadTask appDownloadTask) {
        WeakHashMap<s, Object> weakHashMapA = a(appDownloadTask.Q());
        if (weakHashMapA == null || weakHashMapA.size() <= 0) {
            return;
        }
        for (s sVar : weakHashMapA.keySet()) {
            if (sVar != null) {
                sVar.a(appDownloadTask);
            }
        }
    }

    private void n(AppDownloadTask appDownloadTask) {
        WeakHashMap<s, Object> weakHashMapA = a(appDownloadTask.Q());
        if (weakHashMapA == null || weakHashMapA.size() <= 0) {
            return;
        }
        for (s sVar : weakHashMapA.keySet()) {
            if (sVar != null) {
                sVar.b(appDownloadTask);
            }
        }
    }

    private void o(AppDownloadTask appDownloadTask) {
        if (appDownloadTask == null || appDownloadTask.Q() == null) {
            return;
        }
        AppInfo appInfoQ = appDownloadTask.Q();
        if (appInfoQ.p() != 1) {
            return;
        }
        String packageName = !ay.b(this.f15322d) ? this.f15322d.getPackageName() : appDownloadTask.v();
        lw.a(f15318a, "notification pkg:%s", packageName);
        lw.b(f15318a, "popNotify: %s", Integer.valueOf(appInfoQ.p()));
        Intent intent = new Intent();
        intent.setAction("huawei.intent.action.NOTIFICATON");
        intent.putExtra("contentRecord", bq.b(AdContentData.a(this.f15322d, appDownloadTask.D())));
        intent.putExtra("unique_id", appInfoQ.getUniqueId());
        intent.putExtra("download_source", appDownloadTask.V());
        intent.putExtra("source_package_name", appDownloadTask.v());
        intent.setPackage(packageName);
        if (ay.b(this.f15322d)) {
            this.f15322d.sendBroadcast(intent);
        } else {
            PersistentMessageCenter.getInstance().notifyMessage(packageName, "appInnerNotification", intent);
        }
    }

    public void a(Context context, ContentRecord contentRecord, AppDownloadTask appDownloadTask) {
        if (contentRecord == null || contentRecord.P() == null) {
            lw.b(f15318a, "showInstalledNotifyDialog fail: contentRecord or appInfo is null");
            return;
        }
        AppInfo appInfoP = contentRecord.P();
        lw.b(f15318a, "fullScrnNotify: %s", Integer.valueOf(appInfoP.q()));
        if (appInfoP.q() == 0) {
            lw.b(f15318a, "showInstalledNotifyDialog fail: fullScrnNotify " + appInfoP.q());
            return;
        }
        try {
            if (!a(contentRecord, appDownloadTask)) {
                lw.b(f15318a, "not show InstalledNotifyActivity");
                return;
            }
            Intent intent = new Intent(context, (Class<?>) PPSFullScreenNotifyActivity.class);
            intent.setFlags(805830656);
            intent.putExtra("contentRecord", bq.b(contentRecord));
            String uniqueId = "";
            if (appDownloadTask != null && appDownloadTask.Q() != null && appDownloadTask.Q().getUniqueId() != null) {
                uniqueId = appDownloadTask.Q().getUniqueId();
            }
            intent.putExtra("unique_id", uniqueId);
            intent.setClipData(aw.ko);
            context.startActivity(intent);
        } catch (Throwable th2) {
            lw.c(f15318a, "start installed notify activity error: %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.d
    public void a(AppDownloadTask appDownloadTask) {
        n(appDownloadTask);
        a(appDownloadTask, d.f15308p);
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.d
    public void a(AppDownloadTask appDownloadTask, boolean z10) {
        ve veVarR;
        if (z10 && appDownloadTask.j() != 3 && (veVarR = appDownloadTask.R()) != null) {
            DownloadBlockInfo downloadBlockInfoH = appDownloadTask.H();
            if (downloadBlockInfoH != null) {
                downloadBlockInfoH.b(ay.d());
                appDownloadTask.I();
            }
            veVarR.a(appDownloadTask.V(), appDownloadTask.T(), downloadBlockInfoH, appDownloadTask.O(), appDownloadTask.an(), appDownloadTask.Y());
            appDownloadTask.a((DownloadBlockInfo) null);
        }
        appDownloadTask.f(0);
        appDownloadTask.b(0L);
        appDownloadTask.c(0L);
        if (appDownloadTask.j() != 6) {
            appDownloadTask.c(4);
            a(appDownloadTask, d.f15317z);
        }
        appDownloadTask.c(4);
        n(appDownloadTask);
    }

    public synchronized void a(String str, s sVar) {
        try {
            WeakHashMap<s, Object> weakHashMap = this.f15325h.get(str);
            if (weakHashMap == null) {
                weakHashMap = new WeakHashMap<>();
                this.f15325h.put(str, weakHashMap);
            }
            weakHashMap.put(sVar, null);
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public void a(boolean z10) {
        this.f15324g = z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.d
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public void c(AppDownloadTask appDownloadTask) {
        ve veVarR = appDownloadTask.R();
        if (veVarR != null && appDownloadTask.h() <= 0) {
            veVarR.a(appDownloadTask.V(), appDownloadTask.T(), appDownloadTask.O(), appDownloadTask.an(), appDownloadTask.Y());
        }
        n(appDownloadTask);
        a(appDownloadTask, d.f15310r);
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.d
    public void b(AppDownloadTask appDownloadTask, boolean z10) {
        ve veVarR = appDownloadTask.R();
        if (!appDownloadTask.M() && veVarR != null) {
            int iQ = appDownloadTask.q();
            DownloadBlockInfo downloadBlockInfoH = appDownloadTask.H();
            if (downloadBlockInfoH != null) {
                downloadBlockInfoH.b(ay.d());
                appDownloadTask.I();
            }
            veVarR.a(appDownloadTask.V(), appDownloadTask.T(), iQ, downloadBlockInfoH, appDownloadTask.O(), appDownloadTask.an(), appDownloadTask.Y());
            appDownloadTask.a((DownloadBlockInfo) null);
        }
        appDownloadTask.c(0);
        n(appDownloadTask);
        a(appDownloadTask, d.A);
    }

    public synchronized void b(String str, s sVar) {
        WeakHashMap<s, Object> weakHashMap = this.f15325h.get(str);
        if (weakHashMap != null && weakHashMap.size() > 0) {
            weakHashMap.remove(sVar);
            if (weakHashMap.size() <= 0) {
                this.f15325h.remove(str);
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.d
    /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
    public void d(AppDownloadTask appDownloadTask) {
        m(appDownloadTask);
        a(appDownloadTask, d.f15311s);
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.d
    public void c(AppDownloadTask appDownloadTask, boolean z10) {
        ve veVarR;
        if (z10 && (veVarR = appDownloadTask.R()) != null) {
            veVarR.b(appDownloadTask.V(), appDownloadTask.T(), appDownloadTask.O(), appDownloadTask.an(), appDownloadTask.Y());
        }
        n(appDownloadTask);
        a(appDownloadTask, d.B);
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.d
    /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
    public void e(AppDownloadTask appDownloadTask) {
        ve veVarR = appDownloadTask.R();
        if (veVarR != null) {
            veVarR.b(appDownloadTask.V(), appDownloadTask.T(), appDownloadTask.H(), appDownloadTask.O(), appDownloadTask.an(), appDownloadTask.Y());
            appDownloadTask.a((DownloadBlockInfo) null);
        }
        a(appDownloadTask, d.f15312t);
        if (appDownloadTask.K() == DownloadTask.a.DOWN_LOAD_MODE_FROM_SELF) {
            h(appDownloadTask);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.d
    /* JADX INFO: renamed from: e, reason: merged with bridge method [inline-methods] */
    public void b(AppDownloadTask appDownloadTask) {
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.d
    public void f(final AppDownloadTask appDownloadTask) {
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.download.app.e.1
            @Override // java.lang.Runnable
            public void run() {
                Toast.makeText(e.this.f15322d, e.this.f15322d.getString(R.string.hiad_download_retry_toast_content, appDownloadTask.Q().getAppName()), 0).show();
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.d
    public void g(final AppDownloadTask appDownloadTask) {
        Runnable runnable;
        ve veVarR = appDownloadTask.R();
        if (veVarR != null) {
            veVarR.b(appDownloadTask.V(), appDownloadTask.T(), appDownloadTask.k(), appDownloadTask.H(), appDownloadTask.O(), appDownloadTask.an(), appDownloadTask.Y());
            appDownloadTask.a((DownloadBlockInfo) null);
        }
        n(appDownloadTask);
        if (appDownloadTask.k() == 2) {
            runnable = new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.download.app.e.2
                @Override // java.lang.Runnable
                public void run() {
                    Toast.makeText(e.this.f15322d, R.string.hiad_download_no_space, 0).show();
                }
            };
        } else {
            if (appDownloadTask.k() != 3 && appDownloadTask.k() != 4) {
                if (appDownloadTask.k() == 118) {
                    runnable = new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.download.app.e.4
                        @Override // java.lang.Runnable
                        public void run() {
                            Toast.makeText(e.this.f15322d, e.this.f15322d.getString(R.string.hiad_start_ownload_failed_downloading), 0).show();
                        }
                    };
                }
                a(appDownloadTask, d.f15316y);
                g.a(this.f15322d).d(appDownloadTask);
            }
            runnable = new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.download.app.e.3
                @Override // java.lang.Runnable
                public void run() {
                    Toast.makeText(e.this.f15322d, e.this.f15322d.getString(R.string.hiad_download_failed_toast_content, appDownloadTask.Q().getAppName()), 0).show();
                }
            };
        }
        dn.a(runnable);
        a(appDownloadTask, d.f15316y);
        g.a(this.f15322d).d(appDownloadTask);
    }

    public void h(AppDownloadTask appDownloadTask) {
        lw.a(f15318a, "onAppStartInstall start");
        i(appDownloadTask);
    }

    public void i(AppDownloadTask appDownloadTask) {
        lw.a(f15318a, "installApp start");
    }

    public void j(AppDownloadTask appDownloadTask) {
        lw.c(f15318a, d.u);
        appDownloadTask.c(5);
        n(appDownloadTask);
        a(appDownloadTask, d.u);
    }

    public void k(AppDownloadTask appDownloadTask) {
        lw.c(f15318a, "install apk failed");
        appDownloadTask.c(3);
        if (!com.huawei.openalliance.ad.ppskit.utils.ao.c(appDownloadTask.e())) {
            appDownloadTask.f(0);
            appDownloadTask.b(0L);
            appDownloadTask.c(0L);
            appDownloadTask.c(4);
        }
        n(appDownloadTask);
        a(appDownloadTask, d.f15315x);
        if (appDownloadTask.Z() != 1) {
            g.a(this.f15322d).d(appDownloadTask);
        }
    }

    public void l(AppDownloadTask appDownloadTask) {
        lw.c(f15318a, "install apk failed from ag");
        appDownloadTask.f(0);
        appDownloadTask.b(0L);
        appDownloadTask.c(0L);
        appDownloadTask.c(4);
        n(appDownloadTask);
        a(appDownloadTask, d.f15315x);
    }
}
