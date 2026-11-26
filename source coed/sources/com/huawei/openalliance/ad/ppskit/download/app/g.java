package com.huawei.openalliance.ad.ppskit.download.app;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkRequest;
import android.os.Build;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.download.o;
import com.huawei.openalliance.ad.ppskit.download.p;
import com.huawei.openalliance.ad.ppskit.download.q;
import com.huawei.openalliance.ad.ppskit.download.s;
import com.huawei.openalliance.ad.ppskit.handlers.af;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.openalliance.ad.ppskit.utils.cf;
import com.huawei.openalliance.ad.ppskit.utils.db;
import com.huawei.openalliance.ad.ppskit.utils.dg;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.r;
import java.io.File;
import java.util.List;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes3.dex */
public class g extends com.huawei.openalliance.ad.ppskit.download.e<AppDownloadTask> implements o<AppDownloadTask>, p<AppDownloadTask> {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final String f15341i = "AppDownloadManager";
    private static final String j = "tmp";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final String f15342k = ".apk";

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private static final byte[] f15343l = new byte[0];

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private static g f15344m;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    com.huawei.openalliance.ad.ppskit.download.n f15345g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    q f15346h;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private e f15347n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private a f15348o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private BroadcastReceiver f15349p;

    public class a {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final Context f15358b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private ConnectivityManager.NetworkCallback f15359c = new ConnectivityManager.NetworkCallback() { // from class: com.huawei.openalliance.ad.ppskit.download.app.g.a.1
            @Override // android.net.ConnectivityManager.NetworkCallback
            public void onAvailable(Network network) {
                super.onAvailable(network);
                final Context applicationContext = a.this.f15358b.getApplicationContext();
                if (lw.a()) {
                    lw.a(g.f15341i, "net onAvailable, active netType: %s, [0:UNKNOWN, 1:ETHERNET, 2:WIFI, 4/5/6/7:2G/3G/4G/5G]", Integer.valueOf(cf.d(applicationContext)));
                }
                if (af.a(applicationContext).c()) {
                    r.e(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.download.app.g.a.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            if (cf.e(applicationContext) && cf.c(applicationContext)) {
                                g.this.j();
                            } else {
                                if (cf.e(applicationContext) && cf.c(applicationContext)) {
                                    return;
                                }
                                g.this.a(2);
                            }
                        }
                    });
                } else {
                    lw.b(g.f15341i, "user info is not enabled");
                }
            }

