package com.huawei.openalliance.ad.ppskit;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkRequest;
import android.os.Build;
import android.text.TextUtils;
import androidx.transition.j;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentResource;
import com.huawei.openalliance.ad.ppskit.download.d;
import java.io.File;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes3.dex */
public class iz extends com.huawei.openalliance.ad.ppskit.download.e<ja> {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f16329g = "VideoDownloadManager";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final String f16330h = "tmp";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final String f16331i = ".tmp";
    private static iz j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final byte[] f16332k = new byte[0];

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private iy f16333l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private a f16334m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private BroadcastReceiver f16335n;

    public class a {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final Context f16344b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private ConnectivityManager.NetworkCallback f16345c = new ConnectivityManager.NetworkCallback() { // from class: com.huawei.openalliance.ad.ppskit.iz.a.1
            @Override // android.net.ConnectivityManager.NetworkCallback
            public void onAvailable(Network network) {
                super.onAvailable(network);
                final Context applicationContext = a.this.f16344b.getApplicationContext();
                if (lw.a()) {
                    lw.a(iz.f16329g, "net onAvailable, active netType: %s, [0:UNKNOWN, 1:ETHERNET, 2:WIFI, 4/5/6/7:2G/3G/4G/5G]", Integer.valueOf(com.huawei.openalliance.ad.ppskit.utils.cf.d(applicationContext)));
                }
                com.huawei.openalliance.ad.ppskit.utils.r.e(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.iz.a.1.1
                    @Override // java.lang.Runnable
                    public void run() {
                        boolean zE = com.huawei.openalliance.ad.ppskit.utils.cf.e(applicationContext);
                        lw.b(iz.f16329g, "network connected: %s", Boolean.valueOf(zE));
                        if (zE && com.huawei.openalliance.ad.ppskit.utils.cf.c(applicationContext)) {
                            iz.this.i();
                        } else {
                            if (zE && com.huawei.openalliance.ad.ppskit.utils.cf.c(applicationContext)) {
                                return;
                            }
                            iz.this.a(2);
                        }
                    }
                });
            }

