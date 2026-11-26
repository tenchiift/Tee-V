package a0;

/* JADX INFO: loaded from: classes.dex */
public final class n extends o {
    @Override // a0.o
    public final void T(int i10, int i11, int i12, int i13) {
        int iQ = this.f133x0 + this.f134y0;
        int iK = this.f129t0 + this.f130u0;
        if (this.f127s0 > 0) {
            iQ += this.f126r0[0].q();
            iK += this.f126r0[0].k();
        }
        int iMax = Math.max(this.f54d0, iQ);
        int iMax2 = Math.max(this.f56e0, iK);
        if (i10 != 1073741824) {
            if (i10 == Integer.MIN_VALUE) {
                i11 = Math.min(iMax, i11);
            } else {
                i11 = i10 == 0 ? iMax : 0;
            }
        }
        if (i12 != 1073741824) {
            if (i12 == Integer.MIN_VALUE) {
                i13 = Math.min(iMax2, i13);
            } else {
                i13 = i12 == 0 ? iMax2 : 0;
            }
        }
        this.A0 = i11;
        this.B0 = i13;
        O(i11);
        L(i13);
        this.f135z0 = this.f127s0 > 0;
    }

    @Override // a0.h
    public final void b(y.d dVar, boolean z10) {
        super.b(dVar, z10);
        if (this.f127s0 > 0) {
            h hVar = this.f126r0[0];
            hVar.D();
            hVar.f60g0 = 0.5f;
            hVar.f58f0 = 0.5f;
            e.a aVar = e.a.f36a;
            hVar.e(aVar, this, aVar, 0);
            e.a aVar2 = e.a.f38c;
            hVar.e(aVar2, this, aVar2, 0);
            e.a aVar3 = e.a.f37b;
            hVar.e(aVar3, this, aVar3, 0);
            e.a aVar4 = e.a.f39d;
            hVar.e(aVar4, this, aVar4, 0);
        }
    }
}
