package i7;

import com.google.android.gms.cast.ApplicationMetadata;
import com.google.android.gms.cast.internal.zza;
import com.google.android.gms.cast.internal.zzy;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.tasks.TaskCompletionSource;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class b0 extends o7.f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ c0 f24427a;

    public b0(c0 c0Var) {
        this.f24427a = c0Var;
    }

    @Override // o7.g
    public final void E0(final String str, final String str2) {
        c0.F.a("Receive (type=text, ns=%s) %s", str, str2);
        c0.k(this.f24427a).post(new Runnable() { // from class: i7.a0
            @Override // java.lang.Runnable
            public final void run() {
                a.d dVar;
                b0 b0Var = this.f24424a;
                String str3 = str;
                String str4 = str2;
                synchronized (b0Var.f24427a.B) {
                    dVar = (a.d) b0Var.f24427a.B.get(str3);
                }
                if (dVar != null) {
                    dVar.a(str4);
                } else {
                    c0.F.a("Discarded message for unknown namespace '%s'", str3);
                }
            }
        });
    }

    @Override // o7.g
    public final void F0() {
        c0.F.a("Deprecated callback: \"onStatusReceived\"", new Object[0]);
    }

    @Override // o7.g
    public final void I0(long j) {
        c0.d(this.f24427a, j, 0);
    }

    @Override // o7.g
    public final void K(int i10) {
        this.f24427a.i(i10);
    }

    @Override // o7.g
    public final void L0(ApplicationMetadata applicationMetadata, String str, String str2, boolean z10) {
        c0 c0Var = this.f24427a;
        c0Var.f24437s = applicationMetadata;
        c0Var.f24438t = str;
        o7.b0 b0Var = new o7.b0(new Status(0, null), applicationMetadata, str, str2, z10);
        synchronized (c0Var.f24435q) {
            try {
                TaskCompletionSource<a.InterfaceC0246a> taskCompletionSource = c0Var.f24432n;
                if (taskCompletionSource != null) {
                    taskCompletionSource.setResult(b0Var);
                }
                c0Var.f24432n = null;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // o7.g
    public final void R0(final zza zzaVar) {
        c0.k(this.f24427a).post(new Runnable() { // from class: i7.z
            @Override // java.lang.Runnable
            public final void run() {
                boolean z10;
                c0 c0Var = this.f24479a.f24427a;
                o7.b bVar = c0.F;
                String str = zzaVar.f10630a;
                if (o7.a.d(str, c0Var.f24438t)) {
                    z10 = false;
                } else {
                    c0Var.f24438t = str;
                    z10 = true;
                }
                c0.F.a("hasChanged=%b, mFirstApplicationStatusUpdate=%b", Boolean.valueOf(z10), Boolean.valueOf(c0Var.f24431m));
                j7.e0 e0Var = c0Var.C;
                if (e0Var != null && (z10 || c0Var.f24431m)) {
                    e0Var.d();
                }
                c0Var.f24431m = false;
            }
        });
    }

    @Override // o7.g
    public final void S(final int i10) {
        c0.k(this.f24427a).post(new Runnable() { // from class: i7.x
            @Override // java.lang.Runnable
            public final void run() {
                b0 b0Var = this.f24475a;
                int i11 = i10;
                if (i11 != 0) {
                    c0 c0Var = b0Var.f24427a;
                    c0Var.E = 1;
                    synchronized (c0Var.D) {
                        try {
                            Iterator<w0> it = b0Var.f24427a.D.iterator();
                            while (it.hasNext()) {
                                it.next().b(i11);
                            }
                        } catch (Throwable th2) {
                            throw th2;
                        }
                    }
                    b0Var.f24427a.h();
                    return;
                }
                c0 c0Var2 = b0Var.f24427a;
                c0Var2.E = 2;
                c0Var2.f24430l = true;
                c0Var2.f24431m = true;
                synchronized (c0Var2.D) {
                    try {
                        Iterator<w0> it2 = b0Var.f24427a.D.iterator();
                        while (it2.hasNext()) {
                            it2.next().a();
                        }
                    } catch (Throwable th3) {
                        throw th3;
                    }
                }
            }
        });
    }

    @Override // o7.g
    public final void a(final int i10) {
        c0 c0Var = this.f24427a;
        c0.e(c0Var, i10);
        if (c0Var.C != null) {
            c0.k(c0Var).post(new Runnable() { // from class: i7.w
                @Override // java.lang.Runnable
                public final void run() {
                    this.f24473a.f24427a.C.b(i10);
                }
            });
        }
    }

    @Override // o7.g
    public final void c(int i10) {
        c0.e(this.f24427a, i10);
    }

    @Override // o7.g
    public final void d1(int i10) {
        c0.k(this.f24427a).post(new com.google.android.material.datepicker.f(i10, 1, this));
    }

    @Override // o7.g
    public final void e0(zzy zzyVar) {
        c0.k(this.f24427a).post(new ha.c0(1, this, zzyVar));
    }

    @Override // o7.g
    public final void k1(int i10, long j) {
        c0.d(this.f24427a, j, i10);
    }

    @Override // o7.g
    public final void n1(String str, byte[] bArr) {
        c0.F.a("IGNORING: Receive (type=binary, ns=%s) <%d bytes>", str, Integer.valueOf(bArr.length));
    }

    @Override // o7.g
    public final void o(final int i10) {
        c0.k(this.f24427a).post(new Runnable() { // from class: i7.y
            @Override // java.lang.Runnable
            public final void run() {
                b0 b0Var = this.f24477a;
                int i11 = i10;
                c0 c0Var = b0Var.f24427a;
                c0Var.f24440w = -1;
                c0Var.f24441x = -1;
                c0Var.f24437s = null;
                c0Var.f24438t = null;
                c0Var.u = 0.0d;
                c0Var.j();
                c0Var.f24439v = false;
                c0Var.f24442y = null;
                c0 c0Var2 = b0Var.f24427a;
                c0Var2.E = 1;
                synchronized (c0Var2.D) {
                    try {
                        Iterator<w0> it = b0Var.f24427a.D.iterator();
                        while (it.hasNext()) {
                            it.next().d(i11);
                        }
                    } catch (Throwable th2) {
                        throw th2;
                    }
                }
                b0Var.f24427a.h();
                c0 c0Var3 = b0Var.f24427a;
                c0Var3.f(c0Var3.j);
            }
        });
    }

    @Override // o7.g
    public final void r(int i10) {
        c0.e(this.f24427a, i10);
    }
}