            @Override // android.net.ConnectivityManager.NetworkCallback
            public void onLost(Network network) {
                super.onLost(network);
                final Context applicationContext = a.this.f16344b.getApplicationContext();
                if (lw.a()) {
                    lw.a(iz.f16329g, "net onLost, active netType: %s, [0:UNKNOWN, 1:ETHERNET, 2:WIFI, 4/5/6/7:2G/3G/4G/5G]", Integer.valueOf(com.huawei.openalliance.ad.ppskit.utils.cf.d(applicationContext)));
                }
                com.huawei.openalliance.ad.ppskit.utils.r.e(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.iz.a.1.2
                    @Override // java.lang.Runnable
                    public void run() {
                        if (com.huawei.openalliance.ad.ppskit.utils.cf.e(applicationContext) && com.huawei.openalliance.ad.ppskit.utils.cf.c(applicationContext)) {
                            iz.this.i();
                        } else {
                            if (com.huawei.openalliance.ad.ppskit.utils.cf.e(applicationContext) && com.huawei.openalliance.ad.ppskit.utils.cf.c(applicationContext)) {
                                return;
                            }
                            iz.this.a(3);
                        }
                    }
                });
            }
        };

        public a(Context context) {
            this.f16344b = context;
        }

        public void a() {
            try {
                ConnectivityManager connectivityManager = (ConnectivityManager) this.f16344b.getSystemService("connectivity");
                NetworkRequest.Builder builder = new NetworkRequest.Builder();
                builder.addTransportType(0).addTransportType(3).addTransportType(1);
                connectivityManager.registerNetworkCallback(builder.build(), this.f16345c);
            } catch (Throwable unused) {
                lw.c(iz.f16329g, "register all network callback exception.");
            }
        }

        public void b() {
            try {
                if (this.f16345c != null) {
                    ((ConnectivityManager) this.f16344b.getSystemService("connectivity")).unregisterNetworkCallback(this.f16345c);
                    this.f16345c = null;
                }
            } catch (Throwable th2) {
                androidx.appcompat.widget.q.e("destroy ", iz.f16329g, th2);
            }
        }
    }

    private iz(final Context context) {
        super(context);
        this.f16335n = new BroadcastReceiver() { // from class: com.huawei.openalliance.ad.ppskit.iz.4
            @Override // android.content.BroadcastReceiver
            public void onReceive(Context context2, Intent intent) {
                if (lw.a()) {
                    lw.a(iz.f16329g, "networkReceiver.onReceive, action:%s", intent.getAction());
                }
                final Context applicationContext = context2.getApplicationContext();
                com.huawei.openalliance.ad.ppskit.utils.r.e(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.iz.4.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (!com.huawei.openalliance.ad.ppskit.utils.cf.e(applicationContext) || !com.huawei.openalliance.ad.ppskit.utils.cf.c(applicationContext)) {
                            iz.this.a(2);
                        } else if (com.huawei.openalliance.ad.ppskit.utils.cf.c(applicationContext)) {
                            iz.this.b(2);
                        }
                    }
                });
            }
        };
        try {
            super.a();
            iy iyVar = new iy(context);
            this.f16333l = iyVar;
            super.a(iyVar);
            com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.iz.1
                @Override // java.lang.Runnable
                public void run() {
                    ((com.huawei.openalliance.ad.ppskit.download.e) iz.this).f15397c = iz.c(context);
                }
            });
            if (Build.VERSION.SDK_INT >= 24) {
                a aVar = new a(this.f15396b);
                this.f16334m = aVar;
                aVar.a();
            } else {
                IntentFilter intentFilter = new IntentFilter("android.net.conn.CONNECTIVITY_CHANGE");
                intentFilter.addAction("android.net.wifi.WIFI_STATE_CHANGED");
                intentFilter.addAction("android.net.wifi.STATE_CHANGE");
                context.registerReceiver(this.f16335n, intentFilter);
            }
        } catch (Throwable unused) {
            lw.c(f16329g, "initialize exception");
        }
    }

    private ContentResource a(ix ixVar, ja jaVar) {
        if (jaVar == null || TextUtils.isEmpty(jaVar.A())) {
            return null;
        }
        ContentResource contentResource = new ContentResource();
        contentResource.a(jaVar.U());
        Integer numA = ixVar.a();
        if (numA == null) {
            numA = Integer.valueOf(io.a(jaVar.U()));
        }
        contentResource.b(numA.intValue());
        contentResource.c(jaVar.A());
        contentResource.b(jaVar.Q());
        contentResource.a(jaVar.o());
        contentResource.c(!ixVar.m() ? 1 : 0);
        contentResource.f(ixVar.m() ? 3 : 2);
        return contentResource;
    }

    public static iz a(Context context) {
        iz izVar;
        synchronized (f16332k) {
            try {
                if (j == null) {
                    j = new iz(context);
                }
                izVar = j;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return izVar;
    }

    public static ja a(Context context, String str, int i10, boolean z10, String str2, String str3, String str4) {
        ja jaVarA = new ja.a().a(true).a(str).a(i10).b(str2).c(str3).d(str4).a(context);
        jaVarA.e(z10);
        return jaVarA;
    }

    private ja a(ja jaVar, int i10, boolean z10, String str, File file) {
        long length = file.length();
        jaVar.b(length);
        long j10 = i10;
        if (length != j10 && i10 != 0) {
            if (length < j10) {
                jaVar.f((int) ((length * 100) / j10));
                return jaVar;
            }
            com.huawei.openalliance.ad.ppskit.utils.ao.b(file);
            jaVar.f(0);
            jaVar.b(0L);
            return jaVar;
        }
        if (!z10 || com.huawei.openalliance.ad.ppskit.utils.ao.a(str, file)) {
            jaVar.f(100);
            jaVar.c(3);
            return jaVar;
        }
        jaVar.b(0L);
        jaVar.f(0);
        com.huawei.openalliance.ad.ppskit.utils.ao.b(file);
        return jaVar;
    }

    private ja a(String str, int i10, boolean z10, String str2, String str3, String str4, String str5) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        ja jaVarA = a(this.f15396b, str, i10, z10, str2, str3, str4);
        String str6 = TextUtils.isEmpty(str5) ? com.huawei.openalliance.ad.ppskit.constant.aw.hr : str5;
        jaVarA.i(str6);
        String strC = im.a(this.f15396b, str6).c(this.f15396b, jaVarA.e());
        File file = TextUtils.isEmpty(strC) ? null : new File(strC);
        if (file == null || !file.exists()) {
            file = new File(jaVarA.f());
            if (!file.exists()) {
                return jaVarA;
            }
        }
        return a(jaVarA, i10, z10, str2, file);
    }

    private void a(String str, String[] strArr) {
        for (String str2 : strArr) {
            if (str2.endsWith(f16331i)) {
                File file = new File(a9.a.d(str, str2));
                if (!file.isDirectory() && System.currentTimeMillis() - file.lastModified() > 172800000) {
                    lw.b(f16329g, "remove timeout file");
                    ja jaVarA = a(d(str2));
                    if (jaVarA == null || !(jaVarA instanceof ja)) {
                        com.huawei.openalliance.ad.ppskit.utils.ao.b(file);
                    } else {
                        a(jaVarA, true);
                    }
                }
            }
        }
    }

    private void a(List<ja> list) {
        Collections.sort(list);
        for (ja jaVar : list) {
            int iQ = jaVar.q();
            if (iQ == 2 || iQ == 100 || iQ == 3) {
                a(jaVar, false);
            }
        }
    }

    private void b(ix ixVar, ja jaVar) {
        jaVar.a(ixVar.h());
        jaVar.i(ixVar.l());
        jaVar.a(a(ixVar, jaVar));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String c(Context context) {
        File cacheDir;
        if (context == null || (cacheDir = com.huawei.openalliance.ad.ppskit.utils.ah.f(context).getCacheDir()) == null) {
            return null;
        }
        StringBuilder sb2 = new StringBuilder();
        sb2.append(com.huawei.openalliance.ad.ppskit.utils.ao.g(cacheDir));
        String str = File.separator;
        return j.g(sb2, str, com.huawei.openalliance.ad.constant.w.f13358i, str, "placement");
    }

    private static String d(String str) {
        int iIndexOf = str.indexOf(f16331i);
        if (iIndexOf > 0) {
            return str.substring(0, iIndexOf);
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void j() {
        try {
            StringBuilder sb2 = new StringBuilder();
            sb2.append(this.f15397c);
            String str = File.separator;
            sb2.append(str);
            sb2.append(f16330h);
            sb2.append(str);
            String string = sb2.toString();
            String[] list = new File(string).list();
            if (list != null && list.length > 0) {
                a(string, list);
            }
        } catch (Throwable unused) {
            lw.c(f16329g, "deleteTimeoutFile exception");
        }
    }

    public ja a(ix ixVar) {
        if (TextUtils.isEmpty(ixVar.c())) {
            lw.c(f16329g, "downloadVideo - empty video url");
            return null;
        }
        a(ixVar.g());
        ja jaVarA = a(com.huawei.openalliance.ad.ppskit.utils.da.a(ixVar.c()));
        ja jaVarA2 = jaVarA instanceof ja ? jaVarA : null;
        if (jaVarA2 == null) {
            jaVarA2 = a(ixVar.c(), ixVar.d(), ixVar.e(), ixVar.f(), ixVar.j(), ixVar.k(), ixVar.b());
            if (jaVarA2 == null) {
                return null;
            }
            b(ixVar, jaVarA2);
            if (jaVarA2.m() >= 100) {
                jaVarA2.g(true);
                h(jaVarA2);
            } else {
                c(jaVarA2);
            }
        } else {
            lw.b(f16329g, "downloadVideo - task %s is already in queue, resume it", com.huawei.openalliance.ad.ppskit.utils.dp.a(jaVarA.o()));
            b(ixVar, jaVarA2);
            a(jaVarA2, false);
        }
        jaVarA2.e(ixVar.i());
        return jaVarA2;
    }

    public void a(int i10) {
        List listD = this.f15400f.d();
        if (lw.a()) {
            lw.a(f16329g, "pauseAllTask.begin, task.size:%s", Integer.valueOf(listD.size()));
        }
        Iterator it = listD.iterator();
        while (it.hasNext()) {
            b_((ja) it.next(), i10);
        }
        if (lw.a()) {
            lw.a(f16329g, "pauseAllTask.end, task.size:%s", Integer.valueOf(listD.size()));
        }
    }

    public void a(String str, d<ja> dVar) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        this.f16333l.a(com.huawei.openalliance.ad.ppskit.utils.da.a(str), dVar);
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.e
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public boolean c(ja jaVar) {
        if (jaVar == null) {
            lw.c(f16329g, "cannot add task, task is null");
            return false;
        }
        if (lw.a()) {
            lw.a(f16329g, "addTask, taskid:%s", com.huawei.openalliance.ad.ppskit.utils.dp.a(jaVar.o()));
        }
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.iz.3
            @Override // java.lang.Runnable
            public void run() {
                iz.this.j();
            }
        });
        return super.c(jaVar);
    }

    public boolean a(ja jaVar, boolean z10) {
        return a(jaVar, false, z10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.e
    public void b() {
        a aVar;
        Context context;
        super.b();
        try {
            int i10 = Build.VERSION.SDK_INT;
            if (i10 < 24 && (context = this.f15396b) != null) {
                context.unregisterReceiver(this.f16335n);
            } else {
                if (i10 < 24 || (aVar = this.f16334m) == null) {
                    return;
                }
                aVar.b();
            }
        } catch (Throwable unused) {
            lw.c(f16329g, "unregisterReceiver exception");
        }
    }

    public void b(int i10) {
        List<ja> listC = this.f15400f.c();
        if (lw.a()) {
            lw.a(f16329g, "resumeAllTask, task.size:%s", Integer.valueOf(listC.size()));
        }
        if (listC.size() <= 0) {
            return;
        }
        Collections.sort(listC);
        for (ja jaVar : listC) {
            if (jaVar.q() == i10) {
                a(jaVar, false);
            }
        }
    }

    public void b(ja jaVar) {
        if (jaVar == null) {
            return;
        }
        b_(jaVar, 0);
    }

    public void b(String str, d<ja> dVar) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        this.f16333l.b(com.huawei.openalliance.ad.ppskit.utils.da.a(str), dVar);
    }

    public String c(String str) {
        if (TextUtils.isEmpty(this.f15397c)) {
            this.f15397c = (String) com.huawei.openalliance.ad.ppskit.utils.dg.b(new Callable<String>() { // from class: com.huawei.openalliance.ad.ppskit.iz.2
                @Override // java.util.concurrent.Callable
                /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
                public String call() {
                    return iz.c(((com.huawei.openalliance.ad.ppskit.download.e) iz.this).f15396b);
                }
            });
        }
        StringBuilder sb2 = new StringBuilder();
        sb2.append(this.f15397c);
        String str2 = File.separator;
        a0.f.d(sb2, str2, f16330h, str2, str);
        sb2.append(f16331i);
        return sb2.toString();
    }

    public void h() {
        a(100);
    }

    public void i() {
        List<ja> listC = this.f15400f.c();
        if (lw.a()) {
            lw.a(f16329g, "resumeAllTask, task.size:%s", Integer.valueOf(listC.size()));
        }
        if (listC.size() <= 0) {
            return;
        }
        a(listC);
    }
}