            @Override // android.net.ConnectivityManager.NetworkCallback
            public void onLost(Network network) {
                super.onLost(network);
                final Context applicationContext = a.this.f15358b.getApplicationContext();
                if (lw.a()) {
                    lw.a(g.f15341i, "net onLost, active netType: %s, [0:UNKNOWN, 1:ETHERNET, 2:WIFI, 4/5/6/7:2G/3G/4G/5G]", Integer.valueOf(cf.d(applicationContext)));
                }
                if (af.a(applicationContext).c()) {
                    r.e(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.download.app.g.a.1.2
                        @Override // java.lang.Runnable
                        public void run() {
                            if (cf.e(applicationContext) && cf.c(applicationContext)) {
                                g.this.j();
                            } else {
                                if (cf.e(applicationContext) && cf.c(applicationContext)) {
                                    return;
                                }
                                g.this.a(3);
                            }
                        }
                    });
                } else {
                    lw.b(g.f15341i, "user info is not enabled");
                }
            }
        };

        public a(Context context) {
            this.f15358b = context;
        }

        public void a() {
            try {
                ConnectivityManager connectivityManager = (ConnectivityManager) this.f15358b.getSystemService("connectivity");
                NetworkRequest.Builder builder = new NetworkRequest.Builder();
                builder.addTransportType(0).addTransportType(3).addTransportType(1);
                connectivityManager.registerNetworkCallback(builder.build(), this.f15359c);
            } catch (Throwable unused) {
                lw.c(g.f15341i, "register all network callback exception.");
            }
        }

        public void b() {
            try {
                if (this.f15359c != null) {
                    ((ConnectivityManager) this.f15358b.getSystemService("connectivity")).unregisterNetworkCallback(this.f15359c);
                    this.f15359c = null;
                }
            } catch (Throwable th2) {
                androidx.appcompat.widget.q.e("destroy ", g.f15341i, th2);
            }
        }
    }

    private g(final Context context) {
        String str;
        super(context);
        this.f15349p = new BroadcastReceiver() { // from class: com.huawei.openalliance.ad.ppskit.download.app.g.4
            @Override // android.content.BroadcastReceiver
            public void onReceive(Context context2, Intent intent) {
                if (lw.a()) {
                    lw.a(g.f15341i, "netReceiver.onReceive, action:%s", intent.getAction());
                }
                final Context applicationContext = context2.getApplicationContext();
                if (af.a(applicationContext).c()) {
                    r.e(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.download.app.g.4.1
                        @Override // java.lang.Runnable
                        public void run() {
                            if (cf.e(applicationContext) && cf.c(applicationContext)) {
                                g.this.j();
                            } else {
                                if (cf.e(applicationContext) && cf.c(applicationContext)) {
                                    return;
                                }
                                g.this.a(2);
                            }
                        }
                    });
                } else {
                    lw.b(g.f15341i, "user info is not enabled");
                }
            }
        };
        try {
            super.a();
            e eVar = new e(context);
            this.f15347n = eVar;
            super.a(eVar);
            r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.download.app.g.1
                @Override // java.lang.Runnable
                public void run() {
                    ((com.huawei.openalliance.ad.ppskit.download.e) g.this).f15397c = g.c(context);
                }
            });
            lw.a(f15341i, " init AppDownloadManager process:%s", dh.e());
            if (Build.VERSION.SDK_INT >= 24) {
                a aVar = new a(this.f15396b);
                this.f15348o = aVar;
                aVar.a();
            } else {
                IntentFilter intentFilter = new IntentFilter("android.net.conn.CONNECTIVITY_CHANGE");
                intentFilter.addAction("android.net.wifi.WIFI_STATE_CHANGED");
                intentFilter.addAction("android.net.wifi.STATE_CHANGE");
                context.registerReceiver(this.f15349p, intentFilter);
            }
        } catch (IllegalStateException unused) {
            str = "init IllegalStateException";
            lw.c(f15341i, str);
        } catch (Exception unused2) {
            str = "init exception";
            lw.c(f15341i, str);
        }
    }

    private AppDownloadTask a(AppInfo appInfo, AppDownloadTask appDownloadTask, File file, boolean z10) {
        return null;
    }

    public static g a(Context context) {
        g gVar;
        synchronized (f15343l) {
            try {
                if (f15344m == null) {
                    f15344m = new g(context);
                }
                gVar = f15344m;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return gVar;
    }

    private void a(List<AppDownloadTask> list) {
    }

    private boolean a(AppInfo appInfo, int i10) {
        return appInfo != null && appInfo.a(Integer.valueOf(i10));
    }

    private static boolean a(AppInfo appInfo, AppDownloadTask appDownloadTask) {
        if (appInfo == null || TextUtils.isEmpty(appInfo.getPackageName())) {
            return true;
        }
        Integer numW = 5;
        if (appDownloadTask != null && appDownloadTask.W() != null) {
            numW = appDownloadTask.W();
        }
        String strH = appInfo.h(numW.intValue());
        if ("5".equals(strH) || "6".equals(strH) || "8".equals(strH)) {
            return false;
        }
        return TextUtils.isEmpty(appInfo.getDownloadUrl()) || g(appInfo) || appInfo.getFileSize() <= 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String c(Context context) {
        Context contextF = ah.f(context);
        StringBuilder sb2 = new StringBuilder();
        sb2.append(db.a(contextF));
        String str = File.separator;
        return androidx.transition.j.g(sb2, str, "pps", str, "apk");
    }

    private static boolean f(AppInfo appInfo) {
        return a(appInfo, (AppDownloadTask) null);
    }

    private static boolean g(AppInfo appInfo) {
        if (appInfo == null) {
            return true;
        }
        return appInfo.isCheckSha256() && TextUtils.isEmpty(appInfo.getSha256());
    }

    private static boolean h(AppInfo appInfo) {
        return appInfo == null || TextUtils.isEmpty(appInfo.getPackageName());
    }

    private AppDownloadTask i(AppInfo appInfo) {
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void j() {
    }

    public void a(int i10) {
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.o
    public void a(AppDownloadTask appDownloadTask, int i10) {
        if (appDownloadTask == null) {
            return;
        }
        lw.b(f15341i, "onDownloadFailure task contentid: %s, errorCode: %s", appDownloadTask.A(), Integer.valueOf(i10));
        j(appDownloadTask);
    }

    public void a(com.huawei.openalliance.ad.ppskit.download.n nVar) {
    }

    public void a(q qVar) {
        this.f15346h = qVar;
    }

    public void a(AppInfo appInfo, s sVar) {
        if (f(appInfo)) {
            return;
        }
        this.f15347n.a(appInfo.getPackageName(), sVar);
    }

    public void a(String str, int i10, String str2) {
    }

    public void a(boolean z10) {
        this.f15347n.a(z10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.e
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public boolean c(AppDownloadTask appDownloadTask) {
        return false;
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.e
    public boolean a(AppDownloadTask appDownloadTask, boolean z10) {
        return false;
    }

    public boolean a(AppInfo appInfo) {
        return false;
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.e
    public void b() {
        String str;
        a aVar;
        Context context;
        super.b();
        try {
            int i10 = Build.VERSION.SDK_INT;
            if (i10 < 24 && (context = this.f15396b) != null) {
                context.unregisterReceiver(this.f15349p);
            } else {
                if (i10 < 24 || (aVar = this.f15348o) == null) {
                    return;
                }
                aVar.b();
            }
        } catch (IllegalStateException unused) {
            str = "unregisterReceiver IllegalStateException";
            lw.c(f15341i, str);
        } catch (Exception unused2) {
            str = "unregisterReceiver exception";
            lw.c(f15341i, str);
        }
    }

    public void b(AppDownloadTask appDownloadTask) {
        this.f15347n.h(appDownloadTask);
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.o
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public void a_(AppDownloadTask appDownloadTask, int i10) {
        if (appDownloadTask == null) {
            return;
        }
        this.f15347n.l(appDownloadTask);
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.o
    public void b(AppDownloadTask appDownloadTask, boolean z10) {
        if (appDownloadTask == null) {
            return;
        }
        d(appDownloadTask, z10);
    }

    public void b(AppInfo appInfo, s sVar) {
        if (f(appInfo)) {
            return;
        }
        this.f15347n.b(appInfo.getPackageName(), sVar);
    }

    public boolean b(AppInfo appInfo) {
        return false;
    }

    public AppDownloadTask c(AppInfo appInfo) {
        return null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.e
    /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
    public AppDownloadTask a(String str) {
        return null;
    }

    public void c(AppDownloadTask appDownloadTask) {
    }

    public String d(AppInfo appInfo) {
        if (TextUtils.isEmpty(this.f15397c)) {
            this.f15397c = (String) dg.b(new Callable<String>() { // from class: com.huawei.openalliance.ad.ppskit.download.app.g.2
                @Override // java.util.concurrent.Callable
                /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
                public String call() {
                    return g.c(((com.huawei.openalliance.ad.ppskit.download.e) g.this).f15396b);
                }
            });
        }
        return this.f15397c + File.separator + appInfo.getPackageName() + f15342k;
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.p
    /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
    public void l(AppDownloadTask appDownloadTask) {
        this.f15347n.j(appDownloadTask);
    }

    public String e(AppInfo appInfo) {
        if (TextUtils.isEmpty(this.f15397c)) {
            this.f15397c = (String) dg.b(new Callable<String>() { // from class: com.huawei.openalliance.ad.ppskit.download.app.g.3
                @Override // java.util.concurrent.Callable
                /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
                public String call() {
                    return g.c(((com.huawei.openalliance.ad.ppskit.download.e) g.this).f15396b);
                }
            });
        }
        StringBuilder sb2 = new StringBuilder();
        sb2.append(this.f15397c);
        String str = File.separator;
        sb2.append(str);
        sb2.append(j);
        sb2.append(str);
        sb2.append(appInfo.getPackageName());
        sb2.append(f15342k);
        return sb2.toString();
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.p
    /* JADX INFO: renamed from: e, reason: merged with bridge method [inline-methods] */
    public void m(AppDownloadTask appDownloadTask) {
        this.f15347n.k(appDownloadTask);
    }

    public boolean f(AppDownloadTask appDownloadTask) {
        return false;
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.e
    /* JADX INFO: renamed from: g, reason: merged with bridge method [inline-methods] */
    public void d(AppDownloadTask appDownloadTask) {
    }

    public q h() {
        return this.f15346h;
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.o
    /* JADX INFO: renamed from: h, reason: merged with bridge method [inline-methods] */
    public void h_(AppDownloadTask appDownloadTask) {
        if (appDownloadTask == null) {
            return;
        }
        e(appDownloadTask);
    }

    public com.huawei.openalliance.ad.ppskit.download.n i() {
        return this.f15345g;
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.o
    /* JADX INFO: renamed from: i, reason: merged with bridge method [inline-methods] */
    public void g_(AppDownloadTask appDownloadTask) {
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.o
    /* JADX INFO: renamed from: j, reason: merged with bridge method [inline-methods] */
    public void f_(AppDownloadTask appDownloadTask) {
        if (appDownloadTask == null) {
            return;
        }
        g(appDownloadTask);
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.o
    /* JADX INFO: renamed from: k, reason: merged with bridge method [inline-methods] */
    public void e_(AppDownloadTask appDownloadTask) {
        if (appDownloadTask == null) {
            return;
        }
        c(appDownloadTask, true);
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.o
    /* JADX INFO: renamed from: l, reason: merged with bridge method [inline-methods] */
    public void d_(AppDownloadTask appDownloadTask) {
        if (appDownloadTask == null) {
            return;
        }
        a_(appDownloadTask, true);
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.o
    /* JADX INFO: renamed from: m, reason: merged with bridge method [inline-methods] */
    public void c_(AppDownloadTask appDownloadTask) {
        if (appDownloadTask == null) {
            return;
        }
        b(appDownloadTask, appDownloadTask.m());
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.o
    /* JADX INFO: renamed from: n, reason: merged with bridge method [inline-methods] */
    public void b_(AppDownloadTask appDownloadTask) {
        com.huawei.openalliance.ad.ppskit.download.d<T> dVar;
        if (appDownloadTask == null || (dVar = this.f15398d) == 0) {
            return;
        }
        dVar.e(appDownloadTask);
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.o
    /* JADX INFO: renamed from: o, reason: merged with bridge method [inline-methods] */
    public void a_(AppDownloadTask appDownloadTask) {
        if (appDownloadTask == null) {
            return;
        }
        l(appDownloadTask);
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.o
    /* JADX INFO: renamed from: p, reason: merged with bridge method [inline-methods] */
    public void k(AppDownloadTask appDownloadTask) {
        lw.a(f15341i, "onInstallSuccess");
    }
}
