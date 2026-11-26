package a0;

import androidx.appcompat.app.q;

/* JADX INFO: loaded from: classes.dex */
public final class b extends l {

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public int f7t0 = 0;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public boolean f8u0 = true;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public int f9v0 = 0;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public boolean f10w0 = false;

    @Override // a0.h
    public final boolean A() {
        return this.f10w0;
    }

    @Override // a0.h
    public final boolean B() {
        return this.f10w0;
    }

    public final boolean T() {
        int i10;
        int i11;
        int i12;
        int i13 = 0;
        boolean z10 = true;
        while (true) {
            i10 = this.f127s0;
            if (i13 >= i10) {
                break;
            }
            h hVar = this.f126r0[i13];
            if ((this.f8u0 || hVar.c()) && ((((i11 = this.f7t0) == 0 || i11 == 1) && !hVar.A()) || (((i12 = this.f7t0) == 2 || i12 == 3) && !hVar.B()))) {
                z10 = false;
            }
            i13++;
        }
        if (!z10 || i10 <= 0) {
            return false;
        }
        int iMax = 0;
        boolean z11 = false;
        for (int i14 = 0; i14 < this.f127s0; i14++) {
            h hVar2 = this.f126r0[i14];
            if (this.f8u0 || hVar2.c()) {
                e.a aVar = e.a.f39d;
                e.a aVar2 = e.a.f37b;
                e.a aVar3 = e.a.f38c;
                e.a aVar4 = e.a.f36a;
                if (!z11) {
                    int i15 = this.f7t0;
                    if (i15 == 0) {
                        iMax = hVar2.i(aVar4).d();
                    } else if (i15 == 1) {
                        iMax = hVar2.i(aVar3).d();
                    } else if (i15 == 2) {
                        iMax = hVar2.i(aVar2).d();
                    } else if (i15 == 3) {
                        iMax = hVar2.i(aVar).d();
                    }
                    z11 = true;
                }
                int i16 = this.f7t0;
                if (i16 == 0) {
                    iMax = Math.min(iMax, hVar2.i(aVar4).d());
                } else if (i16 == 1) {
                    iMax = Math.max(iMax, hVar2.i(aVar3).d());
                } else if (i16 == 2) {
                    iMax = Math.min(iMax, hVar2.i(aVar2).d());
                } else if (i16 == 3) {
                    iMax = Math.max(iMax, hVar2.i(aVar).d());
                }
            }
        }
        int i17 = iMax + this.f9v0;
        int i18 = this.f7t0;
        if (i18 == 0 || i18 == 1) {
            J(i17, i17);
        } else {
            K(i17, i17);
        }
        this.f10w0 = true;
        return true;
    }

    public final int U() {
        int i10 = this.f7t0;
        if (i10 == 0 || i10 == 1) {
            return 0;
        }
        return (i10 == 2 || i10 == 3) ? 1 : -1;
    }

