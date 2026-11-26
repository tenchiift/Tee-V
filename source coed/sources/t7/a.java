package t7;

import android.accounts.Account;
import android.content.Context;
import android.os.Bundle;
import android.os.DeadObjectException;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Looper;
import android.os.RemoteException;
import android.util.Log;
import com.google.android.gms.common.ConnectionResult;
import com.google.android.gms.common.Feature;
import com.google.android.gms.common.api.Scope;
import com.google.android.gms.common.internal.GetServiceRequest;
import com.google.android.gms.common.internal.zzj;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.util.ArrayList;
import java.util.Set;
import java.util.concurrent.atomic.AtomicInteger;
import javax.annotation.concurrent.GuardedBy;

/* JADX INFO: loaded from: classes.dex */
public abstract class a<T extends IInterface> {

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final Feature[] f34293x = new Feature[0];

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public volatile String f34294a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public s0 f34295b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Context f34296c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Looper f34297d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final t7.d f34298e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final d0 f34299f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Object f34300g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f34301h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    @GuardedBy("mServiceBrokerLock")
    public e f34302i;
    public c j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    @GuardedBy("mLock")
    public T f34303k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ArrayList<e0<?>> f34304l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    @GuardedBy("mLock")
    public g0 f34305m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    @GuardedBy("mLock")
    public int f34306n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final InterfaceC0363a f34307o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final b f34308p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final int f34309q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final String f34310r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public volatile String f34311s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public ConnectionResult f34312t;
    public boolean u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public volatile zzj f34313v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public final AtomicInteger f34314w;

    /* JADX INFO: renamed from: t7.a$a, reason: collision with other inner class name */
    public interface InterfaceC0363a {
    }

    public interface b {
    }

    public interface c {
        void a(ConnectionResult connectionResult);
    }

    public class d implements c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ m8.a f34315a;

        public d(m8.a aVar) {
            this.f34315a = aVar;
        }

