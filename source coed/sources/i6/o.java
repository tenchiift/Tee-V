package i6;

import c7.b0;
import com.google.android.exoplayer2.Format;
import com.huawei.hms.framework.common.NetworkUtil;
import d7.j0;
import g6.z;
import java.io.IOException;
import l5.w;

/* JADX INFO: loaded from: classes.dex */
public final class o extends a {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f24412o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final Format f24413p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public long f24414q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f24415r;

    public o(c7.i iVar, c7.l lVar, Format format, int i10, Object obj, long j, long j10, long j11, int i11, Format format2) {
        super(iVar, lVar, format, i10, obj, j, j10, -9223372036854775807L, -9223372036854775807L, j11);
        this.f24412o = i11;
        this.f24413p = format2;
    }

    @Override // c7.x.d
    public final void a() throws IOException {
        b0 b0Var = this.f24372i;
        c cVar = this.f24342m;
        d7.a.e(cVar);
        for (z zVar : cVar.f24348b) {
            if (zVar.G != 0) {
                zVar.G = 0L;
                zVar.A = true;
            }
        }
        w wVarA = cVar.a(this.f24412o);
        wVarA.b(this.f24413p);
        try {
            long jM = b0Var.m(this.f24365b.b(this.f24414q));
            if (jM != -1) {
                jM += this.f24414q;
            }
            l5.e eVar = new l5.e(this.f24372i, this.f24414q, jM);
            for (int iE = 0; iE != -1; iE = wVarA.e(eVar, NetworkUtil.UNAVAILABLE, true)) {
                this.f24414q += (long) iE;
            }
            wVarA.d(this.f24370g, 1, (int) this.f24414q, 0, null);
            j0.h(b0Var);
            this.f24415r = true;
        } catch (Throwable th2) {
            j0.h(b0Var);
            throw th2;
        }
    }

    @Override // c7.x.d
    public final void b() {
    }

    @Override // i6.m
    public final boolean d() {
        return this.f24415r;
    }
}
