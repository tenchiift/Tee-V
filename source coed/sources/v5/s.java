package v5;

import com.google.android.exoplayer2.Format;
import d7.g0;
import d7.j0;

/* JADX INFO: loaded from: classes.dex */
public final class s implements x {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Format f35297a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public g0 f35298b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public l5.w f35299c;

    public s(String str) {
        Format.b bVar = new Format.b();
        bVar.f9448k = str;
        this.f35297a = new Format(bVar);
    }

    @Override // v5.x
    public final void a(g0 g0Var, l5.j jVar, d0.c cVar) {
        this.f35298b = g0Var;
        cVar.a();
        cVar.b();
        l5.w wVarB = jVar.b(cVar.f35086d, 5);
        this.f35299c = wVarB;
        wVarB.b(this.f35297a);
    }

    @Override // v5.x
    public final void c(d7.x xVar) {
        long jC;
        d7.a.e(this.f35298b);
        int i10 = j0.f21513a;
        g0 g0Var = this.f35298b;
        synchronized (g0Var) {
            try {
                long j = g0Var.f21503c;
                jC = j != -9223372036854775807L ? j + g0Var.f21502b : g0Var.c();
            } catch (Throwable th2) {
                throw th2;
            }
        }
        long jD = this.f35298b.d();
        if (jC == -9223372036854775807L || jD == -9223372036854775807L) {
            return;
        }
        Format format = this.f35297a;
        if (jD != format.f9429p) {
            Format.b bVarA = format.a();
            bVarA.f9452o = jD;
            Format format2 = new Format(bVarA);
            this.f35297a = format2;
            this.f35299c.b(format2);
        }
        int iA = xVar.a();
        this.f35299c.a(iA, xVar);
        this.f35299c.d(jC, 1, iA, 0, null);
    }
}
