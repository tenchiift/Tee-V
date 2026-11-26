package b0;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class n extends p {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public f f4382k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public a f4383l;

    @Override // b0.p, b0.d
    public final void a(d dVar) {
        float f10;
        float f11;
        float f12;
        int i10;
        if (this.j.ordinal() == 3) {
            a0.h hVar = this.f4391b;
            l(hVar.K, hVar.M, 1);
            return;
        }
        g gVar = this.f4394e;
        boolean z10 = gVar.f4359c;
        a0.h.a aVar = a0.h.a.f89c;
        if (z10 && !gVar.j && this.f4393d == aVar) {
            a0.h hVar2 = this.f4391b;
            int i11 = hVar2.f80s;
            if (i11 == 2) {
                a0.h hVar3 = hVar2.V;
                if (hVar3 != null) {
                    g gVar2 = hVar3.f55e.f4394e;
                    if (gVar2.j) {
                        gVar.d((int) ((gVar2.f4363g * hVar2.f86z) + 0.5f));
                    }
                }
            } else if (i11 == 3) {
                g gVar3 = hVar2.f53d.f4394e;
                if (gVar3.j) {
                    int i12 = hVar2.Z;
                    if (i12 != -1) {
                        if (i12 == 0) {
                            f12 = gVar3.f4363g * hVar2.Y;
                            i10 = (int) (f12 + 0.5f);
                        } else if (i12 != 1) {
                            i10 = 0;
                        } else {
                            f10 = gVar3.f4363g;
                            f11 = hVar2.Y;
                        }
                        gVar.d(i10);
                    } else {
                        f10 = gVar3.f4363g;
                        f11 = hVar2.Y;
                    }
                    f12 = f10 / f11;
                    i10 = (int) (f12 + 0.5f);
                    gVar.d(i10);
                }
            }
        }
        f fVar = this.f4397h;
        boolean z11 = fVar.f4359c;
        ArrayList arrayList = fVar.f4367l;
        if (z11) {
            f fVar2 = this.f4398i;
            boolean z12 = fVar2.f4359c;
            ArrayList arrayList2 = fVar2.f4367l;
            if (z12) {
                if (fVar.j && fVar2.j && gVar.j) {
                    return;
                }
                if (!gVar.j && this.f4393d == aVar) {
                    a0.h hVar4 = this.f4391b;
                    if (hVar4.f79r == 0 && !hVar4.y()) {
                        f fVar3 = (f) arrayList.get(0);
                        f fVar4 = (f) arrayList2.get(0);
                        int i13 = fVar3.f4363g + fVar.f4362f;
                        int i14 = fVar4.f4363g + fVar2.f4362f;
                        fVar.d(i13);
                        fVar2.d(i14);
                        gVar.d(i14 - i13);
                        return;
                    }
                }
                if (!gVar.j && this.f4393d == aVar && this.f4390a == 1 && arrayList.size() > 0 && arrayList2.size() > 0) {
                    f fVar5 = (f) arrayList.get(0);
                    int i15 = (((f) arrayList2.get(0)).f4363g + fVar2.f4362f) - (fVar5.f4363g + fVar.f4362f);
                    int i16 = gVar.f4377m;
                    if (i15 < i16) {
                        gVar.d(i15);
                    } else {
                        gVar.d(i16);
                    }
                }
                if (gVar.j && arrayList.size() > 0 && arrayList2.size() > 0) {
                    f fVar6 = (f) arrayList.get(0);
                    f fVar7 = (f) arrayList2.get(0);
                    int i17 = fVar6.f4363g;
                    int i18 = fVar.f4362f + i17;
                    int i19 = fVar7.f4363g;
                    int i20 = fVar2.f4362f + i19;
                    float f13 = this.f4391b.f60g0;
                    if (fVar6 == fVar7) {
                        f13 = 0.5f;
                    } else {
                        i17 = i18;
                        i19 = i20;
                    }
                    fVar.d((int) ((((i19 - i17) - gVar.f4363g) * f13) + i17 + 0.5f));
                    fVar2.d(fVar.f4363g + gVar.f4363g);
                }
            }
        }
    }

    @Override // b0.p
    public final void d() {
        a0.h hVar;
        a0.h hVar2;
        a0.h hVar3;
        a0.h hVar4;
        f fVar = this.f4382k;
        a0.h hVar5 = this.f4391b;
        boolean z10 = hVar5.f47a;
        g gVar = this.f4394e;
        if (z10) {
            gVar.d(hVar5.k());
        }
        boolean z11 = gVar.j;
        ArrayList arrayList = gVar.f4366k;
        ArrayList arrayList2 = gVar.f4367l;
        a0.h.a aVar = a0.h.a.f90d;
        a0.h.a aVar2 = a0.h.a.f87a;
        a0.h.a aVar3 = a0.h.a.f89c;
        f fVar2 = this.f4398i;
        f fVar3 = this.f4397h;
        if (!z11) {
            a0.h hVar6 = this.f4391b;
            this.f4393d = hVar6.U[1];
            if (hVar6.E) {
                this.f4383l = new a(this);
            }
            a0.h.a aVar4 = this.f4393d;
            if (aVar4 != aVar3) {
                if (aVar4 == aVar && (hVar4 = this.f4391b.V) != null && hVar4.U[1] == aVar2) {
                    int iK = (hVar4.k() - this.f4391b.K.e()) - this.f4391b.M.e();
                    p.b(fVar3, hVar4.f55e.f4397h, this.f4391b.K.e());
                    p.b(fVar2, hVar4.f55e.f4398i, -this.f4391b.M.e());
                    gVar.d(iK);
                    return;
                }
                if (aVar4 == aVar2) {
                    gVar.d(this.f4391b.k());
                }
            }
        } else if (this.f4393d == aVar && (hVar2 = (hVar = this.f4391b).V) != null && hVar2.U[1] == aVar2) {
            p.b(fVar3, hVar2.f55e.f4397h, hVar.K.e());
            p.b(fVar2, hVar2.f55e.f4398i, -this.f4391b.M.e());
            return;
        }
        boolean z12 = gVar.j;
        if (z12) {
            a0.h hVar7 = this.f4391b;
            if (hVar7.f47a) {
                a0.e[] eVarArr = hVar7.R;
                a0.e eVar = eVarArr[2];
                a0.e eVar2 = eVar.f32f;
                if (eVar2 != null && eVarArr[3].f32f != null) {
                    if (hVar7.y()) {
                        fVar3.f4362f = this.f4391b.R[2].e();
                        fVar2.f4362f = -this.f4391b.R[3].e();
                    } else {
                        f fVarH = p.h(this.f4391b.R[2]);
                        if (fVarH != null) {
                            p.b(fVar3, fVarH, this.f4391b.R[2].e());
                        }
                        f fVarH2 = p.h(this.f4391b.R[3]);
                        if (fVarH2 != null) {
                            p.b(fVar2, fVarH2, -this.f4391b.R[3].e());
                        }
                        fVar3.f4358b = true;
                        fVar2.f4358b = true;
                    }
                    a0.h hVar8 = this.f4391b;
                    if (hVar8.E) {
                        p.b(fVar, fVar3, hVar8.f52c0);
                        return;
                    }
                    return;
                }
                if (eVar2 != null) {
                    f fVarH3 = p.h(eVar);
                    if (fVarH3 != null) {
                        p.b(fVar3, fVarH3, this.f4391b.R[2].e());
                        p.b(fVar2, fVar3, gVar.f4363g);
                        a0.h hVar9 = this.f4391b;
                        if (hVar9.E) {
                            p.b(fVar, fVar3, hVar9.f52c0);
                            return;
                        }
                        return;
                    }
                    return;
                }
                a0.e eVar3 = eVarArr[3];
                if (eVar3.f32f != null) {
                    f fVarH4 = p.h(eVar3);
                    if (fVarH4 != null) {
                        p.b(fVar2, fVarH4, -this.f4391b.R[3].e());
                        p.b(fVar3, fVar2, -gVar.f4363g);
                    }
                    a0.h hVar10 = this.f4391b;
                    if (hVar10.E) {
                        p.b(fVar, fVar3, hVar10.f52c0);
                        return;
                    }
                    return;
                }
                a0.e eVar4 = eVarArr[4];
                if (eVar4.f32f != null) {
                    f fVarH5 = p.h(eVar4);
                    if (fVarH5 != null) {
                        p.b(fVar, fVarH5, 0);
                        p.b(fVar3, fVar, -this.f4391b.f52c0);
                        p.b(fVar2, fVar3, gVar.f4363g);
                        return;
                    }
                    return;
                }
                if ((hVar7 instanceof a0.l) || hVar7.V == null || hVar7.i(a0.e.a.f41f).f32f != null) {
                    return;
                }
                a0.h hVar11 = this.f4391b;
                p.b(fVar3, hVar11.V.f55e.f4397h, hVar11.s());
                p.b(fVar2, fVar3, gVar.f4363g);
                a0.h hVar12 = this.f4391b;
                if (hVar12.E) {
                    p.b(fVar, fVar3, hVar12.f52c0);
                    return;
                }
                return;
            }
        }
        if (z12 || this.f4393d != aVar3) {
            gVar.b(this);
        } else {
            a0.h hVar13 = this.f4391b;
            int i10 = hVar13.f80s;
            if (i10 == 2) {
                a0.h hVar14 = hVar13.V;
                if (hVar14 != null) {
                    g gVar2 = hVar14.f55e.f4394e;
                    arrayList2.add(gVar2);
                    gVar2.f4366k.add(gVar);
                    gVar.f4358b = true;
                    arrayList.add(fVar3);
                    arrayList.add(fVar2);
                }
            } else if (i10 == 3 && !hVar13.y()) {
                a0.h hVar15 = this.f4391b;
                if (hVar15.f79r != 3) {
                    g gVar3 = hVar15.f53d.f4394e;
                    arrayList2.add(gVar3);
                    gVar3.f4366k.add(gVar);
                    gVar.f4358b = true;
                    arrayList.add(fVar3);
                    arrayList.add(fVar2);
                }
            }
        }
        a0.h hVar16 = this.f4391b;
        a0.e[] eVarArr2 = hVar16.R;
        a0.e eVar5 = eVarArr2[2];
        a0.e eVar6 = eVar5.f32f;
        if (eVar6 != null && eVarArr2[3].f32f != null) {
            if (hVar16.y()) {
                fVar3.f4362f = this.f4391b.R[2].e();
                fVar2.f4362f = -this.f4391b.R[3].e();
            } else {
                f fVarH6 = p.h(this.f4391b.R[2]);
                f fVarH7 = p.h(this.f4391b.R[3]);
                if (fVarH6 != null) {
                    fVarH6.b(this);
                }
                if (fVarH7 != null) {
                    fVarH7.b(this);
                }
                this.j = p.a.f4400b;
            }
            if (this.f4391b.E) {
                c(fVar, fVar3, 1, this.f4383l);
            }
        } else if (eVar6 != null) {
            f fVarH8 = p.h(eVar5);
            if (fVarH8 != null) {
                p.b(fVar3, fVarH8, this.f4391b.R[2].e());
                c(fVar2, fVar3, 1, gVar);
                if (this.f4391b.E) {
                    c(fVar, fVar3, 1, this.f4383l);
                }
                if (this.f4393d == aVar3) {
                    a0.h hVar17 = this.f4391b;
                    if (hVar17.Y > 0.0f) {
                        l lVar = hVar17.f53d;
                        if (lVar.f4393d == aVar3) {
                            lVar.f4394e.f4366k.add(gVar);
                            arrayList2.add(this.f4391b.f53d.f4394e);
                            gVar.f4357a = this;
                        }
                    }
                }
            }
        } else {
            a0.e eVar7 = eVarArr2[3];
            if (eVar7.f32f != null) {
                f fVarH9 = p.h(eVar7);
                if (fVarH9 != null) {
                    p.b(fVar2, fVarH9, -this.f4391b.R[3].e());
                    c(fVar3, fVar2, -1, gVar);
                    if (this.f4391b.E) {
                        c(fVar, fVar3, 1, this.f4383l);
                    }
                }
            } else {
                a0.e eVar8 = eVarArr2[4];
                if (eVar8.f32f != null) {
                    f fVarH10 = p.h(eVar8);
                    if (fVarH10 != null) {
                        p.b(fVar, fVarH10, 0);
                        c(fVar3, fVar, -1, this.f4383l);
                        c(fVar2, fVar3, 1, gVar);
                    }
                } else if (!(hVar16 instanceof a0.l) && (hVar3 = hVar16.V) != null) {
                    p.b(fVar3, hVar3.f55e.f4397h, hVar16.s());
                    c(fVar2, fVar3, 1, gVar);
                    if (this.f4391b.E) {
                        c(fVar, fVar3, 1, this.f4383l);
                    }
                    if (this.f4393d == aVar3) {
                        a0.h hVar18 = this.f4391b;
                        if (hVar18.Y > 0.0f) {
                            l lVar2 = hVar18.f53d;
                            if (lVar2.f4393d == aVar3) {
                                lVar2.f4394e.f4366k.add(gVar);
                                arrayList2.add(this.f4391b.f53d.f4394e);
                                gVar.f4357a = this;
                            }
                        }
                    }
                }
            }
        }
        if (arrayList2.size() == 0) {
            gVar.f4359c = true;
        }
    }

    @Override // b0.p
    public final void e() {
        f fVar = this.f4397h;
        if (fVar.j) {
            this.f4391b.f50b0 = fVar.f4363g;
        }
    }

    @Override // b0.p
    public final void f() {
        this.f4392c = null;
        this.f4397h.c();
        this.f4398i.c();
        this.f4382k.c();
        this.f4394e.c();
        this.f4396g = false;
    }

    @Override // b0.p
    public final boolean k() {
        return this.f4393d != a0.h.a.f89c || this.f4391b.f80s == 0;
    }

    public final void m() {
        this.f4396g = false;
        f fVar = this.f4397h;
        fVar.c();
        fVar.j = false;
        f fVar2 = this.f4398i;
        fVar2.c();
        fVar2.j = false;
        f fVar3 = this.f4382k;
        fVar3.c();
        fVar3.j = false;
        this.f4394e.j = false;
    }

    public final String toString() {
        return "VerticalRun " + this.f4391b.f65j0;
    }
}
