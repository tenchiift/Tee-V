package y;

import java.util.ArrayList;
import java.util.Arrays;
import y.e.b;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static boolean f36942q;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final e f36946d;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final c f36954m;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public b f36957p;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f36943a = 1000;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f36944b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f36945c = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f36947e = 32;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f36948f = 32;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f36950h = false;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean[] f36951i = new boolean[32];
    public int j = 1;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f36952k = 0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f36953l = 32;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public f[] f36955n = new f[1000];

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f36956o = 0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public b[] f36949g = new b[32];

    public interface a {
        f a(boolean[] zArr);
    }

    public d() {
        s();
        c cVar = new c();
        cVar.f36939a = new s0.d();
        cVar.f36940b = new s0.d();
        cVar.f36941c = new f[32];
        this.f36954m = cVar;
        e eVar = new e(cVar);
        eVar.f36958f = new f[128];
        eVar.f36959g = new f[128];
        eVar.f36960h = 0;
        eVar.f36961i = eVar.new b();
        this.f36946d = eVar;
        this.f36957p = new b(cVar);
    }

    public static int n(Object obj) {
        f fVar = ((a0.e) obj).f35i;
        if (fVar != null) {
            return (int) (fVar.f36968e + 0.5f);
        }
        return 0;
    }

    public final f a(f.a aVar) {
        s0.d dVar = this.f36954m.f36940b;
        int i10 = dVar.f32335b;
        Object obj = null;
        if (i10 > 0) {
            int i11 = i10 - 1;
            Object[] objArr = dVar.f32334a;
            Object obj2 = objArr[i11];
            objArr[i11] = null;
            dVar.f32335b = i11;
            obj = obj2;
        }
        f fVar = (f) obj;
        if (fVar == null) {
            fVar = new f(aVar);
            fVar.f36972i = aVar;
        } else {
            fVar.c();
            fVar.f36972i = aVar;
        }
        int i12 = this.f36956o;
        int i13 = this.f36943a;
        if (i12 >= i13) {
            int i14 = i13 * 2;
            this.f36943a = i14;
            this.f36955n = (f[]) Arrays.copyOf(this.f36955n, i14);
        }
        f[] fVarArr = this.f36955n;
        int i15 = this.f36956o;
        this.f36956o = i15 + 1;
        fVarArr[i15] = fVar;
        return fVar;
    }

    public final void b(f fVar, f fVar2, int i10, float f10, f fVar3, f fVar4, int i11, int i12) {
        b bVarL = l();
        if (fVar2 == fVar3) {
            bVarL.f36937d.j(fVar, 1.0f);
            bVarL.f36937d.j(fVar4, 1.0f);
            bVarL.f36937d.j(fVar2, -2.0f);
        } else if (f10 == 0.5f) {
            bVarL.f36937d.j(fVar, 1.0f);
            bVarL.f36937d.j(fVar2, -1.0f);
            bVarL.f36937d.j(fVar3, -1.0f);
            bVarL.f36937d.j(fVar4, 1.0f);
            if (i10 > 0 || i11 > 0) {
                bVarL.f36935b = (-i10) + i11;
            }
        } else if (f10 <= 0.0f) {
            bVarL.f36937d.j(fVar, -1.0f);
            bVarL.f36937d.j(fVar2, 1.0f);
            bVarL.f36935b = i10;
        } else if (f10 >= 1.0f) {
            bVarL.f36937d.j(fVar4, -1.0f);
            bVarL.f36937d.j(fVar3, 1.0f);
            bVarL.f36935b = -i11;
        } else {
            float f11 = 1.0f - f10;
            bVarL.f36937d.j(fVar, f11 * 1.0f);
            bVarL.f36937d.j(fVar2, f11 * (-1.0f));
            bVarL.f36937d.j(fVar3, (-1.0f) * f10);
            bVarL.f36937d.j(fVar4, 1.0f * f10);
            if (i10 > 0 || i11 > 0) {
                bVarL.f36935b = (i11 * f10) + ((-i10) * f11);
            }
        }
        if (i12 != 8) {
            bVarL.b(this, i12);
        }
        c(bVarL);
    }

    /* JADX WARN: Code duplicated, block: B:115:0x019c  */
    /* JADX WARN: Code duplicated, block: B:53:0x00c1  */
    /* JADX WARN: Code duplicated, block: B:54:0x00c3  */
    /* JADX WARN: Code duplicated, block: B:71:0x00e6  */
    /* JADX WARN: Code duplicated, block: B:72:0x00e8  */
    public final void c(b bVar) {
        boolean z10;
        f.a aVar;
        boolean z11;
        f fVarF;
        boolean z12 = true;
        if (this.f36952k + 1 >= this.f36953l || this.j + 1 >= this.f36948f) {
            o();
        }
        if (bVar.f36938e) {
            z10 = false;
        } else {
            ArrayList<f> arrayList = bVar.f36936c;
            if (this.f36949g.length != 0) {
                boolean z13 = false;
                while (!z13) {
                    int iH = bVar.f36937d.h();
                    for (int i10 = 0; i10 < iH; i10++) {
                        f fVarE = bVar.f36937d.e(i10);
                        if (fVarE.f36966c != -1 || fVarE.f36969f) {
                            arrayList.add(fVarE);
                        }
                    }
                    int size = arrayList.size();
                    if (size > 0) {
                        for (int i11 = 0; i11 < size; i11++) {
                            f fVar = arrayList.get(i11);
                            if (fVar.f36969f) {
                                bVar.h(this, fVar, true);
                            } else {
                                bVar.i(this, this.f36949g[fVar.f36966c], true);
                            }
                        }
                        arrayList.clear();
                    } else {
                        z13 = true;
                    }
                }
                if (bVar.f36934a != null && bVar.f36937d.h() == 0) {
                    bVar.f36938e = true;
                    this.f36944b = true;
                }
            }
            if (bVar.e()) {
                return;
            }
            float f10 = bVar.f36935b;
            if (f10 < 0.0f) {
                bVar.f36935b = f10 * (-1.0f);
                bVar.f36937d.f();
            }
            int iH2 = bVar.f36937d.h();
            f fVar2 = null;
            f fVar3 = null;
            int i12 = 0;
            float f11 = 0.0f;
            boolean z14 = false;
            float f12 = 0.0f;
            boolean z15 = false;
            while (true) {
                aVar = f.a.f36975a;
                if (i12 >= iH2) {
                    break;
                }
                float fI = bVar.f36937d.i(i12);
                f fVarE2 = bVar.f36937d.e(i12);
                if (fVarE2.f36972i == aVar) {
                    if (fVar2 == null) {
                        if (fVarE2.f36974l <= 1) {
                            z14 = true;
                        } else {
                            z14 = false;
                        }
                        f11 = fI;
                        fVar2 = fVarE2;
                    } else if (f11 > fI) {
                        if (fVarE2.f36974l <= 1) {
                            z14 = true;
                        } else {
                            z14 = false;
                        }
                        f11 = fI;
                        fVar2 = fVarE2;
                    } else if (!z14 && fVarE2.f36974l <= 1) {
                        f11 = fI;
                        fVar2 = fVarE2;
                        z14 = true;
                    }
                } else if (fVar2 == null && fI < 0.0f) {
                    if (fVar3 == null) {
                        if (fVarE2.f36974l <= 1) {
                            z15 = true;
                        } else {
                            z15 = false;
                        }
                        f12 = fI;
                        fVar3 = fVarE2;
                    } else if (f12 > fI) {
                        if (fVarE2.f36974l <= 1) {
                            z15 = true;
                        } else {
                            z15 = false;
                        }
                        f12 = fI;
                        fVar3 = fVarE2;
                    } else if (!z15 && fVarE2.f36974l <= 1) {
                        f12 = fI;
                        fVar3 = fVarE2;
                        z15 = true;
                    }
                }
                i12++;
            }
            if (fVar2 == null) {
                fVar2 = fVar3;
            }
            if (fVar2 == null) {
                z11 = true;
            } else {
                bVar.g(fVar2);
                z11 = false;
            }
            if (bVar.f36937d.h() == 0) {
                bVar.f36938e = true;
            }
            if (z11) {
                if (this.j + 1 >= this.f36948f) {
                    o();
                }
                f fVarA = a(f.a.f36976b);
                int i13 = this.f36945c + 1;
                this.f36945c = i13;
                this.j++;
                fVarA.f36965b = i13;
                c cVar = this.f36954m;
                cVar.f36941c[i13] = fVarA;
                bVar.f36934a = fVarA;
                int i14 = this.f36952k;
                h(bVar);
                if (this.f36952k == i14 + 1) {
                    b bVar2 = this.f36957p;
                    bVar2.f36934a = null;
                    bVar2.f36937d.clear();
                    for (int i15 = 0; i15 < bVar.f36937d.h(); i15++) {
                        bVar2.f36937d.c(bVar.f36937d.e(i15), bVar.f36937d.i(i15), true);
                    }
                    r(this.f36957p);
                    if (fVarA.f36966c == -1) {
                        if (bVar.f36934a == fVarA && (fVarF = bVar.f(null, fVarA)) != null) {
                            bVar.g(fVarF);
                        }
                        if (!bVar.f36938e) {
                            bVar.f36934a.e(this, bVar);
                        }
                        cVar.f36939a.b(bVar);
                        this.f36952k--;
                    }
                } else {
                    z12 = false;
                }
            } else {
                z12 = false;
            }
            f fVar4 = bVar.f36934a;
            if (fVar4 == null) {
                return;
            }
            if (fVar4.f36972i != aVar && bVar.f36935b < 0.0f) {
                return;
            } else {
                z10 = z12;
            }
        }
        if (z10) {
            return;
        }
        h(bVar);
    }

    public final void d(f fVar, int i10) {
        int i11 = fVar.f36966c;
        if (i11 == -1) {
            fVar.d(this, i10);
            for (int i12 = 0; i12 < this.f36945c + 1; i12++) {
                f fVar2 = this.f36954m.f36941c[i12];
            }
            return;
        }
        if (i11 == -1) {
            b bVarL = l();
            bVarL.f36934a = fVar;
            float f10 = i10;
            fVar.f36968e = f10;
            bVarL.f36935b = f10;
            bVarL.f36938e = true;
            c(bVarL);
            return;
        }
        b bVar = this.f36949g[i11];
        if (bVar.f36938e) {
            bVar.f36935b = i10;
            return;
        }
        if (bVar.f36937d.h() == 0) {
            bVar.f36938e = true;
            bVar.f36935b = i10;
            return;
        }
        b bVarL2 = l();
        if (i10 < 0) {
            bVarL2.f36935b = i10 * (-1);
            bVarL2.f36937d.j(fVar, 1.0f);
        } else {
            bVarL2.f36935b = i10;
            bVarL2.f36937d.j(fVar, -1.0f);
        }
        c(bVarL2);
    }

    public final void e(f fVar, f fVar2, int i10, int i11) {
        if (i11 == 8 && fVar2.f36969f && fVar.f36966c == -1) {
            fVar.d(this, fVar2.f36968e + i10);
            return;
        }
        b bVarL = l();
        boolean z10 = false;
        if (i10 != 0) {
            if (i10 < 0) {
                i10 *= -1;
                z10 = true;
            }
            bVarL.f36935b = i10;
        }
        if (z10) {
            bVarL.f36937d.j(fVar, 1.0f);
            bVarL.f36937d.j(fVar2, -1.0f);
        } else {
            bVarL.f36937d.j(fVar, -1.0f);
            bVarL.f36937d.j(fVar2, 1.0f);
        }
        if (i11 != 8) {
            bVarL.b(this, i11);
        }
        c(bVarL);
    }

    public final void f(f fVar, f fVar2, int i10, int i11) {
        b bVarL = l();
        f fVarM = m();
        fVarM.f36967d = 0;
        bVarL.c(fVar, fVar2, fVarM, i10);
        if (i11 != 8) {
            bVarL.f36937d.j(j(i11), (int) (bVarL.f36937d.g(fVarM) * (-1.0f)));
        }
        c(bVarL);
    }

    public final void g(f fVar, f fVar2, int i10, int i11) {
        b bVarL = l();
        f fVarM = m();
        fVarM.f36967d = 0;
        bVarL.d(fVar, fVar2, fVarM, i10);
        if (i11 != 8) {
            bVarL.f36937d.j(j(i11), (int) (bVarL.f36937d.g(fVarM) * (-1.0f)));
        }
        c(bVarL);
    }

    public final void h(b bVar) {
        int i10;
        if (bVar.f36938e) {
            bVar.f36934a.d(this, bVar.f36935b);
        } else {
            b[] bVarArr = this.f36949g;
            int i11 = this.f36952k;
            bVarArr[i11] = bVar;
            f fVar = bVar.f36934a;
            fVar.f36966c = i11;
            this.f36952k = i11 + 1;
            fVar.e(this, bVar);
        }
        if (this.f36944b) {
            int i12 = 0;
            while (i12 < this.f36952k) {
                if (this.f36949g[i12] == null) {
                    System.out.println("WTF");
                }
                b bVar2 = this.f36949g[i12];
                if (bVar2 != null && bVar2.f36938e) {
                    bVar2.f36934a.d(this, bVar2.f36935b);
                    this.f36954m.f36939a.b(bVar2);
                    this.f36949g[i12] = null;
                    int i13 = i12 + 1;
                    int i14 = i13;
                    while (true) {
                        i10 = this.f36952k;
                        if (i13 >= i10) {
                            break;
                        }
                        b[] bVarArr2 = this.f36949g;
                        int i15 = i13 - 1;
                        b bVar3 = bVarArr2[i13];
                        bVarArr2[i15] = bVar3;
                        f fVar2 = bVar3.f36934a;
                        if (fVar2.f36966c == i13) {
                            fVar2.f36966c = i15;
                        }
                        i14 = i13;
                        i13++;
                    }
                    if (i14 < i10) {
                        this.f36949g[i14] = null;
                    }
                    this.f36952k = i10 - 1;
                    i12--;
                }
                i12++;
            }
            this.f36944b = false;
        }
    }

    public final void i() {
        for (int i10 = 0; i10 < this.f36952k; i10++) {
            b bVar = this.f36949g[i10];
            bVar.f36934a.f36968e = bVar.f36935b;
        }
    }

    public final f j(int i10) {
        if (this.j + 1 >= this.f36948f) {
            o();
        }
        f fVarA = a(f.a.f36977c);
        float[] fArr = fVarA.f36971h;
        int i11 = this.f36945c + 1;
        this.f36945c = i11;
        this.j++;
        fVarA.f36965b = i11;
        fVarA.f36967d = i10;
        this.f36954m.f36941c[i11] = fVarA;
        e eVar = this.f36946d;
        eVar.f36961i.f36962a = fVarA;
        Arrays.fill(fArr, 0.0f);
        fArr[fVarA.f36967d] = 1.0f;
        eVar.j(fVarA);
        return fVarA;
    }

    public final f k(Object obj) {
        if (obj == null) {
            return null;
        }
        if (this.j + 1 >= this.f36948f) {
            o();
        }
        if (!(obj instanceof a0.e)) {
            return null;
        }
        a0.e eVar = (a0.e) obj;
        f fVar = eVar.f35i;
        if (fVar == null) {
            eVar.k();
            fVar = eVar.f35i;
        }
        int i10 = fVar.f36965b;
        c cVar = this.f36954m;
        if (i10 != -1 && i10 <= this.f36945c && cVar.f36941c[i10] != null) {
            return fVar;
        }
        if (i10 != -1) {
            fVar.c();
        }
        int i11 = this.f36945c + 1;
        this.f36945c = i11;
        this.j++;
        fVar.f36965b = i11;
        fVar.f36972i = f.a.f36975a;
        cVar.f36941c[i11] = fVar;
        return fVar;
    }

    public final b l() {
        Object obj;
        c cVar = this.f36954m;
        s0.d dVar = cVar.f36939a;
        int i10 = dVar.f32335b;
        if (i10 > 0) {
            int i11 = i10 - 1;
            Object[] objArr = dVar.f32334a;
            obj = objArr[i11];
            objArr[i11] = null;
            dVar.f32335b = i11;
        } else {
            obj = null;
        }
        b bVar = (b) obj;
        if (bVar == null) {
            return new b(cVar);
        }
        bVar.f36934a = null;
        bVar.f36937d.clear();
        bVar.f36935b = 0.0f;
        bVar.f36938e = false;
        return bVar;
    }

    public final f m() {
        if (this.j + 1 >= this.f36948f) {
            o();
        }
        f fVarA = a(f.a.f36976b);
        int i10 = this.f36945c + 1;
        this.f36945c = i10;
        this.j++;
        fVarA.f36965b = i10;
        this.f36954m.f36941c[i10] = fVarA;
        return fVarA;
    }

    public final void o() {
        int i10 = this.f36947e * 2;
        this.f36947e = i10;
        this.f36949g = (b[]) Arrays.copyOf(this.f36949g, i10);
        c cVar = this.f36954m;
        cVar.f36941c = (f[]) Arrays.copyOf(cVar.f36941c, this.f36947e);
        int i11 = this.f36947e;
        this.f36951i = new boolean[i11];
        this.f36948f = i11;
        this.f36953l = i11;
    }

    public final void p() throws Exception {
        e eVar = this.f36946d;
        if (eVar.e()) {
            i();
            return;
        }
        if (!this.f36950h) {
            q(eVar);
            return;
        }
        for (int i10 = 0; i10 < this.f36952k; i10++) {
            if (!this.f36949g[i10].f36938e) {
                q(eVar);
                return;
            }
        }
        i();
    }

    public final void q(e eVar) throws Exception {
        for (int i10 = 0; i10 < this.f36952k; i10++) {
            b bVar = this.f36949g[i10];
            f.a aVar = bVar.f36934a.f36972i;
            f.a aVar2 = f.a.f36975a;
            if (aVar != aVar2) {
                float f10 = 0.0f;
                if (bVar.f36935b < 0.0f) {
                    boolean z10 = false;
                    int i11 = 0;
                    while (!z10) {
                        i11++;
                        float f11 = Float.MAX_VALUE;
                        int i12 = 0;
                        int i13 = -1;
                        int i14 = -1;
                        int i15 = 0;
                        while (i12 < this.f36952k) {
                            b bVar2 = this.f36949g[i12];
                            if (bVar2.f36934a.f36972i != aVar2 && !bVar2.f36938e && bVar2.f36935b < f10) {
                                int iH = bVar2.f36937d.h();
                                for (int i16 = 0; i16 < iH; i16++) {
                                    f fVarE = bVar2.f36937d.e(i16);
                                    float fG = bVar2.f36937d.g(fVarE);
                                    if (fG > 0.0f) {
                                        for (int i17 = 0; i17 < 9; i17++) {
                                            float f12 = fVarE.f36970g[i17] / fG;
                                            if ((f12 < f11 && i17 == i15) || i17 > i15) {
                                                i15 = i17;
                                                i14 = fVarE.f36965b;
                                                i13 = i12;
                                                f11 = f12;
                                            }
                                        }
                                    }
                                }
                            }
                            i12++;
                            f10 = 0.0f;
                        }
                        if (i13 != -1) {
                            b bVar3 = this.f36949g[i13];
                            bVar3.f36934a.f36966c = -1;
                            bVar3.g(this.f36954m.f36941c[i14]);
                            f fVar = bVar3.f36934a;
                            fVar.f36966c = i13;
                            fVar.e(this, bVar3);
                        } else {
                            z10 = true;
                        }
                        if (i11 > this.j / 2) {
                            z10 = true;
                        }
                        f10 = 0.0f;
                    }
                    break;
                }
            }
        }
        r(eVar);
        i();
    }

    public final void r(a aVar) {
        for (int i10 = 0; i10 < this.j; i10++) {
            this.f36951i[i10] = false;
        }
        boolean z10 = false;
        int i11 = 0;
        while (!z10) {
            i11++;
            if (i11 >= this.j * 2) {
                return;
            }
            f fVar = ((b) aVar).f36934a;
            if (fVar != null) {
                this.f36951i[fVar.f36965b] = true;
            }
            f fVarA = aVar.a(this.f36951i);
            if (fVarA != null) {
                boolean[] zArr = this.f36951i;
                int i12 = fVarA.f36965b;
                if (zArr[i12]) {
                    return;
                } else {
                    zArr[i12] = true;
                }
            }
            if (fVarA != null) {
                float f10 = Float.MAX_VALUE;
                int i13 = -1;
                for (int i14 = 0; i14 < this.f36952k; i14++) {
                    b bVar = this.f36949g[i14];
                    if (bVar.f36934a.f36972i != f.a.f36975a && !bVar.f36938e && bVar.f36937d.a(fVarA)) {
                        float fG = bVar.f36937d.g(fVarA);
                        if (fG < 0.0f) {
                            float f11 = (-bVar.f36935b) / fG;
                            if (f11 < f10) {
                                i13 = i14;
                                f10 = f11;
                            }
                        }
                    }
                }
                if (i13 > -1) {
                    b bVar2 = this.f36949g[i13];
                    bVar2.f36934a.f36966c = -1;
                    bVar2.g(fVarA);
                    f fVar2 = bVar2.f36934a;
                    fVar2.f36966c = i13;
                    fVar2.e(this, bVar2);
                }
            } else {
                z10 = true;
            }
        }
    }

    public final void s() {
        for (int i10 = 0; i10 < this.f36952k; i10++) {
            b bVar = this.f36949g[i10];
            if (bVar != null) {
                this.f36954m.f36939a.b(bVar);
            }
            this.f36949g[i10] = null;
        }
    }

    public final void t() {
        c cVar;
        int i10 = 0;
        while (true) {
            cVar = this.f36954m;
            f[] fVarArr = cVar.f36941c;
            if (i10 >= fVarArr.length) {
                break;
            }
            f fVar = fVarArr[i10];
            if (fVar != null) {
                fVar.c();
            }
            i10++;
        }
        s0.d dVar = cVar.f36940b;
        f[] fVarArr2 = this.f36955n;
        int length = this.f36956o;
        dVar.getClass();
        if (length > fVarArr2.length) {
            length = fVarArr2.length;
        }
        for (int i11 = 0; i11 < length; i11++) {
            f fVar2 = fVarArr2[i11];
            int i12 = dVar.f32335b;
            Object[] objArr = dVar.f32334a;
            if (i12 < objArr.length) {
                objArr[i12] = fVar2;
                dVar.f32335b = i12 + 1;
            }
        }
        this.f36956o = 0;
        Arrays.fill(cVar.f36941c, (Object) null);
        this.f36945c = 0;
        e eVar = this.f36946d;
        eVar.f36960h = 0;
        eVar.f36935b = 0.0f;
        this.j = 1;
        for (int i13 = 0; i13 < this.f36952k; i13++) {
            b bVar = this.f36949g[i13];
        }
        s();
        this.f36952k = 0;
        this.f36957p = new b(cVar);
    }
}
