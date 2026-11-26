package l9;

import ag.h0;

/* JADX INFO: loaded from: classes.dex */
public final class j extends h0 {
    @Override // ag.h0
    public final void q(n nVar, float f10, float f11) {
        float f12 = f11 * f10;
        nVar.d(0.0f, f12, 180.0f, 90.0f);
        float f13 = f12 * 2.0f;
        nVar.getClass();
        n.c cVar = new n.c(0.0f, 0.0f, f13, f13);
        cVar.f27626f = 180.0f;
        cVar.f27627g = 90.0f;
        nVar.f27615g.add(cVar);
        n.a aVar = new n.a(cVar);
        float f14 = 180.0f + 90.0f;
        boolean z10 = 90.0f < 0.0f;
        float f15 = z10 ? (180.0f + 180.0f) % 360.0f : 180.0f;
        float f16 = z10 ? (180.0f + f14) % 360.0f : f14;
        nVar.a(f15);
        nVar.f27616h.add(aVar);
        nVar.f27613e = f16;
        double d10 = f14;
        nVar.f27611c = (((f13 - 0.0f) / 2.0f) * ((float) Math.cos(Math.toRadians(d10)))) + ((0.0f + f13) * 0.5f);
        nVar.f27612d = (((f13 - 0.0f) / 2.0f) * ((float) Math.sin(Math.toRadians(d10)))) + ((0.0f + f13) * 0.5f);
    }
}
