package studio.scillarium.ottnavigator;

import c5.d1;
import c5.f1;
import c5.g1;
import c5.q1;
import c5.t0;
import c5.u0;
import com.google.android.exoplayer2.metadata.Metadata;
import com.google.android.exoplayer2.source.TrackGroupArray;
import e7.q;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final class h implements g1.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ f f33614a;

    public h(f fVar) {
        this.f33614a = fVar;
    }

    @Override // e7.j
    public final /* synthetic */ void A(int i10, int i11) {
    }

    @Override // c5.g1.b
    public final /* synthetic */ void C(TrackGroupArray trackGroupArray, b7.g gVar) {
    }

    @Override // c5.g1.b
    public final /* synthetic */ void E(int i10) {
    }

    @Override // g5.b
    public final /* synthetic */ void F(g5.a aVar) {
    }

    @Override // c5.g1.b
    public final /* synthetic */ void H(d1 d1Var) {
    }

    @Override // e7.j
    public final void I(q qVar) {
        int i10 = qVar.f22433a;
        int i11 = qVar.f22434b;
        if (i10 <= 0 || i11 <= 0) {
            return;
        }
        f fVar = this.f33614a;
        fVar.f33547k = i10;
        fVar.f33548l = i11;
        for (int i12 = 1; i12 < 50; i12++) {
            float f10 = qVar.f22436d;
            int i13 = (int) (((double) (i12 * f10)) + 0.5d);
            if (Math.abs(((double) f10) - (((double) i13) / ((double) i12))) < 0.01d) {
                fVar.f33549m = i13;
                fVar.f33550n = i12;
                break;
            }
        }
        fVar.f33551o = qVar.f22433a;
        fVar.f33552p = i11;
        fVar.b();
    }

    @Override // c5.g1.b
    public final /* synthetic */ void J(boolean z10) {
    }

    @Override // c5.g1.b
    public final /* synthetic */ void L(int i10, boolean z10) {
    }

    @Override // e5.f
    public final /* synthetic */ void M(float f10) {
    }

    @Override // c5.g1.b
    public final /* synthetic */ void P(int i10, g1.e eVar, g1.e eVar2) {
    }

    @Override // c5.g1.b
    public final /* synthetic */ void R(t0 t0Var, int i10) {
    }

    @Override // c5.g1.b
    public final /* synthetic */ void S(int i10, boolean z10) {
    }

    @Override // c5.g1.b
    public final /* synthetic */ void V(d1 d1Var) {
    }

    @Override // c5.g1.b
    public final /* synthetic */ void Z(boolean z10) {
    }

    @Override // e5.f
    public final /* synthetic */ void a(boolean z10) {
    }

    @Override // e7.j
    public final /* synthetic */ void b(int i10, float f10, int i11, int i12) {
    }

    @Override // e7.j
    public final /* synthetic */ void c() {
    }

    @Override // r6.j
    public final void e(List<r6.a> list) {
        f.d dVar = this.f33614a.f33539b;
        if (dVar == null) {
            dVar = null;
        }
        dVar.f33574c.setCues(list);
    }

    @Override // c5.g1.b
    public final /* synthetic */ void f() {
    }

    @Override // c5.g1.b
    public final /* synthetic */ void g(int i10) {
    }

    @Override // c5.g1.b
    public final /* synthetic */ void h(boolean z10) {
    }

    @Override // c5.g1.b
    public final /* synthetic */ void i(g1 g1Var, g1.c cVar) {
    }

    @Override // c5.g1.b
    public final /* synthetic */ void j(List list) {
    }

    @Override // c5.g1.b
    public final /* synthetic */ void k(u0 u0Var) {
    }

    @Override // c5.g1.b
    public final /* synthetic */ void m(f1 f1Var) {
    }

    @Override // c5.g1.b
    public final /* synthetic */ void n(int i10) {
    }

    @Override // c5.g1.b
    public final /* synthetic */ void p(boolean z10) {
    }

    @Override // y5.c
    public final /* synthetic */ void r(Metadata metadata) {
    }

    @Override // c5.g1.b
    public final /* synthetic */ void t(int i10) {
    }

    @Override // g5.b
    public final /* synthetic */ void u(int i10, boolean z10) {
    }

    @Override // c5.g1.b
    public final /* synthetic */ void w(g1.a aVar) {
    }

    @Override // c5.g1.b
    public final /* synthetic */ void x(q1 q1Var, int i10) {
    }
}
