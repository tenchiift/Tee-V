package o7;

import androidx.work.ListenableWorker;
import androidx.work.impl.workers.ConstraintTrackingWorker;
import com.google.android.gms.cast.internal.zza;

/* JADX INFO: loaded from: classes.dex */
public final class d0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f29681a = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f29682b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f29683c;

    public d0(ConstraintTrackingWorker constraintTrackingWorker, t9.a aVar) {
        this.f29683c = constraintTrackingWorker;
        this.f29682b = aVar;
    }

    public d0(g0 g0Var, zza zzaVar) {
        this.f29682b = g0Var;
        this.f29683c = zzaVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        boolean z10;
        switch (this.f29681a) {
            case 0:
                g0 g0Var = (g0) this.f29682b;
                zza zzaVar = (zza) this.f29683c;
                b bVar = g0.T;
                String str = zzaVar.f10630a;
                if (a.d(str, g0Var.H)) {
                    z10 = false;
                } else {
                    g0Var.H = str;
                    z10 = true;
                }
                g0.T.a("hasChanged=%b, mFirstApplicationStatusUpdate=%b", Boolean.valueOf(z10), Boolean.valueOf(g0Var.J));
                j7.e0 e0Var = g0Var.C;
                if (e0Var != null && (z10 || g0Var.J)) {
                    e0Var.d();
                }
                g0Var.J = false;
                return;
            default:
                synchronized (((ConstraintTrackingWorker) this.f29683c).f4321b) {
                    if (((ConstraintTrackingWorker) this.f29683c).f4322c) {
                        ((ConstraintTrackingWorker) this.f29683c).f4323d.i(new ListenableWorker.a.b());
                    } else {
                        ((ConstraintTrackingWorker) this.f29683c).f4323d.k((t9.a) this.f29682b);
                    }
                    break;
                }
                return;
        }
    }
}
