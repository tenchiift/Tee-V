package o7;

import com.google.android.gms.cast.ApplicationMetadata;
import com.google.android.gms.cast.internal.zza;
import com.google.android.gms.cast.internal.zzy;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: loaded from: classes.dex */
public final class f0 extends f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final AtomicReference<g0> f29687a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final com.google.android.gms.internal.cast.i0 f29688b;

    public f0(g0 g0Var) {
        this.f29687a = new AtomicReference<>(g0Var);
        this.f29688b = new com.google.android.gms.internal.cast.i0(g0Var.f34297d);
    }

    @Override // o7.g
    public final void E0(String str, String str2) {
        g0 g0Var = this.f29687a.get();
        if (g0Var == null) {
            return;
        }
        g0.T.a("Receive (type=text, ns=%s) %s", str, str2);
        this.f29688b.post(new e0(g0Var, str, str2));
    }

    @Override // o7.g
    public final void F0() {
        g0.T.a("Deprecated callback: \"onStatusreceived\"", new Object[0]);
    }

    @Override // o7.g
    public final void I0(long j) {
        g0 g0Var = this.f29687a.get();
        if (g0Var == null) {
            return;
        }
        g0.F(g0Var, j, 0);
    }

    @Override // o7.g
    public final void K(int i10) {
        if (this.f29687a.get() == null) {
            return;
        }
        synchronized (g0.U) {
        }
    }

    @Override // o7.g
    public final void L0(ApplicationMetadata applicationMetadata, String str, String str2, boolean z10) {
        g0 g0Var = this.f29687a.get();
        if (g0Var == null) {
            return;
        }
        g0Var.A = applicationMetadata;
        g0Var.P = applicationMetadata.f10356a;
        g0Var.Q = str2;
        g0Var.H = str;
        synchronized (g0.U) {
        }
    }

    @Override // o7.g
    public final void R0(zza zzaVar) {
        g0 g0Var = this.f29687a.get();
        if (g0Var == null) {
            return;
        }
        g0.T.a("onApplicationStatusChanged", new Object[0]);
        this.f29688b.post(new d0(g0Var, zzaVar));
    }

    @Override // o7.g
    public final void S(int i10) {
    }

    @Override // o7.g
    public final void a(int i10) {
        g0 g0Var = this.f29687a.get();
        if (g0Var == null) {
            return;
        }
        g0Var.P = null;
        g0Var.Q = null;
        synchronized (g0.V) {
        }
        if (g0Var.C != null) {
            this.f29688b.post(new c0(g0Var, i10));
        }
    }

    @Override // o7.g
    public final void c(int i10) {
        if (this.f29687a.get() == null) {
            return;
        }
        synchronized (g0.V) {
        }
    }

    @Override // o7.g
    public final void d1(int i10) {
    }

    @Override // o7.g
    public final void e0(zzy zzyVar) {
        g0 g0Var = this.f29687a.get();
        if (g0Var == null) {
            return;
        }
        g0.T.a("onDeviceStatusChanged", new Object[0]);
        this.f29688b.post(new fa.b(g0Var, zzyVar));
    }

    @Override // o7.g
    public final void k1(int i10, long j) {
        g0 g0Var = this.f29687a.get();
        if (g0Var == null) {
            return;
        }
        g0.F(g0Var, j, i10);
    }

    @Override // o7.g
    public final void n1(String str, byte[] bArr) {
        if (this.f29687a.get() == null) {
            return;
        }
        g0.T.a("IGNORING: Receive (type=binary, ns=%s) <%d bytes>", str, Integer.valueOf(bArr.length));
    }

    @Override // o7.g
    public final void o(int i10) {
        g0 g0Var = null;
        g0 andSet = this.f29687a.getAndSet(null);
        if (andSet != null) {
            andSet.N = -1;
            andSet.O = -1;
            andSet.A = null;
            andSet.H = null;
            andSet.L = 0.0d;
            andSet.H();
            andSet.I = false;
            andSet.M = null;
            g0Var = andSet;
        }
        if (g0Var == null) {
            return;
        }
        g0.T.a("ICastDeviceControllerListener.onDisconnected: %d", Integer.valueOf(i10));
        if (i10 != 0) {
            t7.d0 d0Var = g0Var.f34299f;
            d0Var.sendMessage(d0Var.obtainMessage(6, g0Var.f34314w.get(), 2));
        }
    }

    @Override // o7.g
    public final void r(int i10) {
        if (this.f29687a.get() == null) {
            return;
        }
        synchronized (g0.V) {
        }
    }
}