    @Override // a0.h
    public final void b(y.d dVar, boolean z10) {
        boolean z11;
        int i10;
        e[] eVarArr = this.R;
        e eVar = this.J;
        eVarArr[0] = eVar;
        int i11 = 2;
        e eVar2 = this.K;
        eVarArr[2] = eVar2;
        e eVar3 = this.L;
        eVarArr[1] = eVar3;
        e eVar4 = this.M;
        eVarArr[3] = eVar4;
        for (e eVar5 : eVarArr) {
            eVar5.f35i = dVar.k(eVar5);
        }
        int i12 = this.f7t0;
        if (i12 < 0 || i12 >= 4) {
            return;
        }
        e eVar6 = eVarArr[i12];
        if (!this.f10w0) {
            T();
        }
        if (this.f10w0) {
            this.f10w0 = false;
            int i13 = this.f7t0;
            if (i13 == 0 || i13 == 1) {
                dVar.d(eVar.f35i, this.f48a0);
                dVar.d(eVar3.f35i, this.f48a0);
                return;
            } else {
                if (i13 == 2 || i13 == 3) {
                    dVar.d(eVar2.f35i, this.f50b0);
                    dVar.d(eVar4.f35i, this.f50b0);
                    return;
                }
                return;
            }
        }
        int i14 = 0;
        while (true) {
            if (i14 >= this.f127s0) {
                z11 = false;
                break;
            }
            h hVar = this.f126r0[i14];
            if (this.f8u0 || hVar.c()) {
                int i15 = this.f7t0;
                h.a aVar = h.a.f89c;
                if (((i15 == 0 || i15 == 1) && hVar.U[0] == aVar && hVar.J.f32f != null && hVar.L.f32f != null) || ((i15 == 2 || i15 == 3) && hVar.U[1] == aVar && hVar.K.f32f != null && hVar.M.f32f != null)) {
                    z11 = true;
                    break;
                }
            }
            i14++;
        }
        boolean z12 = eVar.g() || eVar3.g();
        boolean z13 = eVar2.g() || eVar4.g();
        int i16 = !(!z11 && (((i10 = this.f7t0) == 0 && z12) || ((i10 == 2 && z13) || ((i10 == 1 && z12) || (i10 == 3 && z13))))) ? 4 : 5;
        int i17 = 0;
        while (i17 < this.f127s0) {
            h hVar2 = this.f126r0[i17];
            if (this.f8u0 || hVar2.c()) {
                y.f fVarK = dVar.k(hVar2.R[this.f7t0]);
                e[] eVarArr2 = hVar2.R;
                int i18 = this.f7t0;
                e eVar7 = eVarArr2[i18];
                eVar7.f35i = fVarK;
                e eVar8 = eVar7.f32f;
                int i19 = (eVar8 == null || eVar8.f30d != this) ? 0 : eVar7.f33g;
                if (i18 == 0 || i18 == i11) {
                    y.f fVar = eVar6.f35i;
                    int i20 = this.f9v0 - i19;
                    y.b bVarL = dVar.l();
                    y.f fVarM = dVar.m();
                    fVarM.f36967d = 0;
                    bVarL.d(fVar, fVarK, fVarM, i20);
                    dVar.c(bVarL);
                } else {
                    y.f fVar2 = eVar6.f35i;
                    int i21 = this.f9v0 + i19;
                    y.b bVarL2 = dVar.l();
                    y.f fVarM2 = dVar.m();
                    fVarM2.f36967d = 0;
                    bVarL2.c(fVar2, fVarK, fVarM2, i21);
                    dVar.c(bVarL2);
                }
                dVar.e(eVar6.f35i, fVarK, this.f9v0 + i19, i16);
            }
            i17++;
            i11 = 2;
        }
        int i22 = this.f7t0;
        if (i22 == 0) {
            dVar.e(eVar3.f35i, eVar.f35i, 0, 8);
            dVar.e(eVar.f35i, this.V.L.f35i, 0, 4);
            dVar.e(eVar.f35i, this.V.J.f35i, 0, 0);
            return;
        }
        if (i22 == 1) {
            dVar.e(eVar.f35i, eVar3.f35i, 0, 8);
            dVar.e(eVar.f35i, this.V.J.f35i, 0, 4);
            dVar.e(eVar.f35i, this.V.L.f35i, 0, 0);
        } else if (i22 == 2) {
            dVar.e(eVar4.f35i, eVar2.f35i, 0, 8);
            dVar.e(eVar2.f35i, this.V.M.f35i, 0, 4);
            dVar.e(eVar2.f35i, this.V.K.f35i, 0, 0);
        } else if (i22 == 3) {
            dVar.e(eVar2.f35i, eVar4.f35i, 0, 8);
            dVar.e(eVar2.f35i, this.V.K.f35i, 0, 4);
            dVar.e(eVar2.f35i, this.V.M.f35i, 0, 0);
        }
    }

    @Override // a0.h
    public final boolean c() {
        return true;
    }

    @Override // a0.h
    public final String toString() {
        String strC = a.c(new StringBuilder("[Barrier] "), this.f65j0, " {");
        for (int i10 = 0; i10 < this.f127s0; i10++) {
            h hVar = this.f126r0[i10];
            if (i10 > 0) {
                strC = a9.a.d(strC, ", ");
            }
            StringBuilder sbD = q.d(strC);
            sbD.append(hVar.f65j0);
            strC = sbD.toString();
        }
        return a9.a.d(strC, "}");
    }
}
