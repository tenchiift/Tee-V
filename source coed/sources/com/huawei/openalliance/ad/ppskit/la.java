package com.huawei.openalliance.ad.ppskit;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.IBinder;
import android.os.IInterface;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import java.util.ArrayList;
import java.util.Set;
import java.util.concurrent.CopyOnWriteArraySet;

/* JADX INFO: loaded from: classes3.dex */
public abstract class la<SERVICE extends IInterface> implements ky.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected static final long f16491a = 3000;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f16492d = "install_service_timeout_task";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected Context f16493b;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private SERVICE f16496f;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private ao f16500k;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final String f16495e = f16492d + hashCode();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f16497g = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final byte[] f16498h = new byte[0];

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private Set<a> f16499i = new CopyOnWriteArraySet();
    private long j = -1;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private ServiceConnection f16501l = new ServiceConnection() { // from class: com.huawei.openalliance.ad.ppskit.la.2
        /* JADX WARN: Multi-variable type inference failed */
        @Override // android.content.ServiceConnection
        public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            try {
                if (!la.this.h().equalsIgnoreCase(componentName.getClassName())) {
                    la.this.a("pps remote service name not match, disconnect service.");
                    la.this.a((IInterface) null);
                    return;
                }
                la.this.a((String) null, (String) null);
                dn.a(la.this.f16495e);
                lw.b(la.this.a(), "PPS remote service connected " + System.currentTimeMillis());
                la.this.a(la.this.a(iBinder));
                la.this.f();
                if (la.this.g() && la.this.k()) {
                    lw.c(la.this.a(), "request is already timeout");
                    return;
                }
                IInterface iInterfaceM = la.this.m();
                if (iInterfaceM != null) {
                    ArrayList arrayList = new ArrayList(la.this.f16499i);
                    la.this.f16499i.clear();
                    int size = arrayList.size();
                    int i10 = 0;
                    while (i10 < size) {
                        Object obj = arrayList.get(i10);
                        i10++;
                        ((a) obj).a(iInterfaceM);
                    }
                }
            } catch (Throwable th2) {
                lw.c(la.this.a(), "BaseASM Service, service error: %s", th2.getClass().getSimpleName());
            }
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName componentName) {
            lw.b(la.this.a(), "PPS remote service disconnected");
            la.this.a((IInterface) null);
        }
    };

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected ky f16494c = new ky(a(), this);

    public static abstract class a<SERVICE extends IInterface> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private ky f16508a;

        public abstract void a(SERVICE service);

        public void a(ky kyVar) {
            this.f16508a = kyVar;
        }

        public void a(String str) {
        }

        public void finalize() throws Throwable {
            super.finalize();
            com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.la.a.1
                @Override // java.lang.Runnable
                public void run() {
                    if (a.this.f16508a != null) {
                        a.this.f16508a.b();
                    }
                }
            });
        }
    }

    public la(Context context) {
        this.f16493b = context.getApplicationContext();
        this.f16500k = new ao(context);
    }

    private void a(long j) {
        dn.a(this.f16495e);
        a(false);
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.la.1
            @Override // java.lang.Runnable
            public void run() {
                lw.b(la.this.a(), "bind timeout " + System.currentTimeMillis());
                la.this.a(true);
                la.this.a("service bind timeout");
            }
        }, this.f16495e, j);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void a(SERVICE service) {
        this.f16496f = service;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(String str) {
        try {
            ArrayList arrayList = new ArrayList(this.f16499i);
            this.f16499i.clear();
            int size = arrayList.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayList.get(i10);
                i10++;
                ((a) obj).a(str);
            }
        } catch (Throwable th2) {
            try {
                lw.c(a(), "notifyServiceCallFail " + th2.getClass().getSimpleName());
            } finally {
                this.f16499i.clear();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(boolean z10) {
        synchronized (this.f16498h) {
            this.f16497g = z10;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean k() {
        boolean z10;
        synchronized (this.f16498h) {
            z10 = this.f16497g;
        }
        return z10;
    }

    private boolean l() {
        try {
            lw.b(a(), "bindService " + System.currentTimeMillis());
            e();
            Intent intent = new Intent(b());
            String strC = c();
            intent.setPackage(strC);
            if (!s.b(this.f16493b) && com.huawei.openalliance.ad.ppskit.utils.n.a(strC)) {
                String strD = com.huawei.openalliance.ad.ppskit.utils.n.d(this.f16493b, strC);
                boolean zIsEmpty = TextUtils.isEmpty(strD);
                lw.b(a(), "is sign empty: %s", Boolean.valueOf(zIsEmpty));
                if (!zIsEmpty && !com.huawei.openalliance.ad.ppskit.constant.ga.a(this.f16493b, strC, strD)) {
                    return false;
                }
            }
            boolean zBindService = this.f16493b.bindService(intent, this.f16501l, 1);
            lw.b(a(), "bind service result: %s", Boolean.valueOf(zBindService));
            if (!zBindService) {
                a("bind service failed");
                a((String) null, "bind result false");
            }
            return zBindService;
        } catch (SecurityException e10) {
            lw.c(a(), "bindService SecurityException");
            a("bindService SecurityException");
            a(e10.getClass().getSimpleName(), e10.getMessage());
            return false;
        } catch (Exception e11) {
            lw.c(a(), "bindService ".concat(e11.getClass().getSimpleName()));
            a("bindService ".concat(e11.getClass().getSimpleName()));
            a(e11.getClass().getSimpleName(), e11.getMessage());
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized SERVICE m() {
        return this.f16496f;
    }

    public abstract SERVICE a(IBinder iBinder);

    public String a() {
        return "";
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void a(a aVar, long j) {
        lw.a(a(), "handleTask");
        aVar.a(this.f16494c);
        this.f16494c.a();
        IInterface iInterfaceM = m();
        if (iInterfaceM != null) {
            aVar.a(iInterfaceM);
            return;
        }
        if (this.j < 0) {
            this.j = com.huawei.openalliance.ad.ppskit.utils.ay.d();
        }
        this.f16499i.add(aVar);
        if (l() && g()) {
            a(j);
        }
    }

    public void a(final String str, final String str2) {
        if (i()) {
            final long jD = com.huawei.openalliance.ad.ppskit.utils.ay.d() - this.j;
            lw.a(a(), "aidl bind duration: %s msg: %s", Long.valueOf(jD), str2);
            com.huawei.openalliance.ad.ppskit.utils.r.f(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.la.3
                @Override // java.lang.Runnable
                public void run() {
                    la.this.f16500k.a(la.this.f16493b.getPackageName(), la.this.j(), jD, str, str2, -1);
                }
            });
            this.j = -1L;
        }
    }

    public abstract String b();

    public abstract String c();

    @Override // com.huawei.openalliance.ad.ppskit.ky.a
    public synchronized void d() {
        this.f16493b.unbindService(this.f16501l);
        this.f16496f = null;
    }

    public abstract void e();

    public abstract void f();

    public boolean g() {
        return false;
    }

    public abstract String h();

    public abstract boolean i();

    public abstract String j();
}
