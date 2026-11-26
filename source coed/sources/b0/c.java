package b0;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class c extends p {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ArrayList<p> f4347k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f4348l;

    public c(a0.h hVar, int i10) {
        a0.h hVar2;
        super(hVar);
        ArrayList<p> arrayList = new ArrayList<>();
        this.f4347k = arrayList;
        this.f4395f = i10;
        a0.h hVar3 = this.f4391b;
        a0.h hVarM = hVar3.m(i10);
        while (true) {
            hVar2 = hVar3;
            hVar3 = hVarM;
            if (hVar3 == null) {
                break;
            } else {
                hVarM = hVar3.m(this.f4395f);
            }
        }
        this.f4391b = hVar2;
        int i11 = this.f4395f;
        arrayList.add(i11 == 0 ? hVar2.f53d : i11 == 1 ? hVar2.f55e : null);
        a0.h hVarL = hVar2.l(this.f4395f);
        while (hVarL != null) {
            int i12 = this.f4395f;
            arrayList.add(i12 == 0 ? hVarL.f53d : i12 == 1 ? hVarL.f55e : null);
            hVarL = hVarL.l(this.f4395f);
        }
        int size = arrayList.size();
        int i13 = 0;
        while (i13 < size) {
            p pVar = arrayList.get(i13);
            i13++;
            p pVar2 = pVar;
            int i14 = this.f4395f;
            if (i14 == 0) {
                pVar2.f4391b.f49b = this;
            } else if (i14 == 1) {
                pVar2.f4391b.f51c = this;
            }
        }
        if (this.f4395f == 0 && ((a0.i) this.f4391b.V).f96w0 && arrayList.size() > 1) {
            this.f4391b = ((p) a9.b.b(1, arrayList)).f4391b;
        }
        this.f4348l = this.f4395f == 0 ? this.f4391b.f67k0 : this.f4391b.f69l0;
    }

    /* JADX WARN: Code duplicated, block: B:294:0x00ee A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:62:0x00d1  */
    /* JADX WARN: Code duplicated, block: B:64:0x00dd  */
    /* JADX WARN: Code duplicated, block: B:66:0x00e2  */
    /* JADX WARN: Code duplicated, block: B:68:0x00e6 A[ADDED_TO_REGION] */
    @Override // b0.p, b0.d
    public final void a(d dVar) {
        int i10;
        int i11;
        a0.h.a aVar;
        boolean z10;
        int i12;
        int i13;
        int i14;
        float f10;
        int i15;
        int i16;
        float f11;
        int i17;
        int i18;
        int i19;
        int i20;
        int i21;
        float f12;
        f fVar = this.f4397h;
        if (fVar.j) {
            f fVar2 = this.f4398i;
            if (fVar2.j) {
                a0.h hVar = this.f4391b.V;
                boolean z11 = hVar instanceof a0.i ? ((a0.i) hVar).f96w0 : false;
                int i22 = fVar2.f4363g - fVar.f4363g;
                ArrayList<p> arrayList = this.f4347k;
                int size = arrayList.size();
                int i23 = 0;
                while (true) {
                    i10 = -1;
                    i11 = 8;
                    if (i23 >= size) {
                        i23 = -1;
                        break;
                    } else if (arrayList.get(i23).f4391b.f64i0 != 8) {
                        break;
                    } else {
                        i23++;
                    }
                }
                int i24 = size - 1;
                for (int i25 = i24; i25 >= 0; i25--) {
                    if (arrayList.get(i25).f4391b.f64i0 != 8) {
                        i10 = i25;
                        break;
                    }
                }
                int i26 = 0;
                while (true) {
                    aVar = a0.h.a.f89c;
                    if (i26 >= 2) {
                        z10 = z11;
                        i12 = 0;
                        i13 = 0;
                        i14 = 0;
                        f10 = 0.0f;
                        break;
                    }
                    int i27 = 0;
                    i14 = 0;
                    int i28 = 0;
                    int i29 = 0;
                    f10 = 0.0f;
                    while (i27 < size) {
                        p pVar = arrayList.get(i27);
                        boolean z12 = z11;
                        a0.h hVar2 = pVar.f4391b;
                        int i30 = i26;
                        if (hVar2.f64i0 != i11) {
                            i29++;
                            if (i27 > 0 && i27 >= i23) {
                                i14 += pVar.f4397h.f4362f;
                            }
                            g gVar = pVar.f4394e;
                            int i31 = gVar.f4363g;
                            boolean z13 = pVar.f4393d != aVar;
                            if (z13) {
                                int i32 = this.f4395f;
                                if (i32 == 0 && !hVar2.f53d.f4394e.j) {
                                    return;
                                }
                                if (i32 == 1 && !hVar2.f55e.f4394e.j) {
                                    return;
                                } else {
                                    i20 = i14;
                                }
                            } else {
                                i20 = i14;
                                if (pVar.f4390a == 1 && i30 == 0) {
                                    i21 = gVar.f4377m;
                                    i28++;
                                } else {
                                    if (gVar.j) {
                                        i21 = i31;
                                    }
                                    if (z13) {
                                        i14 = i20 + i21;
                                    } else {
                                        i28++;
                                        f12 = hVar2.f71m0[this.f4395f];
                                        if (f12 >= 0.0f) {
                                            f10 += f12;
                                        }
                                        i14 = i20;
                                    }
                                    if (i27 >= i24 && i27 < i10) {
                                        i14 += -pVar.f4398i.f4362f;
                                    }
                                }
                                z13 = true;
                                if (z13) {
                                    i28++;
                                    f12 = hVar2.f71m0[this.f4395f];
                                    if (f12 >= 0.0f) {
                                        f10 += f12;
                                    }
                                    i14 = i20;
                                } else {
                                    i14 = i20 + i21;
                                }
                                if (i27 >= i24) {
                                }
                            }
                            i21 = i31;
                            if (z13) {
                                i28++;
                                f12 = hVar2.f71m0[this.f4395f];
                                if (f12 >= 0.0f) {
                                    f10 += f12;
                                }
                                i14 = i20;
                            } else {
                                i14 = i20 + i21;
                            }
                            if (i27 >= i24) {
                            }
                        }
                        i27++;
                        z11 = z12;
                        i26 = i30;
                        i11 = 8;
                    }
                    z10 = z11;
                    int i33 = i26;
                    if (i14 < i22 || i28 == 0) {
                        i12 = i28;
                        i13 = i29;
                        break;
                    } else {
                        i26 = i33 + 1;
                        z11 = z10;
                        i11 = 8;
                    }
                }
                int i34 = fVar.f4363g;
                if (z10) {
                    i34 = fVar2.f4363g;
                }
                if (i14 > i22) {
                    i34 = z10 ? i34 + ((int) (((i14 - i22) / 2.0f) + 0.5f)) : i34 - ((int) (((i14 - i22) / 2.0f) + 0.5f));
                }
                if (i12 > 0) {
                    float f13 = i22 - i14;
                    int i35 = (int) ((f13 / i12) + 0.5f);
                    int i36 = 0;
                    int i37 = 0;
                    while (i36 < size) {
                        p pVar2 = arrayList.get(i36);
                        int i38 = i34;
                        a0.h hVar3 = pVar2.f4391b;
                        int i39 = i12;
                        g gVar2 = pVar2.f4394e;
                        float f14 = f13;
                        int i40 = i35;
                        if (hVar3.f64i0 != 8 && pVar2.f4393d == aVar && !gVar2.j) {
                            int i41 = f10 > 0.0f ? (int) (((hVar3.f71m0[this.f4395f] * f14) / f10) + 0.5f) : i40;
                            if (this.f4395f == 0) {
                                i18 = hVar3.f82v;
                                i19 = hVar3.u;
                            } else {
                                i18 = hVar3.f85y;
                                i19 = hVar3.f84x;
                            }
                            int iMax = Math.max(i19, pVar2.f4390a == 1 ? Math.min(i41, gVar2.f4377m) : i41);
                            if (i18 > 0) {
                                iMax = Math.min(i18, iMax);
                            }
                            if (iMax != i41) {
                                i37++;
                                i41 = iMax;
                            }
                            gVar2.d(i41);
                        }
                        i36++;
                        i34 = i38;
                        i12 = i39;
                        f13 = f14;
                        i35 = i40;
                    }
                    i15 = i34;
                    int i42 = i12;
                    f11 = 0.5f;
                    if (i37 > 0) {
                        i12 = i42 - i37;
                        i14 = 0;
                        for (int i43 = 0; i43 < size; i43++) {
                            p pVar3 = arrayList.get(i43);
                            if (pVar3.f4391b.f64i0 != 8) {
                                if (i43 > 0 && i43 >= i23) {
                                    i14 += pVar3.f4397h.f4362f;
                                }
                                i14 += pVar3.f4394e.f4363g;
                                if (i43 < i24 && i43 < i10) {
                                    i14 += -pVar3.f4398i.f4362f;
                                }
                            }
                        }
                    } else {
                        i12 = i42;
                    }
                    i16 = 2;
                    if (this.f4348l == 2 && i37 == 0) {
                        this.f4348l = 0;
                    }
                } else {
                    i15 = i34;
                    i16 = 2;
                    f11 = 0.5f;
                }
                if (i14 > i22) {
                    this.f4348l = i16;
                }
                if (i13 > 0 && i12 == 0 && i23 == i10) {
                    this.f4348l = i16;
                }
                int i44 = this.f4348l;
                if (i44 == 1) {
                    int i45 = i13 > 1 ? (i22 - i14) / (i13 - 1) : i13 == 1 ? (i22 - i14) / 2 : 0;
                    if (i12 > 0) {
                        i45 = 0;
                    }
                    int i46 = i15;
                    for (int i47 = 0; i47 < size; i47++) {
                        p pVar4 = arrayList.get(z10 ? size - (i47 + 1) : i47);
                        a0.h hVar4 = pVar4.f4391b;
                        f fVar3 = pVar4.f4398i;
                        f fVar4 = pVar4.f4397h;
                        if (hVar4.f64i0 == 8) {
                            fVar4.d(i46);
                            fVar3.d(i46);
                        } else {
                            if (i47 > 0) {
                                i46 = z10 ? i46 - i45 : i46 + i45;
                            }
                            if (i47 > 0 && i47 >= i23) {
                                i46 = z10 ? i46 - fVar4.f4362f : i46 + fVar4.f4362f;
                            }
                            if (z10) {
                                fVar3.d(i46);
                            } else {
                                fVar4.d(i46);
                            }
                            g gVar3 = pVar4.f4394e;
                            int i48 = gVar3.f4363g;
                            if (pVar4.f4393d == aVar) {
                                i17 = i46;
                                if (pVar4.f4390a == 1) {
                                    i48 = gVar3.f4377m;
                                }
                            } else {
                                i17 = i46;
                            }
                            i46 = z10 ? i17 - i48 : i17 + i48;
                            if (z10) {
                                fVar4.d(i46);
                            } else {
                                fVar3.d(i46);
                            }
                            pVar4.f4396g = true;
                            if (i47 < i24 && i47 < i10) {
                                i46 = z10 ? i46 - (-fVar3.f4362f) : i46 + (-fVar3.f4362f);
                            }
                        }
                    }
                    return;
                }
                if (i44 == 0) {
                    int i49 = (i22 - i14) / (i13 + 1);
                    if (i12 > 0) {
                        i49 = 0;
                    }
                    int i50 = i15;
                    for (int i51 = 0; i51 < size; i51++) {
                        p pVar5 = arrayList.get(z10 ? size - (i51 + 1) : i51);
                        a0.h hVar5 = pVar5.f4391b;
                        f fVar5 = pVar5.f4398i;
                        f fVar6 = pVar5.f4397h;
                        if (hVar5.f64i0 == 8) {
                            fVar6.d(i50);
                            fVar5.d(i50);
                        } else {
                            int i52 = z10 ? i50 - i49 : i50 + i49;
                            if (i51 > 0 && i51 >= i23) {
                                i52 = z10 ? i52 - fVar6.f4362f : i52 + fVar6.f4362f;
                            }
                            if (z10) {
                                fVar5.d(i52);
                            } else {
                                fVar6.d(i52);
                            }
                            g gVar4 = pVar5.f4394e;
                            int iMin = gVar4.f4363g;
                            if (pVar5.f4393d == aVar && pVar5.f4390a == 1) {
                                iMin = Math.min(iMin, gVar4.f4377m);
                            }
                            i50 = z10 ? i52 - iMin : i52 + iMin;
                            if (z10) {
                                fVar6.d(i50);
                            } else {
                                fVar5.d(i50);
                            }
                            if (i51 < i24 && i51 < i10) {
                                i50 = z10 ? i50 - (-fVar5.f4362f) : i50 + (-fVar5.f4362f);
                            }
                        }
                    }
                    return;
                }
                if (i44 == 2) {
                    float f15 = this.f4395f == 0 ? this.f4391b.f58f0 : this.f4391b.f60g0;
                    if (z10) {
                        f15 = 1.0f - f15;
                    }
                    int i53 = (int) (((i22 - i14) * f15) + f11);
                    if (i53 < 0 || i12 > 0) {
                        i53 = 0;
                    }
                    int i54 = z10 ? i15 - i53 : i15 + i53;
                    for (int i55 = 0; i55 < size; i55++) {
                        p pVar6 = arrayList.get(z10 ? size - (i55 + 1) : i55);
                        a0.h hVar6 = pVar6.f4391b;
                        f fVar7 = pVar6.f4398i;
                        f fVar8 = pVar6.f4397h;
                        if (hVar6.f64i0 == 8) {
                            fVar8.d(i54);
                            fVar7.d(i54);
                        } else {
                            if (i55 > 0 && i55 >= i23) {
                                i54 = z10 ? i54 - fVar8.f4362f : i54 + fVar8.f4362f;
                            }
                            if (z10) {
                                fVar7.d(i54);
                            } else {
                                fVar8.d(i54);
                            }
                            g gVar5 = pVar6.f4394e;
                            int i56 = gVar5.f4363g;
                            if (pVar6.f4393d == aVar && pVar6.f4390a == 1) {
                                i56 = gVar5.f4377m;
                            }
                            i54 = z10 ? i54 - i56 : i54 + i56;
                            if (z10) {
                                fVar8.d(i54);
                            } else {
                                fVar7.d(i54);
                            }
                            if (i55 < i24 && i55 < i10) {
                                i54 = z10 ? i54 - (-fVar7.f4362f) : i54 + (-fVar7.f4362f);
                            }
                        }
                    }
                }
            }
        }
    }

    @Override // b0.p
    public final void d() {
        ArrayList<p> arrayList = this.f4347k;
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            p pVar = arrayList.get(i10);
            i10++;
            pVar.d();
        }
        int size2 = arrayList.size();
        if (size2 < 1) {
            return;
        }
        a0.h hVar = arrayList.get(0).f4391b;
        a0.h hVar2 = arrayList.get(size2 - 1).f4391b;
        int i11 = this.f4395f;
        f fVar = this.f4398i;
        f fVar2 = this.f4397h;
        if (i11 == 0) {
            a0.e eVar = hVar.J;
            a0.e eVar2 = hVar2.L;
            f fVarI = p.i(eVar, 0);
            int iE = eVar.e();
            a0.h hVarM = m();
            if (hVarM != null) {
                iE = hVarM.J.e();
            }
            if (fVarI != null) {
                p.b(fVar2, fVarI, iE);
            }
            f fVarI2 = p.i(eVar2, 0);
            int iE2 = eVar2.e();
            a0.h hVarN = n();
            if (hVarN != null) {
                iE2 = hVarN.L.e();
            }
            if (fVarI2 != null) {
                p.b(fVar, fVarI2, -iE2);
            }
        } else {
            a0.e eVar3 = hVar.K;
            a0.e eVar4 = hVar2.M;
            f fVarI3 = p.i(eVar3, 1);
            int iE3 = eVar3.e();
            a0.h hVarM2 = m();
            if (hVarM2 != null) {
                iE3 = hVarM2.K.e();
            }
            if (fVarI3 != null) {
                p.b(fVar2, fVarI3, iE3);
            }
            f fVarI4 = p.i(eVar4, 1);
            int iE4 = eVar4.e();
            a0.h hVarN2 = n();
            if (hVarN2 != null) {
                iE4 = hVarN2.M.e();
            }
            if (fVarI4 != null) {
                p.b(fVar, fVarI4, -iE4);
            }
        }
        fVar2.f4357a = this;
        fVar.f4357a = this;
    }

    @Override // b0.p
    public final void e() {
        int i10 = 0;
        while (true) {
            ArrayList<p> arrayList = this.f4347k;
            if (i10 >= arrayList.size()) {
                return;
            }
            arrayList.get(i10).e();
            i10++;
        }
    }

    @Override // b0.p
    public final void f() {
        this.f4392c = null;
        ArrayList<p> arrayList = this.f4347k;
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            p pVar = arrayList.get(i10);
            i10++;
            pVar.f();
        }
    }

    @Override // b0.p
    public final long j() {
        ArrayList<p> arrayList = this.f4347k;
        int size = arrayList.size();
        long j = 0;
        for (int i10 = 0; i10 < size; i10++) {
            p pVar = arrayList.get(i10);
            j = ((long) pVar.f4398i.f4362f) + pVar.j() + j + ((long) pVar.f4397h.f4362f);
        }
        return j;
    }

    @Override // b0.p
    public final boolean k() {
        ArrayList<p> arrayList = this.f4347k;
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            if (!arrayList.get(i10).k()) {
                return false;
            }
        }
        return true;
    }

    public final a0.h m() {
        int i10 = 0;
        while (true) {
            ArrayList<p> arrayList = this.f4347k;
            if (i10 >= arrayList.size()) {
                return null;
            }
            a0.h hVar = arrayList.get(i10).f4391b;
            if (hVar.f64i0 != 8) {
                return hVar;
            }
            i10++;
        }
    }

    public final a0.h n() {
        ArrayList<p> arrayList = this.f4347k;
        for (int size = arrayList.size() - 1; size >= 0; size--) {
            a0.h hVar = arrayList.get(size).f4391b;
            if (hVar.f64i0 != 8) {
                return hVar;
            }
        }
        return null;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("ChainRun ");
        sb2.append(this.f4395f == 0 ? "horizontal : " : "vertical : ");
        ArrayList<p> arrayList = this.f4347k;
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            p pVar = arrayList.get(i10);
            i10++;
            sb2.append("<");
            sb2.append(pVar);
            sb2.append("> ");
        }
        return sb2.toString();
    }
}
