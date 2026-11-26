package a0;

/* JADX INFO: loaded from: classes.dex */
public final class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final boolean[] f128a = new boolean[3];

    public static void a(i iVar, y.d dVar, h hVar) {
        hVar.f74o = -1;
        e eVar = hVar.N;
        h.a[] aVarArr = hVar.U;
        e eVar2 = hVar.M;
        e eVar3 = hVar.K;
        e eVar4 = hVar.L;
        e eVar5 = hVar.J;
        hVar.f75p = -1;
        h.a[] aVarArr2 = iVar.U;
        h.a aVar = aVarArr2[0];
        h.a aVar2 = h.a.f90d;
        h.a aVar3 = h.a.f88b;
        if (aVar != aVar3 && aVarArr[0] == aVar2) {
            int i10 = eVar5.f33g;
            int iQ = iVar.q() - eVar4.f33g;
            eVar5.f35i = dVar.k(eVar5);
            eVar4.f35i = dVar.k(eVar4);
            dVar.d(eVar5.f35i, i10);
            dVar.d(eVar4.f35i, iQ);
            hVar.f74o = 2;
            hVar.f48a0 = i10;
            int i11 = iQ - i10;
            hVar.W = i11;
            int i12 = hVar.f54d0;
            if (i11 < i12) {
                hVar.W = i12;
            }
        }
        if (aVarArr2[1] == aVar3 || aVarArr[1] != aVar2) {
            return;
        }
        int i13 = eVar3.f33g;
        int iK = iVar.k() - eVar2.f33g;
        eVar3.f35i = dVar.k(eVar3);
        eVar2.f35i = dVar.k(eVar2);
        dVar.d(eVar3.f35i, i13);
        dVar.d(eVar2.f35i, iK);
        if (hVar.f52c0 > 0 || hVar.f64i0 == 8) {
            y.f fVarK = dVar.k(eVar);
            eVar.f35i = fVarK;
            dVar.d(fVarK, hVar.f52c0 + i13);
        }
        hVar.f75p = 2;
        hVar.f50b0 = i13;
        int i14 = iK - i13;
        hVar.X = i14;
        int i15 = hVar.f56e0;
        if (i14 < i15) {
            hVar.X = i15;
        }
    }

    public static final boolean b(int i10, int i11) {
        return (i10 & i11) == i11;
    }
}
