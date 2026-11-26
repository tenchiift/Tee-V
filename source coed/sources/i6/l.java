package i6;

import c7.b0;
import com.google.android.exoplayer2.Format;
import d7.j0;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class l extends e {
    public final f j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public f.a f24408k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f24409l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public volatile boolean f24410m;

    public l(c7.i iVar, c7.l lVar, Format format, int i10, Object obj, f fVar) {
        super(iVar, lVar, 2, format, i10, obj, -9223372036854775807L, -9223372036854775807L);
        this.j = fVar;
    }

    @Override // c7.x.d
    public final void a() throws IOException {
        if (this.f24409l == 0) {
            ((d) this.j).c(this.f24408k, -9223372036854775807L, -9223372036854775807L);
        }
        try {
            c7.l lVarB = this.f24365b.b(this.f24409l);
            b0 b0Var = this.f24372i;
            l5.e eVar = new l5.e(b0Var, lVarB.f5418e, b0Var.m(lVarB));
            while (!this.f24410m) {
                try {
                    int i10 = ((d) this.j).f24349a.i(eVar, d.j);
                    boolean z10 = false;
                    d7.a.d(i10 != 1);
                    if (i10 == 0) {
                        z10 = true;
                    }
                    if (!z10) {
                        break;
                    }
                } catch (Throwable th2) {
                    this.f24409l = eVar.f27330d - this.f24365b.f5418e;
                    throw th2;
                }
            }
            this.f24409l = eVar.f27330d - this.f24365b.f5418e;
            j0.h(this.f24372i);
        } catch (Throwable th3) {
            j0.h(this.f24372i);
            throw th3;
        }
    }

    @Override // c7.x.d
    public final void b() {
        this.f24410m = true;
    }
}