        @Override // t7.a.c
        public final void a(ConnectionResult connectionResult) {
            int i10 = connectionResult.f10645b;
            m8.a aVar = this.f34315a;
            if (i10 == 0) {
                aVar.j(null, aVar.f34331y);
                return;
            }
            b bVar = aVar.f34308p;
            if (bVar != null) {
                ((q) bVar).f34373a.e1(connectionResult);
            }
        }
    }

    public a(Context context, Looper looper, q0 q0Var, int i10, p pVar, q qVar, String str) {
        Object obj = q7.c.f31438c;
        this.f34294a = null;
        this.f34300g = new Object();
        this.f34301h = new Object();
        this.f34304l = new ArrayList<>();
        this.f34306n = 1;
        this.f34312t = null;
        this.u = false;
        this.f34313v = null;
        this.f34314w = new AtomicInteger(0);
        g.g(context, "Context must not be null");
        this.f34296c = context;
        g.g(looper, "Looper must not be null");
        this.f34297d = looper;
        g.g(q0Var, "Supervisor must not be null");
        this.f34298e = q0Var;
        this.f34299f = new d0(this, looper);
        this.f34309q = i10;
        this.f34307o = pVar;
        this.f34308p = qVar;
        this.f34310r = str;
    }

    public static /* bridge */ /* synthetic */ void C(a aVar) {
        int i10;
        int i11;
        synchronized (aVar.f34300g) {
            i10 = aVar.f34306n;
        }
        if (i10 == 3) {
            aVar.u = true;
            i11 = 5;
        } else {
            i11 = 4;
        }
        d0 d0Var = aVar.f34299f;
        d0Var.sendMessage(d0Var.obtainMessage(i11, aVar.f34314w.get(), 16));
    }

    public static /* bridge */ /* synthetic */ boolean D(a aVar, int i10, int i11, IInterface iInterface) {
        synchronized (aVar.f34300g) {
            try {
                if (aVar.f34306n != i10) {
                    return false;
                }
                aVar.E(i11, iInterface);
                return true;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void A(int i10, IBinder iBinder, Bundle bundle, int i11) {
        h0 h0Var = new h0(this, i10, iBinder, bundle);
        d0 d0Var = this.f34299f;
        d0Var.sendMessage(d0Var.obtainMessage(1, i11, -1, h0Var));
    }

    public boolean B() {
        return this instanceof o7.a0;
    }

    public final void E(int i10, T t10) {
        s0 s0Var;
        if ((i10 == 4) != (t10 != null)) {
            throw new IllegalArgumentException();
        }
        synchronized (this.f34300g) {
            try {
                this.f34306n = i10;
                this.f34303k = t10;
                if (i10 == 1) {
                    g0 g0Var = this.f34305m;
                    if (g0Var != null) {
                        t7.d dVar = this.f34298e;
                        String str = this.f34295b.f34383a;
                        g.f(str);
                        this.f34295b.getClass();
                        if (this.f34310r == null) {
                            this.f34296c.getClass();
                        }
                        dVar.b(str, g0Var, this.f34295b.f34384b);
                        this.f34305m = null;
                    }
                } else if (i10 == 2 || i10 == 3) {
                    g0 g0Var2 = this.f34305m;
                    if (g0Var2 != null && (s0Var = this.f34295b) != null) {
                        String str2 = s0Var.f34383a;
                        StringBuilder sb2 = new StringBuilder(String.valueOf(str2).length() + 70 + aw.gJ.length());
                        sb2.append("Calling connect() while still connected, missing disconnect() for ");
                        sb2.append(str2);
                        sb2.append(" on com.google.android.gms");
                        Log.e("GmsClient", sb2.toString());
                        t7.d dVar2 = this.f34298e;
                        String str3 = this.f34295b.f34383a;
                        g.f(str3);
                        this.f34295b.getClass();
                        if (this.f34310r == null) {
                            this.f34296c.getClass();
                        }
                        dVar2.b(str3, g0Var2, this.f34295b.f34384b);
                        this.f34314w.incrementAndGet();
                    }
                    g0 g0Var3 = new g0(this, this.f34314w.get());
                    this.f34305m = g0Var3;
                    String strX = x();
                    boolean zY = y();
                    this.f34295b = new s0(strX, zY);
                    if (zY && n() < 17895000) {
                        String strValueOf = String.valueOf(this.f34295b.f34383a);
                        throw new IllegalStateException(strValueOf.length() != 0 ? "Internal Error, the minimum apk version of this BaseGmsClient is too low to support dynamic lookup. Start service action: ".concat(strValueOf) : new String("Internal Error, the minimum apk version of this BaseGmsClient is too low to support dynamic lookup. Start service action: "));
                    }
                    t7.d dVar3 = this.f34298e;
                    String str4 = this.f34295b.f34383a;
                    g.f(str4);
                    this.f34295b.getClass();
                    String name = this.f34310r;
                    if (name == null) {
                        name = this.f34296c.getClass().getName();
                    }
                    if (!dVar3.c(new n0(str4, this.f34295b.f34384b), g0Var3, name, null)) {
                        String str5 = this.f34295b.f34383a;
                        StringBuilder sb3 = new StringBuilder(String.valueOf(str5).length() + 34 + aw.gJ.length());
                        sb3.append("unable to connect to service: ");
                        sb3.append(str5);
                        sb3.append(" on com.google.android.gms");
                        Log.w("GmsClient", sb3.toString());
                        int i11 = this.f34314w.get();
                        d0 d0Var = this.f34299f;
                        d0Var.sendMessage(d0Var.obtainMessage(7, i11, -1, new i0(this, 16)));
                    }
                } else if (i10 == 4) {
                    g.f(t10);
                    System.currentTimeMillis();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final void a(String str) {
        this.f34294a = str;
        l();
    }

    public final void b(c cVar) {
        this.j = cVar;
        E(2, null);
    }

    public final boolean c() {
        boolean z10;
        synchronized (this.f34300g) {
            int i10 = this.f34306n;
            z10 = true;
            if (i10 != 2 && i10 != 3) {
                z10 = false;
            }
        }
        return z10;
    }

    public final String d() {
        if (!m() || this.f34295b == null) {
            throw new RuntimeException("Failed to connect when checking package");
        }
        return aw.gJ;
    }

    public final boolean e() {
        return true;
    }

    public boolean f() {
        return false;
    }

    public final void j(com.google.android.gms.common.internal.b bVar, Set<Scope> set) {
        Bundle bundleU = u();
        GetServiceRequest getServiceRequest = new GetServiceRequest(this.f34309q, this.f34311s);
        getServiceRequest.f10818d = this.f34296c.getPackageName();
        getServiceRequest.f10821g = bundleU;
        if (set != null) {
            getServiceRequest.f10820f = (Scope[]) set.toArray(new Scope[set.size()]);
        }
        if (f()) {
            Account accountR = r();
            if (accountR == null) {
                accountR = new Account("<<default account>>", "com.google");
            }
            getServiceRequest.f10822h = accountR;
            if (bVar != null) {
                getServiceRequest.f10819e = bVar.asBinder();
            }
        }
        getServiceRequest.f10823i = f34293x;
        getServiceRequest.j = s();
        if (B()) {
            getServiceRequest.f10826m = true;
        }
        try {
            synchronized (this.f34301h) {
                try {
                    e eVar = this.f34302i;
                    if (eVar != null) {
                        eVar.X0(new f0(this, this.f34314w.get()), getServiceRequest);
                    } else {
                        Log.w("GmsClient", "mServiceBroker is null, client disconnected");
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        } catch (DeadObjectException e10) {
            Log.w("GmsClient", "IGmsServiceBroker.getService failed", e10);
            d0 d0Var = this.f34299f;
            d0Var.sendMessage(d0Var.obtainMessage(6, this.f34314w.get(), 3));
        } catch (RemoteException e11) {
            e = e11;
            Log.w("GmsClient", "IGmsServiceBroker.getService failed", e);
            A(8, null, null, this.f34314w.get());
        } catch (SecurityException e12) {
            throw e12;
        } catch (RuntimeException e13) {
            e = e13;
            Log.w("GmsClient", "IGmsServiceBroker.getService failed", e);
            A(8, null, null, this.f34314w.get());
        }
    }

    public final void k(com.google.android.gms.common.api.internal.z zVar) {
        ((com.google.android.gms.common.api.internal.a0) zVar.f10801a).f10691m.f10724m.post(new com.google.android.gms.common.api.internal.y(zVar));
    }

    public void l() {
        this.f34314w.incrementAndGet();
        synchronized (this.f34304l) {
            try {
                int size = this.f34304l.size();
                for (int i10 = 0; i10 < size; i10++) {
                    this.f34304l.get(i10).b();
                }
                this.f34304l.clear();
            } catch (Throwable th2) {
                throw th2;
            }
        }
        synchronized (this.f34301h) {
            this.f34302i = null;
        }
        E(1, null);
    }

    public final boolean m() {
        boolean z10;
        synchronized (this.f34300g) {
            z10 = this.f34306n == 4;
        }
        return z10;
    }

    public int n() {
        return q7.d.f31440a;
    }

    public final Feature[] o() {
        zzj zzjVar = this.f34313v;
        if (zzjVar == null) {
            return null;
        }
        return zzjVar.f10860b;
    }

    public final String p() {
        return this.f34294a;
    }

    public abstract T q(IBinder iBinder);

    public Account r() {
        return null;
    }

    public Feature[] s() {
        return f34293x;
    }

    public Bundle t() {
        return null;
    }

    public Bundle u() {
        return new Bundle();
    }

    public final T v() throws DeadObjectException {
        T t10;
        synchronized (this.f34300g) {
            try {
                if (this.f34306n == 5) {
                    throw new DeadObjectException();
                }
                if (!m()) {
                    throw new IllegalStateException("Not connected. Call connect() and wait for onConnected() to be called.");
                }
                t10 = this.f34303k;
                g.g(t10, "Client is connected but service is null");
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return t10;
    }

    public abstract String w();

    public abstract String x();

    public boolean y() {
        return n() >= 211700000;
    }

    public void z(ConnectionResult connectionResult) {
        connectionResult.getClass();
        System.currentTimeMillis();
    }
}
