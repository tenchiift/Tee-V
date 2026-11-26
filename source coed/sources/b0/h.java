package b0;

import java.util.HashSet;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final b.a f4378a = new b.a();

    public static boolean a(a0.h hVar) {
        a0.h.a[] aVarArr = hVar.U;
        a0.h.a aVar = aVarArr[0];
        a0.h.a aVar2 = aVarArr[1];
        a0.h hVar2 = hVar.V;
        a0.i iVar = hVar2 != null ? (a0.i) hVar2 : null;
        a0.h.a aVar3 = a0.h.a.f87a;
        if (iVar != null) {
            a0.h.a aVar4 = iVar.U[0];
        }
        if (iVar != null) {
            a0.h.a aVar5 = iVar.U[1];
        }
        a0.h.a aVar6 = a0.h.a.f89c;
        a0.h.a aVar7 = a0.h.a.f88b;
        boolean z10 = aVar == aVar3 || hVar.A() || aVar == aVar7 || (aVar == aVar6 && hVar.f79r == 0 && hVar.Y == 0.0f && hVar.t(0)) || (aVar == aVar6 && hVar.f79r == 1 && hVar.u(0, hVar.q()));
        boolean z11 = aVar2 == aVar3 || hVar.B() || aVar2 == aVar7 || (aVar2 == aVar6 && hVar.f80s == 0 && hVar.Y == 0.0f && hVar.t(1)) || (aVar2 == aVar6 && hVar.f80s == 1 && hVar.u(1, hVar.k()));
        return (hVar.Y > 0.0f && (z10 || z11)) || (z10 && z11);
    }

    public static void b(int i10, a0.h hVar, b.InterfaceC0047b interfaceC0047b, boolean z10) {
        a0.e eVar;
        a0.e eVar2;
        a0.e eVar3;
        a0.e eVar4;
        if (hVar.f70m) {
            return;
        }
        if (!(hVar instanceof a0.i) && hVar.z() && a(hVar)) {
            a0.i.V(hVar, interfaceC0047b, new b.a());
        }
        a0.e eVarI = hVar.i(a0.e.a.f36a);
        a0.e eVarI2 = hVar.i(a0.e.a.f38c);
        int iD = eVarI.d();
        int iD2 = eVarI2.d();
        HashSet<a0.e> hashSet = eVarI.f27a;
        a0.h.a aVar = a0.h.a.f89c;
        if (hashSet != null && eVarI.f29c) {
            Iterator<a0.e> it = hashSet.iterator();
            while (it.hasNext()) {
                a0.e next = it.next();
                a0.h hVar2 = next.f30d;
                int i11 = i10 + 1;
                boolean zA = a(hVar2);
                a0.e eVar5 = hVar2.J;
                a0.e eVar6 = hVar2.L;
                if (hVar2.z() && zA) {
                    a0.i.V(hVar2, interfaceC0047b, new b.a());
                }
                boolean z11 = (next == eVar5 && (eVar4 = eVar6.f32f) != null && eVar4.f29c) || (next == eVar6 && (eVar3 = eVar5.f32f) != null && eVar3.f29c);
                a0.h.a aVar2 = hVar2.U[0];
                if (aVar2 != aVar || zA) {
                    if (!hVar2.z()) {
                        if (next == eVar5 && eVar6.f32f == null) {
                            int iE = eVar5.e() + iD;
                            hVar2.J(iE, hVar2.q() + iE);
                            b(i11, hVar2, interfaceC0047b, z10);
                        } else if (next == eVar6 && eVar5.f32f == null) {
                            int iE2 = iD - eVar6.e();
                            hVar2.J(iE2 - hVar2.q(), iE2);
                            b(i11, hVar2, interfaceC0047b, z10);
                        } else if (z11 && !hVar2.x()) {
                            c(i11, hVar2, interfaceC0047b, z10);
                        }
                    }
                } else if (aVar2 == aVar && hVar2.f82v >= 0 && hVar2.u >= 0 && (hVar2.f64i0 == 8 || (hVar2.f79r == 0 && hVar2.Y == 0.0f))) {
                    if (!hVar2.x() && !hVar2.G && z11 && !hVar2.x()) {
                        d(i11, hVar, interfaceC0047b, hVar2, z10);
                    }
                }
            }
        }
        if (hVar instanceof a0.k) {
            return;
        }
        HashSet<a0.e> hashSet2 = eVarI2.f27a;
        if (hashSet2 != null && eVarI2.f29c) {
            Iterator<a0.e> it2 = hashSet2.iterator();
            while (it2.hasNext()) {
                a0.e next2 = it2.next();
                a0.h hVar3 = next2.f30d;
                int i12 = i10 + 1;
                boolean zA2 = a(hVar3);
                a0.e eVar7 = hVar3.J;
                a0.e eVar8 = hVar3.L;
                if (hVar3.z() && zA2) {
                    a0.i.V(hVar3, interfaceC0047b, new b.a());
                }
                boolean z12 = (next2 == eVar7 && (eVar2 = eVar8.f32f) != null && eVar2.f29c) || (next2 == eVar8 && (eVar = eVar7.f32f) != null && eVar.f29c);
                a0.h.a aVar3 = hVar3.U[0];
                if (aVar3 != aVar || zA2) {
                    if (!hVar3.z()) {
                        if (next2 == eVar7 && eVar8.f32f == null) {
                            int iE3 = eVar7.e() + iD2;
                            hVar3.J(iE3, hVar3.q() + iE3);
                            b(i12, hVar3, interfaceC0047b, z10);
                        } else if (next2 == eVar8 && eVar7.f32f == null) {
                            int iE4 = iD2 - eVar8.e();
                            hVar3.J(iE4 - hVar3.q(), iE4);
                            b(i12, hVar3, interfaceC0047b, z10);
                        } else if (z12 && !hVar3.x()) {
                            c(i12, hVar3, interfaceC0047b, z10);
                        }
                    }
                } else if (aVar3 == aVar && hVar3.f82v >= 0 && hVar3.u >= 0) {
                    if (hVar3.f64i0 == 8 || (hVar3.f79r == 0 && hVar3.Y == 0.0f)) {
                        if (!hVar3.x() && !hVar3.G && z12 && !hVar3.x()) {
                            d(i12, hVar, interfaceC0047b, hVar3, z10);
                        }
                    }
                }
            }
        }
        hVar.f70m = true;
    }

    public static void c(int i10, a0.h hVar, b.InterfaceC0047b interfaceC0047b, boolean z10) {
        float f10 = hVar.f58f0;
        a0.e eVar = hVar.J;
        int iD = eVar.f32f.d();
        a0.e eVar2 = hVar.L;
        int iD2 = eVar2.f32f.d();
        int iE = eVar.e() + iD;
        int iE2 = iD2 - eVar2.e();
        if (iD == iD2) {
            f10 = 0.5f;
        } else {
            iD = iE;
            iD2 = iE2;
        }
        int iQ = hVar.q();
        int i11 = (iD2 - iD) - iQ;
        if (iD > iD2) {
            i11 = (iD - iD2) - iQ;
        }
        int i12 = ((int) (i11 > 0 ? (f10 * i11) + 0.5f : f10 * i11)) + iD;
        int i13 = i12 + iQ;
        if (iD > iD2) {
            i13 = i12 - iQ;
        }
        hVar.J(i12, i13);
        b(i10 + 1, hVar, interfaceC0047b, z10);
    }

    public static void d(int i10, a0.h hVar, b.InterfaceC0047b interfaceC0047b, a0.h hVar2, boolean z10) {
        float f10 = hVar2.f58f0;
        a0.e eVar = hVar2.J;
        int iE = eVar.e() + eVar.f32f.d();
        a0.e eVar2 = hVar2.L;
        int iD = eVar2.f32f.d() - eVar2.e();
        if (iD >= iE) {
            int iQ = hVar2.q();
            if (hVar2.f64i0 != 8) {
                int i11 = hVar2.f79r;
                if (i11 == 2) {
                    iQ = (int) (hVar2.f58f0 * 0.5f * (hVar instanceof a0.i ? hVar.q() : hVar.V.q()));
                } else if (i11 == 0) {
                    iQ = iD - iE;
                }
                iQ = Math.max(hVar2.u, iQ);
                int i12 = hVar2.f82v;
                if (i12 > 0) {
                    iQ = Math.min(i12, iQ);
                }
            }
            int i13 = iE + ((int) ((f10 * ((iD - iE) - iQ)) + 0.5f));
            hVar2.J(i13, iQ + i13);
            b(i10 + 1, hVar2, interfaceC0047b, z10);
        }
    }

    public static void e(int i10, a0.h hVar, b.InterfaceC0047b interfaceC0047b) {
        float f10 = hVar.f60g0;
        a0.e eVar = hVar.K;
        int iD = eVar.f32f.d();
        a0.e eVar2 = hVar.M;
        int iD2 = eVar2.f32f.d();
        int iE = eVar.e() + iD;
        int iE2 = iD2 - eVar2.e();
        if (iD == iD2) {
            f10 = 0.5f;
        } else {
            iD = iE;
            iD2 = iE2;
        }
        int iK = hVar.k();
        int i11 = (iD2 - iD) - iK;
        if (iD > iD2) {
            i11 = (iD - iD2) - iK;
        }
        int i12 = (int) (i11 > 0 ? (f10 * i11) + 0.5f : f10 * i11);
        int i13 = iD + i12;
        int i14 = i13 + iK;
        if (iD > iD2) {
            i13 = iD - i12;
            i14 = i13 - iK;
        }
        hVar.K(i13, i14);
        g(i10 + 1, hVar, interfaceC0047b);
    }

    public static void f(int i10, a0.h hVar, b.InterfaceC0047b interfaceC0047b, a0.h hVar2) {
        float f10 = hVar2.f60g0;
        a0.e eVar = hVar2.K;
        int iE = eVar.e() + eVar.f32f.d();
        a0.e eVar2 = hVar2.M;
        int iD = eVar2.f32f.d() - eVar2.e();
        if (iD >= iE) {
            int iK = hVar2.k();
            if (hVar2.f64i0 != 8) {
                int i11 = hVar2.f80s;
                if (i11 == 2) {
                    iK = (int) (f10 * 0.5f * (hVar instanceof a0.i ? hVar.k() : hVar.V.k()));
                } else if (i11 == 0) {
                    iK = iD - iE;
                }
                iK = Math.max(hVar2.f84x, iK);
                int i12 = hVar2.f85y;
                if (i12 > 0) {
                    iK = Math.min(i12, iK);
                }
            }
            int i13 = iE + ((int) ((f10 * ((iD - iE) - iK)) + 0.5f));
            hVar2.K(i13, iK + i13);
            g(i10 + 1, hVar2, interfaceC0047b);
        }
    }

    public static void g(int i10, a0.h hVar, b.InterfaceC0047b interfaceC0047b) {
        a0.e eVar;
        a0.e eVar2;
        a0.e eVar3;
        a0.e eVar4;
        if (hVar.f72n) {
            return;
        }
        if (!(hVar instanceof a0.i) && hVar.z() && a(hVar)) {
            a0.i.V(hVar, interfaceC0047b, new b.a());
        }
        a0.e eVarI = hVar.i(a0.e.a.f37b);
        a0.e eVarI2 = hVar.i(a0.e.a.f39d);
        int iD = eVarI.d();
        int iD2 = eVarI2.d();
        HashSet<a0.e> hashSet = eVarI.f27a;
        a0.h.a aVar = a0.h.a.f89c;
        if (hashSet != null && eVarI.f29c) {
            Iterator<a0.e> it = hashSet.iterator();
            while (it.hasNext()) {
                a0.e next = it.next();
                a0.h hVar2 = next.f30d;
                int i11 = i10 + 1;
                boolean zA = a(hVar2);
                a0.e eVar5 = hVar2.K;
                a0.e eVar6 = hVar2.M;
                if (hVar2.z() && zA) {
                    a0.i.V(hVar2, interfaceC0047b, new b.a());
                }
                boolean z10 = (next == eVar5 && (eVar4 = eVar6.f32f) != null && eVar4.f29c) || (next == eVar6 && (eVar3 = eVar5.f32f) != null && eVar3.f29c);
                a0.h.a aVar2 = hVar2.U[1];
                if (aVar2 != aVar || zA) {
                    if (!hVar2.z()) {
                        if (next == eVar5 && eVar6.f32f == null) {
                            int iE = eVar5.e() + iD;
                            hVar2.K(iE, hVar2.k() + iE);
                            g(i11, hVar2, interfaceC0047b);
                        } else if (next == eVar6 && eVar5.f32f == null) {
                            int iE2 = iD - eVar6.e();
                            hVar2.K(iE2 - hVar2.k(), iE2);
                            g(i11, hVar2, interfaceC0047b);
                        } else if (z10 && !hVar2.y()) {
                            e(i11, hVar2, interfaceC0047b);
                        }
                    }
                } else if (aVar2 == aVar && hVar2.f85y >= 0 && hVar2.f84x >= 0 && (hVar2.f64i0 == 8 || (hVar2.f80s == 0 && hVar2.Y == 0.0f))) {
                    if (!hVar2.y() && !hVar2.G && z10 && !hVar2.y()) {
                        f(i11, hVar, interfaceC0047b, hVar2);
                    }
                }
            }
        }
        char c10 = 1;
        if (hVar instanceof a0.k) {
            return;
        }
        HashSet<a0.e> hashSet2 = eVarI2.f27a;
        if (hashSet2 != null && eVarI2.f29c) {
            Iterator<a0.e> it2 = hashSet2.iterator();
            while (it2.hasNext()) {
                a0.e next2 = it2.next();
                a0.h hVar3 = next2.f30d;
                int i12 = i10 + 1;
                boolean zA2 = a(hVar3);
                a0.e eVar7 = hVar3.K;
                a0.e eVar8 = hVar3.M;
                if (hVar3.z() && zA2) {
                    a0.i.V(hVar3, interfaceC0047b, new b.a());
                }
                boolean z11 = (next2 == eVar7 && (eVar2 = eVar8.f32f) != null && eVar2.f29c) || (next2 == eVar8 && (eVar = eVar7.f32f) != null && eVar.f29c);
                a0.h.a aVar3 = hVar3.U[1];
                if (aVar3 != aVar || zA2) {
                    if (!hVar3.z()) {
                        if (next2 == eVar7 && eVar8.f32f == null) {
                            int iE3 = eVar7.e() + iD2;
                            hVar3.K(iE3, hVar3.k() + iE3);
                            g(i12, hVar3, interfaceC0047b);
                        } else if (next2 == eVar8 && eVar7.f32f == null) {
                            int iE4 = iD2 - eVar8.e();
                            hVar3.K(iE4 - hVar3.k(), iE4);
                            g(i12, hVar3, interfaceC0047b);
                        } else if (z11 && !hVar3.y()) {
                            e(i12, hVar3, interfaceC0047b);
                        }
                    }
                } else if (aVar3 == aVar && hVar3.f85y >= 0 && hVar3.f84x >= 0 && (hVar3.f64i0 == 8 || (hVar3.f80s == 0 && hVar3.Y == 0.0f))) {
                    if (!hVar3.y() && !hVar3.G && z11 && !hVar3.y()) {
                        f(i12, hVar, interfaceC0047b, hVar3);
                    }
                }
            }
        }
        a0.e eVarI3 = hVar.i(a0.e.a.f40e);
        if (eVarI3.f27a != null && eVarI3.f29c) {
            int iD3 = eVarI3.d();
            for (a0.e eVar9 : eVarI3.f27a) {
                a0.h hVar4 = eVar9.f30d;
                int i13 = i10 + 1;
                boolean zA3 = a(hVar4);
                a0.e eVar10 = hVar4.N;
                if (hVar4.z() && zA3) {
                    a0.i.V(hVar4, interfaceC0047b, new b.a());
                }
                if (hVar4.U[c10] != aVar || zA3) {
                    if (hVar4.z()) {
                        continue;
                    } else if (eVar9 == eVar10) {
                        int iE5 = eVar9.e() + iD3;
                        if (hVar4.E) {
                            int i14 = iE5 - hVar4.f52c0;
                            int i15 = hVar4.X + i14;
                            hVar4.f50b0 = i14;
                            hVar4.K.l(i14);
                            hVar4.M.l(i15);
                            eVar10.l(iE5);
                            hVar4.f68l = true;
                        }
                        g(i13, hVar4, interfaceC0047b);
                    }
                }
                c10 = 1;
            }
        }
        hVar.f72n = true;
    }
}
