package com.huawei.openalliance.ad.ppskit;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.IBinder;
import android.os.RemoteException;
import android.text.TextUtils;
import android.util.Pair;
import com.applovin.impl.mediation.ads.d;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class xr {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20177a = "com.uodis.opendevice.OPENIDS_SERVICE";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f20178b = "OAIDServiceManager";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f20179c = "oaid_timeout_task";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final long f20180d = 400;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static xr f20181e = null;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final byte[] f20182f = new byte[0];

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final byte[] f20183g = new byte[0];

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private static final int f20184q = 100000;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private zv f20185h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private Context f20186i;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private ay f20191o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private int f20192p;
    private Set<b> j = new HashSet();

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private boolean f20187k = false;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private final byte[] f20188l = new byte[0];

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private final String f20189m = f20179c + hashCode();

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private long f20190n = -1;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private ServiceConnection f20193r = new ServiceConnection() { // from class: com.huawei.openalliance.ad.ppskit.xr.5
        @Override // android.content.ServiceConnection
        public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            String simpleName;
            try {
                zv zvVarA = null;
                xr.this.a((String) null, (String) null);
                dn.a(xr.this.f20189m);
                lw.b(xr.f20178b, "OAID service connected " + System.currentTimeMillis());
                try {
                    zvVarA = zv.b.a(iBinder);
                } catch (RuntimeException e10) {
                    simpleName = e10.getClass().getSimpleName();
                    lw.b(xr.f20178b, "get OpenDeviceIdentifierService error:".concat(simpleName));
                } catch (Throwable th2) {
                    simpleName = th2.getClass().getSimpleName();
                    lw.b(xr.f20178b, "get OpenDeviceIdentifierService error:".concat(simpleName));
                }
                xr.this.a(zvVarA);
                if (xr.this.b()) {
                    lw.c(xr.f20178b, "oaid require is already timeout");
                } else {
                    final zv zvVarC = xr.this.c();
                    com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.xr.5.1
                        @Override // java.lang.Runnable
                        public void run() {
                            xr xrVar;
                            if (zvVarC == null) {
                                xr.this.e();
                                return;
                            }
                            synchronized (xr.f20183g) {
                                try {
                                    String strA = zvVarC.a();
                                    boolean zB = zvVarC.b();
                                    Iterator it = xr.this.j.iterator();
                                    while (it.hasNext()) {
                                        ((b) it.next()).a(strA, zB);
                                    }
                                    xrVar = xr.this;
                                } catch (Throwable th3) {
                                    try {
                                        lw.c(xr.f20178b, "get oaid Exception: " + th3.getClass().getSimpleName());
                                        xr.this.e();
                                        xrVar = xr.this;
                                    } catch (Throwable th4) {
                                        xr.this.j.clear();
                                        throw th4;
                                    }
                                }
                                xrVar.j.clear();
                            }
                        }
                    });
                }
            } catch (Throwable th3) {
                lw.c(xr.f20178b, "Oaid Service, service error: %s", th3.getClass().getSimpleName());
            }
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName componentName) {
            lw.b(xr.f20178b, "OAID service disconnected");
            xr.this.a((zv) null);
        }
    };

    public static class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private b f20209a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private zv f20210b;

        public a(b bVar, zv zvVar) {
            this.f20209a = bVar;
            this.f20210b = zvVar;
        }

        @Override // java.lang.Runnable
        public void run() {
            String str;
            try {
                this.f20209a.a(this.f20210b.a(), this.f20210b.b());
            } catch (RemoteException unused) {
                str = "requireOaid RemoteException";
                lw.c(xr.f20178b, str);
                this.f20209a.a();
            } catch (Exception unused2) {
                str = "requireOaid exception";
                lw.c(xr.f20178b, str);
                this.f20209a.a();
            }
        }
    }

    public static abstract class b {
        public abstract void a();

        public abstract void a(String str, boolean z10);

        public int b() {
            return -1;
        }
    }

    private xr(Context context) {
        this.f20186i = context.getApplicationContext();
        this.f20191o = new ao(context);
    }

    public static xr a(Context context) {
        xr xrVar;
        synchronized (f20182f) {
            try {
                if (f20181e == null) {
                    f20181e = new xr(context);
                }
                xrVar = f20181e;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return xrVar;
    }

    private void a(long j) {
        dn.a(this.f20189m);
        a(false);
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.xr.2
            @Override // java.lang.Runnable
            public void run() {
                com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.xr.2.1
                    @Override // java.lang.Runnable
                    public void run() {
                        lw.b(xr.f20178b, "bind timeout " + System.currentTimeMillis());
                        xr.this.a(true);
                        xr.this.e();
                    }
                });
            }
        }, this.f20189m, j);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void a(zv zvVar) {
        this.f20185h = zvVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(final String str, final String str2) {
        final long jD = com.huawei.openalliance.ad.ppskit.utils.ay.d() - this.f20190n;
        if (jD > 100000) {
            return;
        }
        final int i10 = this.f20192p;
        lw.a(f20178b, "aidl bind duration: %s msg: %s", Long.valueOf(jD), str2);
        com.huawei.openalliance.ad.ppskit.utils.r.f(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.xr.4
            @Override // java.lang.Runnable
            public void run() {
                xr.this.f20191o.a(xr.this.f20186i.getPackageName(), am.N, jD, str, str2, i10);
            }
        });
        this.f20190n = -1L;
        this.f20192p = -1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(boolean z10) {
        synchronized (this.f20188l) {
            this.f20187k = z10;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(b bVar, long j) {
        a(j);
        synchronized (f20183g) {
            this.j.add(bVar);
        }
        Pair<String, Boolean> pairA = xu.a(this.f20186i);
        dn.a(this.f20189m);
        if (b()) {
            lw.c(f20178b, "provider timeout");
        } else {
            bVar.a((String) pairA.first, ((Boolean) pairA.second).booleanValue());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean b() {
        boolean z10;
        synchronized (this.f20188l) {
            z10 = this.f20187k;
        }
        return z10;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized zv c() {
        return this.f20185h;
    }

    private void c(b bVar, long j) {
        zv zvVarC = c();
        if (zvVarC != null) {
            com.huawei.openalliance.ad.ppskit.utils.r.a(new a(bVar, zvVarC), 2, false);
            return;
        }
        if (this.f20190n < 0) {
            this.f20190n = com.huawei.openalliance.ad.ppskit.utils.ay.d();
            this.f20192p = bVar.b();
        }
        synchronized (f20183g) {
            this.j.add(bVar);
        }
        if (d()) {
            a(j);
        }
    }

    private boolean d() {
        String simpleName;
        String message;
        try {
            lw.b(f20178b, "bindService " + System.currentTimeMillis());
            Intent intent = new Intent(f20177a);
            String strC = com.huawei.openalliance.ad.ppskit.utils.n.c(this.f20186i);
            intent.setPackage(strC);
            if (!s.b(this.f20186i)) {
                String strD = com.huawei.openalliance.ad.ppskit.utils.n.d(this.f20186i, strC);
                boolean zIsEmpty = TextUtils.isEmpty(strD);
                lw.b(f20178b, "is sign empty: %s", Boolean.valueOf(zIsEmpty));
                if (!zIsEmpty && !com.huawei.openalliance.ad.ppskit.constant.ga.a(this.f20186i, strC, strD)) {
                    return false;
                }
            }
            boolean zBindService = this.f20186i.bindService(intent, this.f20193r, 1);
            lw.b(f20178b, "bind service result: %s", Boolean.valueOf(zBindService));
            if (!zBindService) {
                e();
                a((String) null, "bind result false");
            }
            return zBindService;
        } catch (SecurityException e10) {
            lw.c(f20178b, "bindService SecurityException");
            e();
            simpleName = e10.getClass().getSimpleName();
            message = e10.getMessage();
            a(simpleName, message);
            return false;
        } catch (Exception e11) {
            d.e(e11, "bindService ", f20178b);
            e();
            simpleName = e11.getClass().getSimpleName();
            message = e11.getMessage();
            a(simpleName, message);
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void e() {
        synchronized (f20183g) {
            try {
                try {
                    for (final b bVar : this.j) {
                        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.xr.3
                            @Override // java.lang.Runnable
                            public void run() {
                                bVar.a();
                            }
                        });
                    }
                } catch (RuntimeException e10) {
                    lw.c(f20178b, "notifyOaidAcquireFail RuntimeException " + e10.getClass().getSimpleName());
                } catch (Exception e11) {
                    lw.c(f20178b, "notifyOaidAcquireFail " + e11.getClass().getSimpleName());
                }
                this.j.clear();
            } catch (Throwable th2) {
                this.j.clear();
                throw th2;
            }
        }
    }

    public void a(b bVar) {
        a(bVar, f20180d);
    }

    public void a(final b bVar, final long j) {
        if (bVar == null) {
            return;
        }
        if (com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f20186i).ca(this.f20186i.getPackageName()) == 0 && xu.b(this.f20186i)) {
            lw.b(f20178b, "requireOaid via provider");
            com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.xr.1
                @Override // java.lang.Runnable
                public void run() {
                    xr.this.b(bVar, j);
                }
            });
        } else {
            lw.b(f20178b, "requireOaid via aidl");
            c(bVar, j);
        }
    }
}
