package fa;

import com.google.android.gms.cast.ApplicationMetadata;
import com.google.android.gms.cast.internal.zzy;
import com.google.android.gms.cast.zzar;
import j7.e0;
import o7.g0;

/* JADX INFO: loaded from: classes.dex */
public final class b implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f22786a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f22787b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f22788c;

    public b(c cVar, f fVar) {
        this.f22788c = cVar;
        this.f22787b = fVar;
    }

    public b(g0 g0Var, zzy zzyVar) {
        this.f22787b = g0Var;
        this.f22788c = zzyVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        boolean z10;
        boolean z11;
        boolean z12;
        switch (this.f22786a) {
            case 0:
                synchronized (((c) this.f22788c).f22791c) {
                    ((c) this.f22788c).f22789a.onFailure(((f) this.f22787b).a());
                    break;
                }
                return;
            default:
                g0 g0Var = (g0) this.f22787b;
                zzy zzyVar = (zzy) this.f22788c;
                o7.b bVar = g0.T;
                ApplicationMetadata applicationMetadata = zzyVar.f10634d;
                zzar zzarVar = zzyVar.f10636f;
                ApplicationMetadata applicationMetadata2 = g0Var.A;
                e0 e0Var = g0Var.C;
                if (!o7.a.d(applicationMetadata, applicationMetadata2)) {
                    g0Var.A = applicationMetadata;
                    e0Var.c(applicationMetadata);
                }
                double d10 = zzyVar.f10631a;
                if (Double.isNaN(d10) || Math.abs(d10 - g0Var.L) <= 1.0E-7d) {
                    z10 = false;
                } else {
                    g0Var.L = d10;
                    z10 = true;
                }
                boolean z13 = zzyVar.f10632b;
                if (z13 != g0Var.I) {
                    g0Var.I = z13;
                    z10 = true;
                }
                Double.isNaN(zzyVar.f10637g);
                o7.b bVar2 = g0.T;
                bVar2.a("hasVolumeChanged=%b, mFirstDeviceStatusUpdate=%b", Boolean.valueOf(z10), Boolean.valueOf(g0Var.K));
                if (e0Var != null && (z10 || g0Var.K)) {
                    e0Var.f();
                }
                int i10 = zzyVar.f10633c;
                if (i10 != g0Var.N) {
                    g0Var.N = i10;
                    z11 = true;
                } else {
                    z11 = false;
                }
                bVar2.a("hasActiveInputChanged=%b, mFirstDeviceStatusUpdate=%b", Boolean.valueOf(z11), Boolean.valueOf(g0Var.K));
                if (e0Var != null && (z11 || g0Var.K)) {
                    e0Var.a(g0Var.N);
                }
                int i11 = zzyVar.f10635e;
                if (i11 != g0Var.O) {
                    g0Var.O = i11;
                    z12 = true;
                } else {
                    z12 = false;
                }
                bVar2.a("hasStandbyStateChanged=%b, mFirstDeviceStatusUpdate=%b", Boolean.valueOf(z12), Boolean.valueOf(g0Var.K));
                if (e0Var != null && (z12 || g0Var.K)) {
                    e0Var.e(g0Var.O);
                }
                if (!o7.a.d(g0Var.M, zzarVar)) {
                    g0Var.M = zzarVar;
                }
                g0Var.K = false;
                return;
        }
    }
}
