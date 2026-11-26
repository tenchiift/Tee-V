package com.huawei.openalliance.ad.ipc;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.IBinder;
import android.os.IInterface;
import android.text.TextUtils;
import com.huawei.hms.ads.cl;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.constant.cu;
import com.huawei.openalliance.ad.utils.bd;
import com.huawei.openalliance.ad.utils.w;
import java.util.ArrayList;
import java.util.Set;
import java.util.concurrent.CopyOnWriteArraySet;

/* JADX INFO: loaded from: classes3.dex */
public abstract class c<SERVICE extends IInterface> implements com.huawei.openalliance.ad.ipc.a.InterfaceC0144a {
    protected static final long Code = 3000;
    private static final String Z = "install_service_timeout_task";
    private SERVICE C;
    protected com.huawei.openalliance.ad.ipc.a I;
    protected Context V;
    private final String B = Z + hashCode();
    private boolean S = false;
    private final byte[] F = new byte[0];
    private Set<a> D = new CopyOnWriteArraySet();
    private ServiceConnection L = new ServiceConnection() { // from class: com.huawei.openalliance.ad.ipc.c.2
        /* JADX WARN: Multi-variable type inference failed */
        @Override // android.content.ServiceConnection
        public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            try {
                ex.Code(c.this.V(), "onServiceConnected comp name: %s pkgName: %s", componentName.getClassName(), componentName.getPackageName());
                if (!c.this.F().equalsIgnoreCase(componentName.getClassName())) {
                    c.this.Code("pps remote service name not match, disconnect service.");
                    c.this.Code((IInterface) null);
                    return;
                }
                bd.Code(c.this.B);
                ex.V(c.this.V(), "PPS remote service connected: %d", Long.valueOf(System.currentTimeMillis()));
                c.this.Code(c.this.Code(iBinder));
                c.this.Code(componentName);
                if (c.this.S() && c.this.D()) {
                    ex.I(c.this.V(), "request is already timeout");
                    return;
                }
                IInterface iInterfaceA = c.this.a();
                if (iInterfaceA != null) {
                    ArrayList arrayList = new ArrayList(c.this.D);
                    c.this.D.clear();
                    int size = arrayList.size();
                    int i10 = 0;
                    while (i10 < size) {
                        Object obj = arrayList.get(i10);
                        i10++;
                        ((a) obj).Code(iInterfaceA);
                    }
                }
            } catch (Throwable th2) {
                ex.I(c.this.V(), "BaseASM Service, service error: %s", th2.getClass().getSimpleName());
            }
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName componentName) {
            ex.V(c.this.V(), "PPS remote service disconnected");
            c.this.Code((IInterface) null);
            c.this.C();
        }
    };

    public static abstract class a<SERVICE extends IInterface> {
        private com.huawei.openalliance.ad.ipc.a Code;

        public abstract void Code(SERVICE service);

        public void Code(com.huawei.openalliance.ad.ipc.a aVar) {
            this.Code = aVar;
        }

        public abstract void Code(String str);

        public void finalize() throws Throwable {
            super.finalize();
            com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.openalliance.ad.ipc.c.a.1
                @Override // java.lang.Runnable
                public void run() {
                    if (a.this.Code == null || w.B(a.this.Code.Code())) {
                        return;
                    }
                    a.this.Code.I();
                }
            });
        }
    }

    public c(Context context) {
        this.V = context.getApplicationContext();
        this.I = new com.huawei.openalliance.ad.ipc.a(context, V(), this);
    }

    private void Code(long j) {
        bd.Code(this.B);
        Code(false);
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.ipc.c.1
            @Override // java.lang.Runnable
            public void run() {
                ex.V(c.this.V(), "bind timeout " + System.currentTimeMillis());
                c.this.Code(true);
                c.this.Code("service bind timeout");
            }
        }, this.B, j);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void Code(SERVICE service) {
        this.C = service;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(String str) {
        try {
            ArrayList arrayList = new ArrayList(this.D);
            this.D.clear();
            int size = arrayList.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayList.get(i10);
                i10++;
                ((a) obj).Code(str);
            }
        } catch (Throwable th2) {
            try {
                ex.I(V(), "notifyServiceCallFail " + th2.getClass().getSimpleName());
            } finally {
                this.D.clear();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(boolean z10) {
        synchronized (this.F) {
            this.S = z10;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean D() {
        boolean z10;
        synchronized (this.F) {
            z10 = this.S;
        }
        return z10;
    }

    private boolean L() {
        try {
            ex.V(V(), "bindService " + System.currentTimeMillis());
            B();
            Intent intent = new Intent(I());
            String strZ = Z();
            ex.V(V(), "bind service pkg: " + strZ);
            intent.setPackage(strZ);
            if (!cl.B(this.V) && com.huawei.openalliance.ad.utils.f.Code(strZ)) {
                String strB = com.huawei.openalliance.ad.utils.f.B(this.V, strZ);
                boolean zIsEmpty = TextUtils.isEmpty(strB);
                ex.V(V(), "is sign empty: %s", Boolean.valueOf(zIsEmpty));
                if (!zIsEmpty && !cu.Code(this.V, strZ, strB)) {
                    return false;
                }
            }
            boolean zBindService = this.V.bindService(intent, this.L, 1);
            ex.V(V(), "bind service result: %s", Boolean.valueOf(zBindService));
            if (!zBindService) {
                Code("bind service failed");
            }
            return zBindService;
        } catch (SecurityException unused) {
            ex.I(V(), "bindService SecurityException");
            Code("bindService SecurityException");
            return false;
        } catch (Exception e10) {
            ex.I(V(), "bindService ".concat(e10.getClass().getSimpleName()));
            Code("bindService ".concat(e10.getClass().getSimpleName()));
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized SERVICE a() {
        return this.C;
    }

    public abstract void B();

    public void C() {
    }

    public abstract SERVICE Code(IBinder iBinder);

    @Override // com.huawei.openalliance.ad.ipc.a.InterfaceC0144a
    public synchronized void Code() {
        this.V.unbindService(this.L);
        this.C = null;
    }

    public abstract void Code(ComponentName componentName);

    /* JADX WARN: Multi-variable type inference failed */
    public void Code(a aVar, long j) {
        ex.Code(V(), "handleTask");
        aVar.Code(this.I);
        this.I.V();
        IInterface iInterfaceA = a();
        if (iInterfaceA != null) {
            aVar.Code(iInterfaceA);
            return;
        }
        this.D.add(aVar);
        if (L() && S()) {
            Code(j);
        }
    }

    public abstract String F();

    public abstract String I();

    public boolean S() {
        return false;
    }

    public String V() {
        return "";
    }

    public abstract String Z();
}
