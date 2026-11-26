package b0;

import androidx.appcompat.view.menu.r;
import androidx.constraintlayout.widget.ConstraintLayout;
import java.util.ArrayList;
import java.util.HashSet;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public a0.i f4349a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f4350b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f4351c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public a0.i f4352d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ArrayList<p> f4353e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public b.InterfaceC0047b f4354f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public b.a f4355g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ArrayList<m> f4356h;

    public final void a(f fVar, int i10, ArrayList arrayList, m mVar) {
        p pVar = fVar.f4360d;
        m mVar2 = pVar.f4392c;
        f fVar2 = pVar.f4398i;
        f fVar3 = pVar.f4397h;
        if (mVar2 == null) {
            a0.i iVar = this.f4349a;
            if (pVar == iVar.f53d || pVar == iVar.f55e) {
                return;
            }
            if (mVar == null) {
                mVar = new m();
                mVar.f4380a = null;
                mVar.f4381b = new ArrayList<>();
                mVar.f4380a = pVar;
                arrayList.add(mVar);
            }
            pVar.f4392c = mVar;
            mVar.f4381b.add(pVar);
            ArrayList arrayList2 = fVar3.f4366k;
            int size = arrayList2.size();
            int i11 = 0;
            int i12 = 0;
            while (i12 < size) {
                Object obj = arrayList2.get(i12);
                i12++;
                d dVar = (d) obj;
                if (dVar instanceof f) {
                    a((f) dVar, i10, arrayList, mVar);
                }
            }
            ArrayList arrayList3 = fVar2.f4366k;
            int size2 = arrayList3.size();
            int i13 = 0;
            while (i13 < size2) {
                Object obj2 = arrayList3.get(i13);
                i13++;
                d dVar2 = (d) obj2;
                if (dVar2 instanceof f) {
                    a((f) dVar2, i10, arrayList, mVar);
                }
            }
            if (i10 == 1 && (pVar instanceof n)) {
                ArrayList arrayList4 = ((n) pVar).f4382k.f4366k;
                int size3 = arrayList4.size();
                int i14 = 0;
                while (i14 < size3) {
                    Object obj3 = arrayList4.get(i14);
                    i14++;
                    d dVar3 = (d) obj3;
                    if (dVar3 instanceof f) {
                        a((f) dVar3, i10, arrayList, mVar);
                    }
                }
            }
            ArrayList arrayList5 = fVar3.f4367l;
            int size4 = arrayList5.size();
            int i15 = 0;
            while (i15 < size4) {
                Object obj4 = arrayList5.get(i15);
                i15++;
                a((f) obj4, i10, arrayList, mVar);
            }
            ArrayList arrayList6 = fVar2.f4367l;
            int size5 = arrayList6.size();
            int i16 = 0;
            while (i16 < size5) {
                Object obj5 = arrayList6.get(i16);
                i16++;
                a((f) obj5, i10, arrayList, mVar);
            }
            if (i10 == 1 && (pVar instanceof n)) {
                ArrayList arrayList7 = ((n) pVar).f4382k.f4367l;
                int size6 = arrayList7.size();
                while (i11 < size6) {
                    Object obj6 = arrayList7.get(i11);
                    i11++;
                    a((f) obj6, i10, arrayList, mVar);
                }
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:134:0x02fc  */
    /* JADX WARN: Code duplicated, block: B:137:0x030e  */
    /* JADX WARN: Code duplicated, block: B:139:0x0320  */
    public final void b(a0.i iVar) {
        a0.h.a[] aVarArr;
        int i10;
        a0.h.a aVar;
        a0.h.a aVar2;
        int iQ;
        int iK;
        a0.h.a aVar3;
        a0.h.a aVar4;
        a0.h.a aVar5;
        a0.h.a aVar6;
        int i11;
        a0.h.a aVar7;
        ArrayList<a0.h> arrayList = iVar.f136r0;
        a0.h.a[] aVarArr2 = iVar.U;
        int size = arrayList.size();
        char c10 = 0;
        int i12 = 0;
        while (i12 < size) {
            a0.h hVar = arrayList.get(i12);
            i12++;
            a0.h hVar2 = hVar;
            a0.h.a[] aVarArr3 = hVar2.U;
            a0.e[] eVarArr = hVar2.R;
            a0.e eVar = hVar2.M;
            a0.e eVar2 = hVar2.K;
            a0.e eVar3 = hVar2.L;
            a0.e eVar4 = hVar2.J;
            a0.h.a aVar8 = aVarArr3[c10];
            a0.h.a aVar9 = aVarArr3[1];
            if (hVar2.f64i0 == 8) {
                hVar2.f47a = true;
            } else {
                float f10 = hVar2.f83w;
                a0.h.a aVar10 = a0.h.a.f89c;
                if (f10 < 1.0f && aVar8 == aVar10) {
                    hVar2.f79r = 2;
                }
                float f11 = hVar2.f86z;
                if (f11 < 1.0f && aVar9 == aVar10) {
                    hVar2.f80s = 2;
                }
                float f12 = hVar2.Y;
                a0.h.a aVar11 = a0.h.a.f88b;
                ArrayList<a0.h> arrayList2 = arrayList;
                a0.h.a aVar12 = a0.h.a.f87a;
                if (f12 <= 0.0f) {
                    aVarArr = aVarArr2;
                } else if (aVar8 == aVar10 && (aVar9 == aVar11 || aVar9 == aVar12)) {
                    aVarArr = aVarArr2;
                    hVar2.f79r = 3;
                } else {
                    aVarArr = aVarArr2;
                    if (aVar9 == aVar10 && (aVar8 == aVar11 || aVar8 == aVar12)) {
                        hVar2.f80s = 3;
                    } else {
                        if (aVar8 == aVar10 && aVar9 == aVar10) {
                            i10 = size;
                            if (hVar2.f79r == 0) {
                                hVar2.f79r = 3;
                            }
                            if (hVar2.f80s == 0) {
                                hVar2.f80s = 3;
                            }
                        }
                        if (aVar8 == aVar10 && hVar2.f79r == 1 && (eVar4.f32f == null || eVar3.f32f == null)) {
                            aVar8 = aVar11;
                        }
                        if (aVar9 == aVar10 && hVar2.f80s == 1 && (eVar2.f32f == null || eVar.f32f == null)) {
                            aVar9 = aVar11;
                        }
                        l lVar = hVar2.f53d;
                        lVar.f4393d = aVar8;
                        int i13 = hVar2.f79r;
                        lVar.f4390a = i13;
                        n nVar = hVar2.f55e;
                        nVar.f4393d = aVar9;
                        int i14 = hVar2.f80s;
                        nVar.f4390a = i14;
                        aVar = a0.h.a.f90d;
                        if ((aVar8 != aVar || aVar8 == aVar12 || aVar8 == aVar11) && (aVar9 == aVar || aVar9 == aVar12 || aVar9 == aVar11)) {
                            aVar2 = aVar8;
                            iQ = hVar2.q();
                            if (aVar2 == aVar) {
                                iQ = (iVar.q() - eVar4.f33g) - eVar3.f33g;
                                aVar2 = aVar12;
                            }
                            iK = hVar2.k();
                            if (aVar9 == aVar) {
                                iK = (iVar.k() - eVar2.f33g) - eVar.f33g;
                                aVar3 = aVar12;
                            } else {
                                aVar3 = aVar9;
                            }
                            f(hVar2, aVar2, iQ, aVar3, iK);
                            hVar2.f53d.f4394e.d(hVar2.q());
                            hVar2.f55e.f4394e.d(hVar2.k());
                            hVar2.f47a = true;
                        } else {
                            if (aVar8 != aVar10 || (aVar9 != aVar11 && aVar9 != aVar12)) {
                                aVar4 = aVar11;
                                aVar5 = aVar9;
                            } else if (i13 == 3) {
                                if (aVar9 == aVar11) {
                                    f(hVar2, aVar11, 0, aVar11, 0);
                                }
                                int iK2 = hVar2.k();
                                f(hVar2, aVar12, (int) ((iK2 * hVar2.Y) + 0.5f), aVar12, iK2);
                                hVar2.f53d.f4394e.d(hVar2.q());
                                hVar2.f55e.f4394e.d(hVar2.k());
                                hVar2.f47a = true;
                            } else {
                                aVar4 = aVar11;
                                if (i13 == 1) {
                                    f(hVar2, aVar4, 0, aVar9, 0);
                                    hVar2.f53d.f4394e.f4377m = hVar2.q();
                                } else {
                                    a0.h.a aVar13 = aVar9;
                                    if (i13 == 2) {
                                        a0.h.a aVar14 = aVarArr[0];
                                        if (aVar14 == aVar12 || aVar14 == aVar) {
                                            f(hVar2, aVar12, (int) ((f10 * iVar.q()) + 0.5f), aVar13, hVar2.k());
                                            hVar2.f53d.f4394e.d(hVar2.q());
                                            hVar2.f55e.f4394e.d(hVar2.k());
                                            hVar2.f47a = true;
                                        } else {
                                            aVar5 = aVar13;
                                        }
                                    } else {
                                        aVar5 = aVar13;
                                        if (eVarArr[0].f32f == null || eVarArr[1].f32f == null) {
                                            aVar12 = aVar12;
                                            aVar12 = aVar12;
                                            f(hVar2, aVar4, 0, aVar5, 0);
                                            hVar2.f53d.f4394e.d(hVar2.q());
                                            hVar2.f55e.f4394e.d(hVar2.k());
                                            hVar2.f47a = true;
                                        }
                                    }
                                }
                            }
                            if (aVar5 != aVar10 || (aVar8 != aVar4 && aVar8 != aVar12)) {
                                aVar12 = aVar12;
                                aVar6 = aVar4;
                                i11 = 1;
                                aVar12 = aVar12;
                                aVar7 = aVar8;
                            } else if (i14 == 3) {
                                if (aVar8 == aVar4) {
                                    f(hVar2, aVar4, 0, aVar4, 0);
                                }
                                int iQ2 = hVar2.q();
                                float f13 = hVar2.Y;
                                if (hVar2.Z == -1) {
                                    f13 = 1.0f / f13;
                                }
                                f(hVar2, aVar12, iQ2, aVar12, (int) ((iQ2 * f13) + 0.5f));
                                hVar2.f53d.f4394e.d(hVar2.q());
                                hVar2.f55e.f4394e.d(hVar2.k());
                                hVar2.f47a = true;
                            } else if (i14 == 1) {
                                f(hVar2, aVar8, 0, aVar4, 0);
                                hVar2.f55e.f4394e.f4377m = hVar2.k();
                            } else {
                                aVar6 = aVar4;
                                a0.h.a aVar15 = aVar8;
                                if (i14 == 2) {
                                    a0.h.a aVar16 = aVarArr[1];
                                    if (aVar16 == aVar12 || aVar16 == aVar) {
                                        f(hVar2, aVar15, hVar2.q(), aVar12, (int) ((f11 * iVar.k()) + 0.5f));
                                        hVar2.f53d.f4394e.d(hVar2.q());
                                        hVar2.f55e.f4394e.d(hVar2.k());
                                        hVar2.f47a = true;
                                    } else {
                                        aVar7 = aVar15;
                                        i11 = 1;
                                    }
                                } else {
                                    aVar7 = aVar15;
                                    if (eVarArr[2].f32f == null || eVarArr[3].f32f == null) {
                                        f(hVar2, aVar6, 0, aVar5, 0);
                                        hVar2.f53d.f4394e.d(hVar2.q());
                                        hVar2.f55e.f4394e.d(hVar2.k());
                                        hVar2.f47a = true;
                                    } else {
                                        i11 = 1;
                                    }
                                }
                            }
                            if (aVar7 == aVar10 && aVar5 == aVar10) {
                                if (i13 == i11 || i14 == i11) {
                                    a0.h.a aVar17 = aVar6;
                                    f(hVar2, aVar17, 0, aVar17, 0);
                                    hVar2.f53d.f4394e.f4377m = hVar2.q();
                                    hVar2.f55e.f4394e.f4377m = hVar2.k();
                                } else if (i14 == 2 && i13 == 2 && aVarArr[0] == aVar12 && aVarArr[i11] == aVar12) {
                                    f(hVar2, aVar12, (int) ((f10 * iVar.q()) + 0.5f), aVar12, (int) ((f11 * iVar.k()) + 0.5f));
                                    hVar2.f53d.f4394e.d(hVar2.q());
                                    hVar2.f55e.f4394e.d(hVar2.k());
                                    hVar2.f47a = true;
                                }
                            }
                        }
                        aVarArr2 = aVarArr;
                        size = i10;
                        arrayList = arrayList2;
                    }
                }
                i10 = size;
                if (aVar8 == aVar10) {
                    aVar8 = aVar11;
                }
                if (aVar9 == aVar10) {
                    aVar9 = aVar11;
                }
                l lVar2 = hVar2.f53d;
                lVar2.f4393d = aVar8;
                int i15 = hVar2.f79r;
                lVar2.f4390a = i15;
                n nVar2 = hVar2.f55e;
                nVar2.f4393d = aVar9;
                int i16 = hVar2.f80s;
                nVar2.f4390a = i16;
                aVar = a0.h.a.f90d;
                if (aVar8 != aVar) {
                    aVar2 = aVar8;
                    iQ = hVar2.q();
                    if (aVar2 == aVar) {
                        iQ = (iVar.q() - eVar4.f33g) - eVar3.f33g;
                        aVar2 = aVar12;
                    }
                    iK = hVar2.k();
                    if (aVar9 == aVar) {
                        iK = (iVar.k() - eVar2.f33g) - eVar.f33g;
                        aVar3 = aVar12;
                    } else {
                        aVar3 = aVar9;
                    }
                    f(hVar2, aVar2, iQ, aVar3, iK);
                    hVar2.f53d.f4394e.d(hVar2.q());
                    hVar2.f55e.f4394e.d(hVar2.k());
                    hVar2.f47a = true;
                } else {
                    aVar2 = aVar8;
                    iQ = hVar2.q();
                    if (aVar2 == aVar) {
                        iQ = (iVar.q() - eVar4.f33g) - eVar3.f33g;
                        aVar2 = aVar12;
                    }
                    iK = hVar2.k();
                    if (aVar9 == aVar) {
                        iK = (iVar.k() - eVar2.f33g) - eVar.f33g;
                        aVar3 = aVar12;
                    } else {
                        aVar3 = aVar9;
                    }
                    f(hVar2, aVar2, iQ, aVar3, iK);
                    hVar2.f53d.f4394e.d(hVar2.q());
                    hVar2.f55e.f4394e.d(hVar2.k());
                    hVar2.f47a = true;
                }
                aVarArr2 = aVarArr;
                size = i10;
                arrayList = arrayList2;
            }
            c10 = 0;
        }
    }

    public final void c() {
        a0.i iVar = this.f4349a;
        ArrayList<m> arrayList = this.f4356h;
        ArrayList<p> arrayList2 = this.f4353e;
        arrayList2.clear();
        a0.i iVar2 = this.f4352d;
        iVar2.f53d.f();
        iVar2.f55e.f();
        arrayList2.add(iVar2.f53d);
        arrayList2.add(iVar2.f55e);
        ArrayList<a0.h> arrayList3 = iVar2.f136r0;
        int size = arrayList3.size();
        HashSet hashSet = null;
        int i10 = 0;
        while (i10 < size) {
            a0.h hVar = arrayList3.get(i10);
            i10++;
            a0.h hVar2 = hVar;
            if (hVar2 instanceof a0.k) {
                j jVar = new j(hVar2);
                hVar2.f53d.f();
                hVar2.f55e.f();
                jVar.f4395f = ((a0.k) hVar2).f124v0;
                arrayList2.add(jVar);
            } else {
                if (hVar2.x()) {
                    if (hVar2.f49b == null) {
                        hVar2.f49b = new c(hVar2, 0);
                    }
                    if (hashSet == null) {
                        hashSet = new HashSet();
                    }
                    hashSet.add(hVar2.f49b);
                } else {
                    arrayList2.add(hVar2.f53d);
                }
                if (hVar2.y()) {
                    if (hVar2.f51c == null) {
                        hVar2.f51c = new c(hVar2, 1);
                    }
                    if (hashSet == null) {
                        hashSet = new HashSet();
                    }
                    hashSet.add(hVar2.f51c);
                } else {
                    arrayList2.add(hVar2.f55e);
                }
                if (hVar2 instanceof a0.l) {
                    arrayList2.add(new k(hVar2));
                }
            }
        }
        if (hashSet != null) {
            arrayList2.addAll(hashSet);
        }
        int size2 = arrayList2.size();
        int i11 = 0;
        while (i11 < size2) {
            p pVar = arrayList2.get(i11);
            i11++;
            pVar.f();
        }
        int size3 = arrayList2.size();
        int i12 = 0;
        while (i12 < size3) {
            p pVar2 = arrayList2.get(i12);
            i12++;
            p pVar3 = pVar2;
            if (pVar3.f4391b != iVar2) {
                pVar3.d();
            }
        }
        arrayList.clear();
        e(iVar.f53d, 0, arrayList);
        e(iVar.f55e, 1, arrayList);
        this.f4350b = false;
    }

    public final int d(a0.i iVar, int i10) {
        ArrayList<m> arrayList;
        int i11;
        long j;
        float f10;
        long j10;
        ArrayList<m> arrayList2 = this.f4356h;
        int size = arrayList2.size();
        long j11 = 0;
        int i12 = 0;
        long jMax = 0;
        while (i12 < size) {
            p pVar = arrayList2.get(i12).f4380a;
            if (!(pVar instanceof c) ? !(i10 != 0 ? (pVar instanceof n) : (pVar instanceof l)) : ((c) pVar).f4395f != i10) {
                f fVar = (i10 == 0 ? iVar.f53d : iVar.f55e).f4397h;
                f fVar2 = (i10 == 0 ? iVar.f53d : iVar.f55e).f4398i;
                f fVar3 = pVar.f4397h;
                f fVar4 = pVar.f4398i;
                boolean zContains = fVar3.f4367l.contains(fVar);
                boolean zContains2 = fVar4.f4367l.contains(fVar2);
                long j12 = pVar.j();
                if (zContains && zContains2) {
                    long jB = m.b(fVar3, j11);
                    long jA = m.a(fVar4, j11);
                    long j13 = jB - j12;
                    int i13 = fVar4.f4362f;
                    arrayList = arrayList2;
                    i11 = size;
                    if (j13 >= (-i13)) {
                        j13 += (long) i13;
                    }
                    long j14 = fVar3.f4362f;
                    long j15 = ((-jA) - j12) - j14;
                    if (j15 >= j14) {
                        j15 -= j14;
                    }
                    a0.h hVar = pVar.f4391b;
                    if (i10 == 0) {
                        f10 = hVar.f58f0;
                    } else if (i10 == 1) {
                        f10 = hVar.f60g0;
                    } else {
                        hVar.getClass();
                        f10 = -1.0f;
                    }
                    if (f10 > 0.0f) {
                        j10 = (long) ((j13 / (1.0f - f10)) + (j15 / f10));
                    } else {
                        j10 = 0;
                    }
                    float f11 = j10;
                    j = (((long) fVar3.f4362f) + ((((long) ((f11 * f10) + 0.5f)) + j12) + ((long) r.d(1.0f, f10, f11, 0.5f)))) - ((long) fVar4.f4362f);
                } else {
                    arrayList = arrayList2;
                    i11 = size;
                    if (zContains) {
                        j = Math.max(m.b(fVar3, fVar3.f4362f), ((long) fVar3.f4362f) + j12);
                    } else if (zContains2) {
                        j = Math.max(-m.a(fVar4, fVar4.f4362f), ((long) (-fVar4.f4362f)) + j12);
                    } else {
                        j = (pVar.j() + ((long) fVar3.f4362f)) - ((long) fVar4.f4362f);
                    }
                }
            } else {
                arrayList = arrayList2;
                i11 = size;
                j = j11;
            }
            jMax = Math.max(jMax, j);
            i12++;
            arrayList2 = arrayList;
            size = i11;
            j11 = 0;
        }
        return (int) jMax;
    }

    public final void e(p pVar, int i10, ArrayList<m> arrayList) {
        f fVar = pVar.f4397h;
        f fVar2 = pVar.f4398i;
        ArrayList arrayList2 = fVar.f4366k;
        int size = arrayList2.size();
        int i11 = 0;
        int i12 = 0;
        while (i12 < size) {
            Object obj = arrayList2.get(i12);
            i12++;
            d dVar = (d) obj;
            if (dVar instanceof f) {
                a((f) dVar, i10, arrayList, null);
            } else if (dVar instanceof p) {
                a(((p) dVar).f4397h, i10, arrayList, null);
            }
        }
        ArrayList arrayList3 = fVar2.f4366k;
        int size2 = arrayList3.size();
        int i13 = 0;
        while (i13 < size2) {
            Object obj2 = arrayList3.get(i13);
            i13++;
            d dVar2 = (d) obj2;
            if (dVar2 instanceof f) {
                a((f) dVar2, i10, arrayList, null);
            } else if (dVar2 instanceof p) {
                a(((p) dVar2).f4398i, i10, arrayList, null);
            }
        }
        if (i10 == 1) {
            ArrayList arrayList4 = ((n) pVar).f4382k.f4366k;
            int size3 = arrayList4.size();
            while (i11 < size3) {
                Object obj3 = arrayList4.get(i11);
                i11++;
                d dVar3 = (d) obj3;
                if (dVar3 instanceof f) {
                    a((f) dVar3, i10, arrayList, null);
                }
            }
        }
    }

    public final void f(a0.h hVar, a0.h.a aVar, int i10, a0.h.a aVar2, int i11) {
        b.a aVar3 = this.f4355g;
        aVar3.f4338a = aVar;
        aVar3.f4339b = aVar2;
        aVar3.f4340c = i10;
        aVar3.f4341d = i11;
        ((ConstraintLayout.b) this.f4354f).b(hVar, aVar3);
        hVar.O(aVar3.f4342e);
        hVar.L(aVar3.f4343f);
        hVar.E = aVar3.f4345h;
        hVar.I(aVar3.f4344g);
    }

    public final void g() {
        a aVar;
        e eVar = this;
        ArrayList<a0.h> arrayList = eVar.f4349a.f136r0;
        int size = arrayList.size();
        char c10 = 0;
        int i10 = 0;
        while (i10 < size) {
            int i11 = i10 + 1;
            a0.h hVar = arrayList.get(i10);
            if (!hVar.f47a) {
                a0.h.a[] aVarArr = hVar.U;
                a0.h.a aVar2 = aVarArr[c10];
                a0.h.a aVar3 = aVarArr[1];
                int i12 = hVar.f79r;
                int i13 = hVar.f80s;
                a0.h.a aVar4 = a0.h.a.f89c;
                a0.h.a aVar5 = a0.h.a.f88b;
                boolean z10 = aVar2 == aVar5 || (aVar2 == aVar4 && i12 == 1);
                boolean z11 = aVar3 == aVar5 || (aVar3 == aVar4 && i13 == 1);
                g gVar = hVar.f53d.f4394e;
                boolean z12 = gVar.j;
                g gVar2 = hVar.f55e.f4394e;
                boolean z13 = gVar2.j;
                boolean z14 = z10;
                a0.h.a aVar6 = a0.h.a.f87a;
                if (z12 && z13) {
                    eVar.f(hVar, aVar6, gVar.f4363g, aVar6, gVar2.f4363g);
                    hVar.f47a = true;
                } else if (z12 && z11) {
                    f(hVar, aVar6, gVar.f4363g, aVar5, gVar2.f4363g);
                    if (aVar3 == aVar4) {
                        hVar.f55e.f4394e.f4377m = hVar.k();
                    } else {
                        hVar.f55e.f4394e.d(hVar.k());
                        hVar.f47a = true;
                    }
                } else if (z13 && z14) {
                    f(hVar, aVar5, gVar.f4363g, aVar6, gVar2.f4363g);
                    if (aVar2 == aVar4) {
                        hVar.f53d.f4394e.f4377m = hVar.q();
                    } else {
                        hVar.f53d.f4394e.d(hVar.q());
                        hVar.f47a = true;
                    }
                }
                if (hVar.f47a && (aVar = hVar.f55e.f4383l) != null) {
                    aVar.d(hVar.f52c0);
                }
                c10 = 0;
                eVar = this;
            }
            i10 = i11;
        }
    }
}
