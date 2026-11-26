package ad;

import android.os.Handler;
import android.os.Looper;
import ed.r;
import java.util.concurrent.CancellationException;
import kotlin.jvm.internal.l;
import zc.f2;
import zc.i;
import zc.j1;
import zc.r0;
import zc.s0;
import zc.u1;

/* JADX INFO: loaded from: classes3.dex */
public final class f extends g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Handler f538a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f539b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final f f540c;

    public f(Handler handler, boolean z10) {
        this.f538a = handler;
        this.f539b = z10;
        this.f540c = z10 ? this : new f(handler, true);
    }

    @Override // zc.l0
    public final void D(long j, i iVar) {
        d dVar = new d(iVar, this);
        if (j > 4611686018427387903L) {
            j = 4611686018427387903L;
        }
        if (this.f538a.postDelayed(dVar, j)) {
            iVar.u(new e(this, dVar));
        } else {
            U(iVar.f37511e, dVar);
        }
    }

    @Override // ad.g, zc.l0
    public final s0 F(long j, final f2 f2Var, gc.f fVar) {
        if (j > 4611686018427387903L) {
            j = 4611686018427387903L;
        }
        if (this.f538a.postDelayed(f2Var, j)) {
            return new s0() { // from class: ad.c
                @Override // zc.s0
                public final void d() {
                    this.f532a.f538a.removeCallbacks(f2Var);
                }
            };
        }
        U(fVar, f2Var);
        return u1.f37562a;
    }

    @Override // zc.y
    public final void P(gc.f fVar, Runnable runnable) {
        if (this.f538a.post(runnable)) {
            return;
        }
        U(fVar, runnable);
    }

    @Override // zc.y
    public final boolean R() {
        return (this.f539b && l.a(Looper.myLooper(), this.f538a.getLooper())) ? false : true;
    }

    @Override // ad.g
    public final g T() {
        return this.f540c;
    }

    public final void U(gc.f fVar, Runnable runnable) {
        CancellationException cancellationException = new CancellationException("The task was rejected, the handler underlying the dispatcher '" + this + "' was closed");
        j1 j1Var = (j1) fVar.get(j1.a.f37523a);
        if (j1Var != null) {
            j1Var.a(cancellationException);
        }
        r0.f37555b.P(fVar, runnable);
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof f)) {
            return false;
        }
        f fVar = (f) obj;
        return fVar.f538a == this.f538a && fVar.f539b == this.f539b;
    }

    public final int hashCode() {
        return System.identityHashCode(this.f538a) ^ (this.f539b ? 1231 : 1237);
    }

    @Override // ad.g, zc.y
    public final String toString() {
        g gVarT;
        String str;
        gd.c cVar = r0.f37554a;
        g gVar = r.f22573a;
        if (this == gVar) {
            str = "Dispatchers.Main";
        } else {
            try {
                gVarT = gVar.T();
            } catch (UnsupportedOperationException unused) {
                gVarT = null;
            }
            str = this == gVarT ? "Dispatchers.Main.immediate" : null;
        }
        if (str != null) {
            return str;
        }
        String string = this.f538a.toString();
        return this.f539b ? a9.a.d(string, ".immediate") : string;
    }
}
