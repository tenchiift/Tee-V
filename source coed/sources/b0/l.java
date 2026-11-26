package b0;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class l extends p {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final int[] f4379k = new int[2];

    public static void m(int[] iArr, int i10, int i11, int i12, int i13, float f10, int i14) {
        int i15 = i11 - i10;
        int i16 = i13 - i12;
        if (i14 != -1) {
            if (i14 == 0) {
                iArr[0] = (int) ((i16 * f10) + 0.5f);
                iArr[1] = i16;
                return;
            } else {
                if (i14 != 1) {
                    return;
                }
                iArr[0] = i15;
                iArr[1] = (int) ((i15 * f10) + 0.5f);
                return;
            }
        }
        int i17 = (int) ((i16 * f10) + 0.5f);
        int i18 = (int) ((i15 / f10) + 0.5f);
        if (i17 <= i15) {
            iArr[0] = i17;
            iArr[1] = i16;
        } else if (i18 <= i16) {
            iArr[0] = i15;
            iArr[1] = i18;
        }
    }

    /* JADX WARN: Code duplicated, block: B:116:0x026e  */
    /* JADX WARN: Code duplicated, block: B:118:0x027e  */
    /* JADX WARN: Code duplicated, block: B:11:0x0028  */
    @Override // b0.p, b0.d
    public final void a(d dVar) {
        float f10;
        int iG;
        int i10;
        int iG2;
        float f11;
        float f12;
        float f13;
        int i11;
        if (this.j.ordinal() == 3) {
            a0.h hVar = this.f4391b;
            l(hVar.J, hVar.L, 0);
            return;
        }
        g gVar = this.f4394e;
        boolean z10 = gVar.j;
        a0.h.a aVar = a0.h.a.f89c;
        f fVar = this.f4397h;
        f fVar2 = this.f4398i;
        if (z10 || this.f4393d != aVar) {
            f10 = 0.5f;
        } else {
            a0.h hVar2 = this.f4391b;
            int i12 = hVar2.f79r;
            if (i12 == 2) {
                f10 = 0.5f;
                a0.h hVar3 = hVar2.V;
                if (hVar3 != null) {
                    g gVar2 = hVar3.f53d.f4394e;
                    if (gVar2.j) {
                        gVar.d((int) ((gVar2.f4363g * hVar2.f83w) + 0.5f));
                    }
                }
            } else if (i12 == 3) {
                int i13 = hVar2.f80s;
                if (i13 == 0 || i13 == 3) {
                    n nVar = hVar2.f55e;
                    f fVar3 = nVar.f4397h;
                    f fVar4 = nVar.f4398i;
                    boolean z11 = hVar2.J.f32f != null;
                    boolean z12 = hVar2.K.f32f != null;
                    boolean z13 = hVar2.L.f32f != null;
                    boolean z14 = hVar2.M.f32f != null;
                    f10 = 0.5f;
                    int i14 = hVar2.Z;
                    if (z11 && z12 && z13 && z14) {
                        float f14 = hVar2.Y;
                        boolean z15 = fVar3.j;
                        ArrayList arrayList = fVar3.f4367l;
                        int[] iArr = f4379k;
                        if (z15 && fVar4.j) {
                            if (fVar.f4359c && fVar2.f4359c) {
                                m(iArr, ((f) fVar.f4367l.get(0)).f4363g + fVar.f4362f, ((f) fVar2.f4367l.get(0)).f4363g - fVar2.f4362f, fVar3.f4363g + fVar3.f4362f, fVar4.f4363g - fVar4.f4362f, f14, i14);
                                gVar.d(iArr[0]);
                                this.f4391b.f55e.f4394e.d(iArr[1]);
                                return;
                            }
                            return;
                        }
                        if (fVar.j && fVar2.j) {
                            if (!fVar3.f4359c || !fVar4.f4359c) {
                                return;
                            }
                            m(iArr, fVar.f4363g + fVar.f4362f, fVar2.f4363g - fVar2.f4362f, ((f) arrayList.get(0)).f4363g + fVar3.f4362f, ((f) fVar4.f4367l.get(0)).f4363g - fVar4.f4362f, f14, i14);
                            gVar.d(iArr[0]);
                            this.f4391b.f55e.f4394e.d(iArr[1]);
                        }
                        if (!fVar.f4359c || !fVar2.f4359c || !fVar3.f4359c || !fVar4.f4359c) {
                            return;
                        }
                        m(iArr, ((f) fVar.f4367l.get(0)).f4363g + fVar.f4362f, ((f) fVar2.f4367l.get(0)).f4363g - fVar2.f4362f, ((f) arrayList.get(0)).f4363g + fVar3.f4362f, ((f) fVar4.f4367l.get(0)).f4363g - fVar4.f4362f, f14, i14);
                        gVar.d(iArr[0]);
                        this.f4391b.f55e.f4394e.d(iArr[1]);
                    } else if (z11 && z13) {
                        if (!fVar.f4359c || !fVar2.f4359c) {
                            return;
                        }
                        float f15 = hVar2.Y;
                        int i15 = ((f) fVar.f4367l.get(0)).f4363g + fVar.f4362f;
                        int i16 = ((f) fVar2.f4367l.get(0)).f4363g - fVar2.f4362f;
                        if (i14 == -1 || i14 == 0) {
                            int iG3 = g(i16 - i15, 0);
                            int i17 = (int) ((iG3 * f15) + 0.5f);
                            int iG4 = g(i17, 1);
                            if (i17 != iG4) {
                                iG3 = (int) ((iG4 / f15) + 0.5f);
                            }
                            gVar.d(iG3);
                            this.f4391b.f55e.f4394e.d(iG4);
                        } else if (i14 == 1) {
                            int iG5 = g(i16 - i15, 0);
                            int i18 = (int) ((iG5 / f15) + 0.5f);
                            int iG6 = g(i18, 1);
                            if (i18 != iG6) {
                                iG5 = (int) ((iG6 * f15) + 0.5f);
                            }
                            gVar.d(iG5);
                            this.f4391b.f55e.f4394e.d(iG6);
                        }
                    } else if (z12 && z14) {
                        if (!fVar3.f4359c || !fVar4.f4359c) {
                            return;
                        }
                        float f16 = hVar2.Y;
                        int i19 = ((f) fVar3.f4367l.get(0)).f4363g + fVar3.f4362f;
                        int i20 = ((f) fVar4.f4367l.get(0)).f4363g - fVar4.f4362f;
                        if (i14 == -1) {
                            iG = g(i20 - i19, 1);
                            i10 = (int) ((iG / f16) + 0.5f);
                            iG2 = g(i10, 0);
                            if (i10 != iG2) {
                                iG = (int) ((iG2 * f16) + 0.5f);
                            }
                            gVar.d(iG2);
                            this.f4391b.f55e.f4394e.d(iG);
                        } else if (i14 == 0) {
                            int iG7 = g(i20 - i19, 1);
                            int i21 = (int) ((iG7 * f16) + 0.5f);
                            int iG8 = g(i21, 0);
                            if (i21 != iG8) {
                                iG7 = (int) ((iG8 / f16) + 0.5f);
                            }
                            gVar.d(iG8);
                            this.f4391b.f55e.f4394e.d(iG7);
                        } else if (i14 == 1) {
                            iG = g(i20 - i19, 1);
                            i10 = (int) ((iG / f16) + 0.5f);
                            iG2 = g(i10, 0);
                            if (i10 != iG2) {
                                iG = (int) ((iG2 * f16) + 0.5f);
                            }
                            gVar.d(iG2);
                            this.f4391b.f55e.f4394e.d(iG);
                        }
                    }
                } else {
                    int i22 = hVar2.Z;
                    if (i22 != -1) {
                        if (i22 == 0) {
                            f13 = hVar2.f55e.f4394e.f4363g / hVar2.Y;
                            i11 = (int) (f13 + 0.5f);
                        } else if (i22 != 1) {
                            i11 = 0;
                        } else {
                            f11 = hVar2.f55e.f4394e.f4363g;
                            f12 = hVar2.Y;
                        }
                        gVar.d(i11);
                        f10 = 0.5f;
                    } else {
                        f11 = hVar2.f55e.f4394e.f4363g;
                        f12 = hVar2.Y;
                    }
                    f13 = f11 * f12;
                    i11 = (int) (f13 + 0.5f);
                    gVar.d(i11);
                    f10 = 0.5f;
                }
            } else {
                f10 = 0.5f;
            }
        }
        boolean z16 = fVar.f4359c;
        ArrayList arrayList2 = fVar.f4367l;
        if (z16) {
            boolean z17 = fVar2.f4359c;
            ArrayList arrayList3 = fVar2.f4367l;
            if (z17) {
                if (fVar.j && fVar2.j && gVar.j) {
                    return;
                }
                if (!gVar.j && this.f4393d == aVar) {
                    a0.h hVar4 = this.f4391b;
                    if (hVar4.f79r == 0 && !hVar4.x()) {
                        f fVar5 = (f) arrayList2.get(0);
                        f fVar6 = (f) arrayList3.get(0);
                        int i23 = fVar5.f4363g + fVar.f4362f;
                        int i24 = fVar6.f4363g + fVar2.f4362f;
                        fVar.d(i23);
                        fVar2.d(i24);
                        gVar.d(i24 - i23);
                        return;
                    }
                }
                if (!gVar.j && this.f4393d == aVar && this.f4390a == 1 && arrayList2.size() > 0 && arrayList3.size() > 0) {
                    int iMin = Math.min((((f) arrayList3.get(0)).f4363g + fVar2.f4362f) - (((f) arrayList2.get(0)).f4363g + fVar.f4362f), gVar.f4377m);
                    a0.h hVar5 = this.f4391b;
                    int i25 = hVar5.f82v;
                    int iMax = Math.max(hVar5.u, iMin);
                    if (i25 > 0) {
                        iMax = Math.min(i25, iMax);
                    }
                    gVar.d(iMax);
                }
                if (gVar.j) {
                    f fVar7 = (f) arrayList2.get(0);
                    f fVar8 = (f) arrayList3.get(0);
                    int i26 = fVar7.f4363g;
                    int i27 = fVar.f4362f + i26;
                    int i28 = fVar8.f4363g;
                    int i29 = fVar2.f4362f + i28;
                    float f17 = this.f4391b.f58f0;
                    if (fVar7 == fVar8) {
                        f17 = 0.5f;
                    } else {
                        i26 = i27;
                        i28 = i29;
                    }
                    fVar.d((int) ((((i28 - i26) - gVar.f4363g) * f17) + i26 + f10));
                    fVar2.d(fVar.f4363g + gVar.f4363g);
                }
            }
        }
    }

    @Override // b0.p
    public final void d() {
        a0.h hVar;
        a0.h hVar2;
        a0.h.a aVar;
        a0.h hVar3;
        a0.h hVar4;
        a0.h.a aVar2;
        a0.h hVar5 = this.f4391b;
        boolean z10 = hVar5.f47a;
        g gVar = this.f4394e;
        if (z10) {
            gVar.d(hVar5.q());
        }
        boolean z11 = gVar.j;
        ArrayList arrayList = gVar.f4366k;
        ArrayList arrayList2 = gVar.f4367l;
        a0.h.a aVar3 = a0.h.a.f90d;
        a0.h.a aVar4 = a0.h.a.f89c;
        a0.h.a aVar5 = a0.h.a.f87a;
        f fVar = this.f4398i;
        f fVar2 = this.f4397h;
        if (!z11) {
            a0.h hVar6 = this.f4391b;
            a0.h.a aVar6 = hVar6.U[0];
            this.f4393d = aVar6;
            if (aVar6 != aVar4) {
                if (aVar6 == aVar3 && (hVar4 = hVar6.V) != null && ((aVar2 = hVar4.U[0]) == aVar5 || aVar2 == aVar3)) {
                    int iQ = (hVar4.q() - this.f4391b.J.e()) - this.f4391b.L.e();
                    p.b(fVar2, hVar4.f53d.f4397h, this.f4391b.J.e());
                    p.b(fVar, hVar4.f53d.f4398i, -this.f4391b.L.e());
                    gVar.d(iQ);
                    return;
                }
                if (aVar6 == aVar5) {
                    gVar.d(hVar6.q());
                }
            }
        } else if (this.f4393d == aVar3 && (hVar2 = (hVar = this.f4391b).V) != null && ((aVar = hVar2.U[0]) == aVar5 || aVar == aVar3)) {
            p.b(fVar2, hVar2.f53d.f4397h, hVar.J.e());
            p.b(fVar, hVar2.f53d.f4398i, -this.f4391b.L.e());
            return;
        }
        if (gVar.j) {
            a0.h hVar7 = this.f4391b;
            if (hVar7.f47a) {
                a0.e[] eVarArr = hVar7.R;
                a0.e eVar = eVarArr[0];
                a0.e eVar2 = eVar.f32f;
                if (eVar2 != null && eVarArr[1].f32f != null) {
                    if (hVar7.x()) {
                        fVar2.f4362f = this.f4391b.R[0].e();
                        fVar.f4362f = -this.f4391b.R[1].e();
                        return;
                    }
                    f fVarH = p.h(this.f4391b.R[0]);
                    if (fVarH != null) {
                        p.b(fVar2, fVarH, this.f4391b.R[0].e());
                    }
                    f fVarH2 = p.h(this.f4391b.R[1]);
                    if (fVarH2 != null) {
                        p.b(fVar, fVarH2, -this.f4391b.R[1].e());
                    }
                    fVar2.f4358b = true;
                    fVar.f4358b = true;
                    return;
                }
                if (eVar2 != null) {
                    f fVarH3 = p.h(eVar);
                    if (fVarH3 != null) {
                        p.b(fVar2, fVarH3, this.f4391b.R[0].e());
                        p.b(fVar, fVar2, gVar.f4363g);
                        return;
                    }
                    return;
                }
                a0.e eVar3 = eVarArr[1];
                if (eVar3.f32f != null) {
                    f fVarH4 = p.h(eVar3);
                    if (fVarH4 != null) {
                        p.b(fVar, fVarH4, -this.f4391b.R[1].e());
                        p.b(fVar2, fVar, -gVar.f4363g);
                        return;
                    }
                    return;
                }
                if ((hVar7 instanceof a0.l) || hVar7.V == null || hVar7.i(a0.e.a.f41f).f32f != null) {
                    return;
                }
                a0.h hVar8 = this.f4391b;
                p.b(fVar2, hVar8.V.f53d.f4397h, hVar8.r());
                p.b(fVar, fVar2, gVar.f4363g);
                return;
            }
        }
        if (this.f4393d == aVar4) {
            a0.h hVar9 = this.f4391b;
            int i10 = hVar9.f79r;
            if (i10 == 2) {
                a0.h hVar10 = hVar9.V;
                if (hVar10 != null) {
                    g gVar2 = hVar10.f55e.f4394e;
                    arrayList2.add(gVar2);
                    gVar2.f4366k.add(gVar);
                    gVar.f4358b = true;
                    arrayList.add(fVar2);
                    arrayList.add(fVar);
                }
            } else if (i10 == 3) {
                if (hVar9.f80s == 3) {
                    fVar2.f4357a = this;
                    fVar.f4357a = this;
                    n nVar = hVar9.f55e;
                    nVar.f4397h.f4357a = this;
                    nVar.f4398i.f4357a = this;
                    gVar.f4357a = this;
                    if (hVar9.y()) {
                        arrayList2.add(this.f4391b.f55e.f4394e);
                        this.f4391b.f55e.f4394e.f4366k.add(gVar);
                        n nVar2 = this.f4391b.f55e;
                        nVar2.f4394e.f4357a = this;
                        arrayList2.add(nVar2.f4397h);
                        arrayList2.add(this.f4391b.f55e.f4398i);
                        this.f4391b.f55e.f4397h.f4366k.add(gVar);
                        this.f4391b.f55e.f4398i.f4366k.add(gVar);
                    } else if (this.f4391b.x()) {
                        this.f4391b.f55e.f4394e.f4367l.add(gVar);
                        arrayList.add(this.f4391b.f55e.f4394e);
                    } else {
                        this.f4391b.f55e.f4394e.f4367l.add(gVar);
                    }
                } else {
                    g gVar3 = hVar9.f55e.f4394e;
                    arrayList2.add(gVar3);
                    gVar3.f4366k.add(gVar);
                    this.f4391b.f55e.f4397h.f4366k.add(gVar);
                    this.f4391b.f55e.f4398i.f4366k.add(gVar);
                    gVar.f4358b = true;
                    arrayList.add(fVar2);
                    arrayList.add(fVar);
                    fVar2.f4367l.add(gVar);
                    fVar.f4367l.add(gVar);
                }
            }
        }
        a0.h hVar11 = this.f4391b;
        a0.e[] eVarArr2 = hVar11.R;
        a0.e eVar4 = eVarArr2[0];
        a0.e eVar5 = eVar4.f32f;
        if (eVar5 != null && eVarArr2[1].f32f != null) {
            if (hVar11.x()) {
                fVar2.f4362f = this.f4391b.R[0].e();
                fVar.f4362f = -this.f4391b.R[1].e();
                return;
            }
            f fVarH5 = p.h(this.f4391b.R[0]);
            f fVarH6 = p.h(this.f4391b.R[1]);
            if (fVarH5 != null) {
                fVarH5.b(this);
            }
            if (fVarH6 != null) {
                fVarH6.b(this);
            }
            this.j = p.a.f4400b;
            return;
        }
        if (eVar5 != null) {
            f fVarH7 = p.h(eVar4);
            if (fVarH7 != null) {
                p.b(fVar2, fVarH7, this.f4391b.R[0].e());
                c(fVar, fVar2, 1, gVar);
                return;
            }
            return;
        }
        a0.e eVar6 = eVarArr2[1];
        if (eVar6.f32f != null) {
            f fVarH8 = p.h(eVar6);
            if (fVarH8 != null) {
                p.b(fVar, fVarH8, -this.f4391b.R[1].e());
                c(fVar2, fVar, -1, gVar);
                return;
            }
            return;
        }
        if ((hVar11 instanceof a0.l) || (hVar3 = hVar11.V) == null) {
            return;
        }
        p.b(fVar2, hVar3.f53d.f4397h, hVar11.r());
        c(fVar, fVar2, 1, gVar);
    }

    @Override // b0.p
    public final void e() {
        f fVar = this.f4397h;
        if (fVar.j) {
            this.f4391b.f48a0 = fVar.f4363g;
        }
    }

    @Override // b0.p
    public final void f() {
        this.f4392c = null;
        this.f4397h.c();
        this.f4398i.c();
        this.f4394e.c();
        this.f4396g = false;
    }

    @Override // b0.p
    public final boolean k() {
        return this.f4393d != a0.h.a.f89c || this.f4391b.f79r == 0;
    }

    public final void n() {
        this.f4396g = false;
        f fVar = this.f4397h;
        fVar.c();
        fVar.j = false;
        f fVar2 = this.f4398i;
        fVar2.c();
        fVar2.j = false;
        this.f4394e.j = false;
    }

    public final String toString() {
        return "HorizontalRun " + this.f4391b.f65j0;
    }
}
