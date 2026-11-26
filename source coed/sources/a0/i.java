package a0;

import androidx.constraintlayout.widget.ConstraintLayout;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class i extends p {
    public int A0;
    public int B0;
    public d[] C0;
    public d[] D0;
    public int E0;
    public boolean F0;
    public boolean G0;
    public WeakReference<e> H0;
    public WeakReference<e> I0;
    public WeakReference<e> J0;
    public WeakReference<e> K0;
    public final HashSet<h> L0;
    public final b0.b.a M0;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public final b0.b f92s0 = new b0.b(this);

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public final b0.e f93t0;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public int f94u0;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public b0.b.InterfaceC0047b f95v0;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public boolean f96w0;

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public final y.d f97x0;

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public int f98y0;

    /* JADX INFO: renamed from: z0, reason: collision with root package name */
    public int f99z0;

    public i() {
        b0.e eVar = new b0.e();
        eVar.f4350b = true;
        eVar.f4351c = true;
        eVar.f4353e = new ArrayList<>();
        new ArrayList();
        eVar.f4354f = null;
        eVar.f4355g = new b0.b.a();
        eVar.f4356h = new ArrayList<>();
        eVar.f4349a = this;
        eVar.f4352d = this;
        this.f93t0 = eVar;
        this.f95v0 = null;
        this.f96w0 = false;
        this.f97x0 = new y.d();
        this.A0 = 0;
        this.B0 = 0;
        this.C0 = new d[4];
        this.D0 = new d[4];
        this.E0 = 257;
        this.F0 = false;
        this.G0 = false;
        this.H0 = null;
        this.I0 = null;
        this.J0 = null;
        this.K0 = null;
        this.L0 = new HashSet<>();
        this.M0 = new b0.b.a();
    }

    public static void V(h hVar, b0.b.InterfaceC0047b interfaceC0047b, b0.b.a aVar) {
        int i10;
        int i11;
        if (interfaceC0047b == null) {
            return;
        }
        int i12 = hVar.f64i0;
        int[] iArr = hVar.f81t;
        if (i12 == 8 || (hVar instanceof k) || (hVar instanceof b)) {
            aVar.f4342e = 0;
            aVar.f4343f = 0;
            return;
        }
        h.a[] aVarArr = hVar.U;
        aVar.f4338a = aVarArr[0];
        aVar.f4339b = aVarArr[1];
        aVar.f4340c = hVar.q();
        aVar.f4341d = hVar.k();
        aVar.f4346i = false;
        aVar.j = 0;
        h.a aVar2 = aVar.f4338a;
        h.a aVar3 = h.a.f89c;
        boolean z10 = aVar2 == aVar3;
        boolean z11 = aVar.f4339b == aVar3;
        boolean z12 = z10 && hVar.Y > 0.0f;
        boolean z13 = z11 && hVar.Y > 0.0f;
        h.a aVar4 = h.a.f88b;
        h.a aVar5 = h.a.f87a;
        if (z10 && hVar.t(0) && hVar.f79r == 0 && !z12) {
            aVar.f4338a = aVar4;
            if (z11 && hVar.f80s == 0) {
                aVar.f4338a = aVar5;
            }
            z10 = false;
        }
        if (z11 && hVar.t(1) && hVar.f80s == 0 && !z13) {
            aVar.f4339b = aVar4;
            if (z10 && hVar.f79r == 0) {
                aVar.f4339b = aVar5;
            }
            z11 = false;
        }
        if (hVar.A()) {
            aVar.f4338a = aVar5;
            z10 = false;
        }
        if (hVar.B()) {
            aVar.f4339b = aVar5;
            z11 = false;
        }
        if (z12) {
            if (iArr[0] == 4) {
                aVar.f4338a = aVar5;
            } else if (!z11) {
                if (aVar.f4339b == aVar5) {
                    i11 = aVar.f4341d;
                } else {
                    aVar.f4338a = aVar4;
                    ((ConstraintLayout.b) interfaceC0047b).b(hVar, aVar);
                    i11 = aVar.f4343f;
                }
                aVar.f4338a = aVar5;
                aVar.f4340c = (int) (hVar.Y * i11);
            }
        }
        if (z13) {
            if (iArr[1] == 4) {
                aVar.f4339b = aVar5;
            } else if (!z10) {
                if (aVar.f4338a == aVar5) {
                    i10 = aVar.f4340c;
                } else {
                    aVar.f4339b = aVar4;
                    ((ConstraintLayout.b) interfaceC0047b).b(hVar, aVar);
                    i10 = aVar.f4342e;
                }
                aVar.f4339b = aVar5;
                if (hVar.Z == -1) {
                    aVar.f4341d = (int) (i10 / hVar.Y);
                } else {
                    aVar.f4341d = (int) (hVar.Y * i10);
                }
            }
        }
        ((ConstraintLayout.b) interfaceC0047b).b(hVar, aVar);
        hVar.O(aVar.f4342e);
        hVar.L(aVar.f4343f);
        hVar.E = aVar.f4345h;
        hVar.I(aVar.f4344g);
        aVar.j = 0;
    }

    @Override // a0.p, a0.h
    public final void C() {
        this.f97x0.t();
        this.f98y0 = 0;
        this.f99z0 = 0;
        super.C();
    }

    @Override // a0.h
    public final void P(boolean z10, boolean z11) {
        super.P(z10, z11);
        int size = this.f136r0.size();
        for (int i10 = 0; i10 < size; i10++) {
            this.f136r0.get(i10).P(z10, z11);
        }
    }

    /* JADX WARN: Code duplicated, block: B:339:0x0604  */
    /* JADX WARN: Code duplicated, block: B:341:0x060d  */
    /* JADX WARN: Code duplicated, block: B:348:0x0626  */
    /* JADX WARN: Code duplicated, block: B:349:0x062d  */
    /* JADX WARN: Code duplicated, block: B:355:0x0640  */
    /* JADX WARN: Code duplicated, block: B:361:0x0658  */
    /* JADX WARN: Code duplicated, block: B:364:0x065e  */
    /* JADX WARN: Code duplicated, block: B:366:0x0666 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:369:0x0674  */
    /* JADX WARN: Code duplicated, block: B:375:0x0684  */
    /* JADX WARN: Code duplicated, block: B:379:0x068f  */
    /* JADX WARN: Code duplicated, block: B:382:0x069a A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:384:0x06a0  */
    /* JADX WARN: Code duplicated, block: B:387:0x06a7  */
    /* JADX WARN: Code duplicated, block: B:391:0x06ae  */
    /* JADX WARN: Code duplicated, block: B:394:0x06b8  */
    /* JADX WARN: Code duplicated, block: B:396:0x06c4  */
    /* JADX WARN: Code duplicated, block: B:400:0x06d5  */
    /* JADX WARN: Code duplicated, block: B:405:0x06e9 A[Catch: Exception -> 0x06f7, LOOP:12: B:404:0x06e7->B:405:0x06e9, LOOP_END, TryCatch #5 {Exception -> 0x06f7, blocks: (B:403:0x06df, B:405:0x06e9, B:409:0x0702), top: B:536:0x06df }] */
    /* JADX WARN: Code duplicated, block: B:414:0x070f A[Catch: Exception -> 0x073a, TRY_LEAVE, TryCatch #4 {Exception -> 0x073a, blocks: (B:412:0x0709, B:414:0x070f), top: B:534:0x0709 }] */
    /* JADX WARN: Code duplicated, block: B:427:0x0742  */
    /* JADX WARN: Code duplicated, block: B:430:0x074c A[Catch: Exception -> 0x072e, TRY_ENTER, TryCatch #1 {Exception -> 0x072e, blocks: (B:418:0x0727, B:430:0x074c, B:432:0x0752, B:435:0x0770, B:437:0x0776, B:441:0x078c), top: B:528:0x0727 }] */
    /* JADX WARN: Code duplicated, block: B:435:0x0770 A[Catch: Exception -> 0x072e, TRY_ENTER, TryCatch #1 {Exception -> 0x072e, blocks: (B:418:0x0727, B:430:0x074c, B:432:0x0752, B:435:0x0770, B:437:0x0776, B:441:0x078c), top: B:528:0x0727 }] */
    /* JADX WARN: Code duplicated, block: B:447:0x079b A[Catch: Exception -> 0x07c0, TryCatch #0 {Exception -> 0x07c0, blocks: (B:428:0x0748, B:433:0x076c, B:445:0x0797, B:447:0x079b, B:449:0x07a1), top: B:526:0x0748 }] */
    /* JADX WARN: Code duplicated, block: B:456:0x07c3  */
    /* JADX WARN: Code duplicated, block: B:466:0x07fb  */
    /* JADX WARN: Code duplicated, block: B:468:0x0814  */
    /* JADX WARN: Code duplicated, block: B:470:0x082a  */
    /* JADX WARN: Code duplicated, block: B:472:0x082e  */
    /* JADX WARN: Code duplicated, block: B:475:0x083a  */
    /* JADX WARN: Code duplicated, block: B:477:0x0843 A[LOOP:15: B:476:0x0841->B:477:0x0843, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:481:0x0856 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:496:0x08ba  */
    /* JADX WARN: Code duplicated, block: B:499:0x08cc  */
    /* JADX WARN: Code duplicated, block: B:502:0x08e6  */
    /* JADX WARN: Code duplicated, block: B:503:0x08f0  */
    /* JADX WARN: Code duplicated, block: B:505:0x08f3  */
    /* JADX WARN: Code duplicated, block: B:507:0x08f9 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:513:0x090f A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:517:0x0923 A[PHI: r15 r25
      0x0923: PHI (r15v10 boolean) = (r15v9 boolean), (r15v14 boolean), (r15v14 boolean), (r15v14 boolean) binds: [B:504:0x08f1, B:512:0x090d, B:513:0x090f, B:515:0x0915] A[DONT_GENERATE, DONT_INLINE]
      0x0923: PHI (r25v7 boolean) = (r25v6 boolean), (r25v8 boolean), (r25v8 boolean), (r25v8 boolean) binds: [B:504:0x08f1, B:512:0x090d, B:513:0x090f, B:515:0x0915] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:519:0x0929  */
    /* JADX WARN: Code duplicated, block: B:523:0x093b  */
    /* JADX WARN: Code duplicated, block: B:534:0x0709 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:590:0x06c9 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:593:0x092a A[SYNTHETIC] */
    /* JADX WARN: Type inference failed for: r14v4 */
    /* JADX WARN: Type inference failed for: r14v5, types: [boolean] */
    /* JADX WARN: Type inference failed for: r14v9 */
    @Override // a0.p
    public final void R() {
        Object obj;
        int i10;
        int i11;
        h.a aVar;
        h.a aVar2;
        e eVar;
        h.a aVar3;
        y.d dVar;
        h.a aVar4;
        boolean z10;
        boolean z11;
        char c10;
        boolean z12;
        int i12;
        int i13;
        boolean zW;
        boolean z13;
        int i14;
        boolean z14;
        boolean z15;
        int i15;
        e eVar2;
        h.a aVar5;
        boolean z16;
        e eVar3;
        boolean[] zArr;
        boolean[] zArr2;
        int i16;
        int iMax;
        int iMax2;
        ?? r14;
        int i17;
        boolean zW2;
        int size;
        int i18;
        h hVar;
        int i19;
        e eVar4;
        WeakReference<e> weakReference;
        WeakReference<e> weakReference2;
        WeakReference<e> weakReference3;
        WeakReference<e> weakReference4;
        Object obj2;
        h hVar2;
        int i20;
        h.a aVar6;
        h.a aVar7;
        b0.o oVar;
        b0.o oVar2;
        int i21;
        int iQ;
        int i22;
        int iK;
        int size2;
        int i23;
        int i24;
        b0.o oVar3;
        int iB;
        b0.o oVar4;
        b0.o oVar5;
        int i25;
        e eVar5;
        this.f48a0 = 0;
        this.f50b0 = 0;
        this.F0 = false;
        this.G0 = false;
        int size3 = this.f136r0.size();
        int iMax3 = Math.max(0, q());
        int iMax4 = Math.max(0, k());
        h.a[] aVarArr = this.U;
        h.a aVar8 = aVarArr[1];
        h.a aVar9 = aVarArr[0];
        int i26 = this.f94u0;
        h.a aVar10 = h.a.f89c;
        e eVar6 = this.K;
        e eVar7 = this.J;
        h.a aVar11 = h.a.f87a;
        if (i26 == 0 && m.b(this.E0, 1)) {
            b0.b.InterfaceC0047b interfaceC0047b = this.f95v0;
            h.a aVar12 = aVarArr[0];
            h.a aVar13 = aVarArr[1];
            E();
            ArrayList<h> arrayList = this.f136r0;
            int size4 = arrayList.size();
            for (int i27 = 0; i27 < size4; i27++) {
                arrayList.get(i27).E();
            }
            boolean z17 = this.f96w0;
            if (aVar12 == aVar11) {
                J(0, q());
            } else {
                eVar7.l(0);
                this.f48a0 = 0;
            }
            boolean z18 = false;
            int i28 = 0;
            boolean z19 = false;
            while (i28 < size4) {
                boolean z20 = z18;
                h hVar3 = arrayList.get(i28);
                int i29 = i28;
                if (hVar3 instanceof k) {
                    k kVar = (k) hVar3;
                    eVar5 = eVar7;
                    if (kVar.f124v0 == 1) {
                        int i30 = kVar.f121s0;
                        if (i30 != -1) {
                            kVar.R(i30);
                        } else if (kVar.f122t0 != -1 && A()) {
                            kVar.R(q() - kVar.f122t0);
                        } else if (A()) {
                            kVar.R((int) ((kVar.f120r0 * q()) + 0.5f));
                        }
                        z20 = true;
                    }
                } else {
                    eVar5 = eVar7;
                    if ((hVar3 instanceof b) && ((b) hVar3).U() == 0) {
                        z18 = z20;
                        z19 = true;
                    }
                    i28 = i29 + 1;
                    eVar7 = eVar5;
                }
                z18 = z20;
                i28 = i29 + 1;
                eVar7 = eVar5;
            }
            obj = eVar7;
            if (z18) {
                for (int i31 = 0; i31 < size4; i31 = i25 + 1) {
                    h hVar4 = arrayList.get(i31);
                    if (hVar4 instanceof k) {
                        k kVar2 = (k) hVar4;
                        i25 = i31;
                        if (kVar2.f124v0 == 1) {
                            b0.h.b(0, kVar2, interfaceC0047b, z17);
                        }
                    } else {
                        i25 = i31;
                    }
                }
            }
            b0.h.b(0, this, interfaceC0047b, z17);
            if (z19) {
                for (int i32 = 0; i32 < size4; i32++) {
                    h hVar5 = arrayList.get(i32);
                    if (hVar5 instanceof b) {
                        b bVar = (b) hVar5;
                        if (bVar.U() == 0 && bVar.T()) {
                            b0.h.b(1, bVar, interfaceC0047b, z17);
                        }
                    }
                }
            }
            if (aVar13 == aVar11) {
                K(0, k());
            } else {
                eVar6.l(0);
                this.f50b0 = 0;
            }
            int i33 = 0;
            boolean z21 = false;
            boolean z22 = false;
            while (i33 < size4) {
                h hVar6 = arrayList.get(i33);
                int i34 = i33;
                if (hVar6 instanceof k) {
                    k kVar3 = (k) hVar6;
                    if (kVar3.f124v0 == 0) {
                        int i35 = kVar3.f121s0;
                        if (i35 != -1) {
                            kVar3.R(i35);
                        } else if (kVar3.f122t0 != -1 && B()) {
                            kVar3.R(k() - kVar3.f122t0);
                        } else if (B()) {
                            kVar3.R((int) ((kVar3.f120r0 * k()) + 0.5f));
                        }
                        z21 = true;
                    }
                } else if ((hVar6 instanceof b) && ((b) hVar6).U() == 1) {
                    z22 = true;
                }
                i33 = i34 + 1;
            }
            if (z21) {
                for (int i36 = 0; i36 < size4; i36++) {
                    h hVar7 = arrayList.get(i36);
                    if (hVar7 instanceof k) {
                        k kVar4 = (k) hVar7;
                        if (kVar4.f124v0 == 0) {
                            b0.h.g(1, kVar4, interfaceC0047b);
                        }
                    }
                }
            }
            b0.h.g(0, this, interfaceC0047b);
            if (z22) {
                for (int i37 = 0; i37 < size4; i37++) {
                    h hVar8 = arrayList.get(i37);
                    if (hVar8 instanceof b) {
                        b bVar2 = (b) hVar8;
                        if (bVar2.U() == 1 && bVar2.T()) {
                            b0.h.g(1, bVar2, interfaceC0047b);
                        }
                    }
                }
            }
            for (int i38 = 0; i38 < size4; i38++) {
                h hVar9 = arrayList.get(i38);
                if (hVar9.z() && b0.h.a(hVar9)) {
                    V(hVar9, interfaceC0047b, b0.h.f4378a);
                    if (!(hVar9 instanceof k)) {
                        b0.h.b(0, hVar9, interfaceC0047b, z17);
                        b0.h.g(0, hVar9, interfaceC0047b);
                    } else if (((k) hVar9).f124v0 == 0) {
                        b0.h.g(0, hVar9, interfaceC0047b);
                    } else {
                        b0.h.b(0, hVar9, interfaceC0047b, z17);
                    }
                }
            }
            for (int i39 = 0; i39 < size3; i39++) {
                h hVar10 = this.f136r0.get(i39);
                if (hVar10.z() && !(hVar10 instanceof k) && !(hVar10 instanceof b) && !(hVar10 instanceof o) && !hVar10.G) {
                    h.a aVarJ = hVar10.j(0);
                    h.a aVarJ2 = hVar10.j(1);
                    if (aVarJ != aVar10 || hVar10.f79r == 1 || aVarJ2 != aVar10 || hVar10.f80s == 1) {
                        V(hVar10, this.f95v0, new b0.b.a());
                    }
                }
            }
        } else {
            iMax4 = iMax4;
            obj = eVar7;
        }
        h.a aVar14 = h.a.f88b;
        y.d dVar2 = this.f97x0;
        if (size3 <= 2 || !((aVar9 == aVar14 || aVar8 == aVar14) && m.b(this.E0, 1024))) {
            i10 = iMax3;
            i11 = size3;
            aVar = aVar14;
            aVar2 = aVar9;
            eVar = eVar6;
            aVar3 = aVar11;
            dVar = dVar2;
            aVar4 = aVar8;
        } else {
            b0.b.InterfaceC0047b interfaceC0047b2 = this.f95v0;
            ArrayList<h> arrayList2 = this.f136r0;
            int size5 = arrayList2.size();
            int i40 = 0;
            while (true) {
                if (i40 < size5) {
                    h hVar11 = arrayList2.get(i40);
                    h.a aVar15 = aVarArr[0];
                    int i41 = i40;
                    h.a aVar16 = aVarArr[1];
                    eVar = eVar6;
                    h.a[] aVarArr2 = hVar11.U;
                    i11 = size3;
                    if (b0.i.b(aVar15, aVar16, aVarArr2[0], aVarArr2[1]) && !(hVar11 instanceof j)) {
                        i40 = i41 + 1;
                        eVar6 = eVar;
                        size3 = i11;
                    } else {
                        i20 = iMax3;
                        aVar = aVar14;
                        aVar6 = aVar8;
                        aVar7 = aVar9;
                        aVar3 = aVar11;
                        dVar = dVar2;
                    }
                } else {
                    i11 = size3;
                    eVar = eVar6;
                    i20 = iMax3;
                    aVar6 = aVar8;
                    ArrayList arrayList3 = null;
                    int i42 = 0;
                    ArrayList arrayList4 = null;
                    ArrayList arrayList5 = null;
                    ArrayList arrayList6 = null;
                    ArrayList arrayList7 = null;
                    ArrayList arrayList8 = null;
                    while (i42 < size5) {
                        int i43 = i42;
                        h hVar12 = arrayList2.get(i42);
                        h.a aVar17 = aVar9;
                        h.a aVar18 = aVarArr[0];
                        h.a aVar19 = aVar11;
                        h.a aVar20 = aVarArr[1];
                        y.d dVar3 = dVar2;
                        h.a[] aVarArr3 = hVar12.U;
                        h.a aVar21 = aVar14;
                        if (!b0.i.b(aVar18, aVar20, aVarArr3[0], aVarArr3[1])) {
                            V(hVar12, interfaceC0047b2, this.M0);
                        }
                        boolean z23 = hVar12 instanceof k;
                        if (z23) {
                            k kVar5 = (k) hVar12;
                            if (kVar5.f124v0 == 0) {
                                if (arrayList7 == null) {
                                    arrayList7 = new ArrayList();
                                }
                                arrayList7.add(kVar5);
                            }
                            if (kVar5.f124v0 == 1) {
                                if (arrayList4 == null) {
                                    arrayList4 = new ArrayList();
                                }
                                arrayList4.add(kVar5);
                            }
                        }
                        if (hVar12 instanceof l) {
                            if (hVar12 instanceof b) {
                                b bVar3 = (b) hVar12;
                                if (bVar3.U() == 0) {
                                    if (arrayList5 == null) {
                                        arrayList5 = new ArrayList();
                                    }
                                    arrayList5.add(bVar3);
                                }
                                if (bVar3.U() == 1) {
                                    if (arrayList8 == null) {
                                        arrayList8 = new ArrayList();
                                    }
                                    arrayList8.add(bVar3);
                                }
                            } else {
                                l lVar = (l) hVar12;
                                if (arrayList5 == null) {
                                    arrayList5 = new ArrayList();
                                }
                                arrayList5.add(lVar);
                                if (arrayList8 == null) {
                                    arrayList8 = new ArrayList();
                                }
                                arrayList8.add(lVar);
                            }
                        }
                        if (hVar12.J.f32f == null && hVar12.L.f32f == null && !z23 && !(hVar12 instanceof b)) {
                            if (arrayList6 == null) {
                                arrayList6 = new ArrayList();
                            }
                            arrayList6.add(hVar12);
                        }
                        if (hVar12.K.f32f == null && hVar12.M.f32f == null && hVar12.N.f32f == null && !z23 && !(hVar12 instanceof b)) {
                            if (arrayList3 == null) {
                                arrayList3 = new ArrayList();
                            }
                            arrayList3.add(hVar12);
                        }
                        i42 = i43 + 1;
                        aVar9 = aVar17;
                        aVar11 = aVar19;
                        dVar2 = dVar3;
                        aVar14 = aVar21;
                    }
                    h.a aVar22 = aVar14;
                    y.d dVar4 = dVar2;
                    aVar7 = aVar9;
                    h.a aVar23 = aVar11;
                    ArrayList<b0.o> arrayList9 = new ArrayList<>();
                    if (arrayList4 != null) {
                        int size6 = arrayList4.size();
                        int i44 = 0;
                        while (i44 < size6) {
                            Object obj3 = arrayList4.get(i44);
                            i44++;
                            b0.i.a((k) obj3, 0, arrayList9, null);
                        }
                    }
                    if (arrayList5 != null) {
                        int size7 = arrayList5.size();
                        int i45 = 0;
                        while (i45 < size7) {
                            Object obj4 = arrayList5.get(i45);
                            i45++;
                            l lVar2 = (l) obj4;
                            b0.o oVarA = b0.i.a(lVar2, 0, arrayList9, null);
                            lVar2.R(0, oVarA, arrayList9);
                            oVarA.a(arrayList9);
                        }
                    }
                    HashSet<e> hashSet = i(e.a.f36a).f27a;
                    if (hashSet != null) {
                        Iterator<e> it = hashSet.iterator();
                        while (it.hasNext()) {
                            b0.i.a(it.next().f30d, 0, arrayList9, null);
                        }
                    }
                    HashSet<e> hashSet2 = i(e.a.f38c).f27a;
                    if (hashSet2 != null) {
                        Iterator<e> it2 = hashSet2.iterator();
                        while (it2.hasNext()) {
                            b0.i.a(it2.next().f30d, 0, arrayList9, null);
                        }
                    }
                    e.a aVar24 = e.a.f41f;
                    HashSet<e> hashSet3 = i(aVar24).f27a;
                    if (hashSet3 != null) {
                        Iterator<e> it3 = hashSet3.iterator();
                        while (it3.hasNext()) {
                            b0.i.a(it3.next().f30d, 0, arrayList9, null);
                        }
                    }
                    if (arrayList6 != null) {
                        int size8 = arrayList6.size();
                        int i46 = 0;
                        while (i46 < size8) {
                            Object obj5 = arrayList6.get(i46);
                            i46++;
                            b0.i.a((h) obj5, 0, arrayList9, null);
                        }
                    }
                    if (arrayList7 != null) {
                        int size9 = arrayList7.size();
                        int i47 = 0;
                        while (i47 < size9) {
                            Object obj6 = arrayList7.get(i47);
                            i47++;
                            b0.i.a((k) obj6, 1, arrayList9, null);
                        }
                    }
                    if (arrayList8 != null) {
                        int size10 = arrayList8.size();
                        int i48 = 0;
                        while (i48 < size10) {
                            Object obj7 = arrayList8.get(i48);
                            i48++;
                            l lVar3 = (l) obj7;
                            b0.o oVarA2 = b0.i.a(lVar3, 1, arrayList9, null);
                            lVar3.R(1, oVarA2, arrayList9);
                            oVarA2.a(arrayList9);
                        }
                    }
                    HashSet<e> hashSet4 = i(e.a.f37b).f27a;
                    if (hashSet4 != null) {
                        Iterator<e> it4 = hashSet4.iterator();
                        while (it4.hasNext()) {
                            b0.i.a(it4.next().f30d, 1, arrayList9, null);
                        }
                    }
                    HashSet<e> hashSet5 = i(e.a.f40e).f27a;
                    if (hashSet5 != null) {
                        Iterator<e> it5 = hashSet5.iterator();
                        while (it5.hasNext()) {
                            b0.i.a(it5.next().f30d, 1, arrayList9, null);
                        }
                    }
                    HashSet<e> hashSet6 = i(e.a.f39d).f27a;
                    if (hashSet6 != null) {
                        Iterator<e> it6 = hashSet6.iterator();
                        while (it6.hasNext()) {
                            b0.i.a(it6.next().f30d, 1, arrayList9, null);
                        }
                    }
                    HashSet<e> hashSet7 = i(aVar24).f27a;
                    if (hashSet7 != null) {
                        Iterator<e> it7 = hashSet7.iterator();
                        while (it7.hasNext()) {
                            b0.i.a(it7.next().f30d, 1, arrayList9, null);
                        }
                    }
                    if (arrayList3 != null) {
                        int size11 = arrayList3.size();
                        int i49 = 0;
                        while (i49 < size11) {
                            Object obj8 = arrayList3.get(i49);
                            i49++;
                            b0.i.a((h) obj8, 1, arrayList9, null);
                        }
                    }
                    char c11 = 1;
                    int i50 = 0;
                    while (i50 < size5) {
                        h hVar13 = arrayList2.get(i50);
                        h.a[] aVarArr4 = hVar13.U;
                        if (aVarArr4[0] == aVar10 && aVarArr4[c11] == aVar10) {
                            int i51 = hVar13.f76p0;
                            int size12 = arrayList9.size();
                            int i52 = 0;
                            while (true) {
                                if (i52 >= size12) {
                                    oVar4 = null;
                                    break;
                                }
                                oVar4 = arrayList9.get(i52);
                                if (i51 == oVar4.f4386b) {
                                    break;
                                } else {
                                    i52++;
                                }
                            }
                            int i53 = hVar13.f78q0;
                            int size13 = arrayList9.size();
                            int i54 = 0;
                            while (true) {
                                if (i54 >= size13) {
                                    oVar5 = null;
                                    break;
                                }
                                oVar5 = arrayList9.get(i54);
                                if (i53 == oVar5.f4386b) {
                                    break;
                                } else {
                                    i54++;
                                }
                            }
                            if (oVar4 != null && oVar5 != null) {
                                oVar4.c(0, oVar5);
                                oVar5.f4387c = 2;
                                arrayList9.remove(oVar4);
                            }
                        }
                        i50++;
                        c11 = 1;
                    }
                    if (arrayList9.size() > 1) {
                        aVar = aVar22;
                        if (aVarArr[0] == aVar) {
                            int size14 = arrayList9.size();
                            int i55 = 0;
                            int i56 = 0;
                            oVar = null;
                            while (i56 < size14) {
                                b0.o oVar6 = arrayList9.get(i56);
                                i56++;
                                b0.o oVar7 = oVar6;
                                if (oVar7.f4387c != 1) {
                                    y.d dVar5 = dVar4;
                                    int iB2 = oVar7.b(dVar5, 0);
                                    if (iB2 > i55) {
                                        oVar = oVar7;
                                        i55 = iB2;
                                    }
                                    dVar4 = dVar5;
                                }
                            }
                            dVar = dVar4;
                            aVar3 = aVar23;
                            if (oVar != null) {
                                M(aVar3);
                                O(i55);
                            }
                            if (aVarArr[1] == aVar) {
                                size2 = arrayList9.size();
                                i23 = 0;
                                i24 = 0;
                                oVar2 = null;
                                while (i24 < size2) {
                                    b0.o oVar8 = arrayList9.get(i24);
                                    i24++;
                                    oVar3 = oVar8;
                                    if (oVar3.f4387c != 0 && (iB = oVar3.b(dVar, 1)) > i23) {
                                        oVar2 = oVar3;
                                        i23 = iB;
                                    }
                                }
                                if (oVar2 != null) {
                                    N(aVar3);
                                    L(i23);
                                } else {
                                    oVar2 = null;
                                }
                            } else {
                                oVar2 = null;
                            }
                            if (oVar == null || oVar2 != null) {
                                aVar2 = aVar7;
                                if (aVar2 == aVar) {
                                    i21 = i20;
                                    if (i21 < q() || i21 <= 0) {
                                        iQ = q();
                                    } else {
                                        O(i21);
                                        this.F0 = true;
                                    }
                                    aVar4 = aVar6;
                                    if (aVar4 == aVar) {
                                        i22 = iMax4;
                                        if (i22 < k() || i22 <= 0) {
                                            iK = k();
                                        } else {
                                            L(i22);
                                            this.G0 = true;
                                        }
                                        iMax4 = iK;
                                        i10 = iQ;
                                        z10 = true;
                                    } else {
                                        i22 = iMax4;
                                    }
                                    iK = i22;
                                    iMax4 = iK;
                                    i10 = iQ;
                                    z10 = true;
                                } else {
                                    i21 = i20;
                                }
                                iQ = i21;
                                aVar4 = aVar6;
                                if (aVar4 == aVar) {
                                    i22 = iMax4;
                                    if (i22 < k()) {
                                    }
                                    iK = k();
                                    iMax4 = iK;
                                    i10 = iQ;
                                    z10 = true;
                                } else {
                                    i22 = iMax4;
                                }
                                iK = i22;
                                iMax4 = iK;
                                i10 = iQ;
                                z10 = true;
                            }
                            if (!W(64) || W(128)) {
                                z11 = true;
                            } else {
                                z11 = false;
                            }
                            dVar.getClass();
                            dVar.f36950h = false;
                            if (this.E0 == 0 && z11) {
                                c10 = 1;
                                dVar.f36950h = true;
                            } else {
                                c10 = 1;
                            }
                            ArrayList<h> arrayList10 = this.f136r0;
                            if (aVarArr[0] != aVar || aVarArr[c10] == aVar) {
                                z12 = true;
                            } else {
                                z12 = false;
                            }
                            this.A0 = 0;
                            this.B0 = 0;
                            i12 = i11;
                            for (i13 = 0; i13 < i12; i13++) {
                                hVar2 = this.f136r0.get(i13);
                                if (hVar2 instanceof p) {
                                    ((p) hVar2).R();
                                }
                            }
                            zW = W(64);
                            z13 = z10;
                            i14 = 0;
                            z14 = true;
                            while (z14) {
                                i15 = i14 + 1;
                                try {
                                    dVar.t();
                                    aVar5 = aVar3;
                                    try {
                                        this.A0 = 0;
                                        this.B0 = 0;
                                        g(dVar);
                                        for (i19 = 0; i19 < i12; i19++) {
                                            this.f136r0.get(i19).g(dVar);
                                        }
                                        T(dVar);
                                        try {
                                            weakReference = this.H0;
                                            if (weakReference != null) {
                                                try {
                                                    if (weakReference.get() != null) {
                                                        eVar4 = eVar;
                                                        try {
                                                            z12 = z12;
                                                            z16 = z13;
                                                            try {
                                                                dVar.f(dVar.k((e) this.H0.get()), dVar.k(eVar4), 0, 5);
                                                                this.H0 = null;
                                                            } catch (Exception e10) {
                                                                e = e10;
                                                                eVar2 = eVar4;
                                                                z14 = true;
                                                                e.printStackTrace();
                                                                eVar3 = eVar2;
                                                                System.out.println("EXCEPTION : " + e);
                                                                zArr = m.f128a;
                                                                if (z14) {
                                                                    zArr[2] = false;
                                                                    zW2 = W(64);
                                                                    Q(dVar, zW2);
                                                                    size = this.f136r0.size();
                                                                    i18 = 0;
                                                                    z14 = false;
                                                                    while (i18 < size) {
                                                                        boolean[] zArr3 = zArr;
                                                                        hVar = this.f136r0.get(i18);
                                                                        hVar.Q(dVar, zW2);
                                                                        int i57 = i18;
                                                                        boolean z24 = zW2;
                                                                        if (hVar.f61h == -1) {
                                                                            z14 = true;
                                                                        } else {
                                                                            z14 = true;
                                                                        }
                                                                        i18 = i57 + 1;
                                                                        zArr = zArr3;
                                                                        zW2 = z24;
                                                                    }
                                                                    zArr2 = zArr;
                                                                } else {
                                                                    zArr2 = zArr;
                                                                    Q(dVar, zW);
                                                                    for (i16 = 0; i16 < i12; i16++) {
                                                                        this.f136r0.get(i16).Q(dVar, zW);
                                                                    }
                                                                    z14 = false;
                                                                }
                                                                if (!z12) {
                                                                }
                                                                iMax = Math.max(this.f54d0, q());
                                                                if (iMax > q()) {
                                                                    O(iMax);
                                                                    aVarArr[0] = aVar5;
                                                                    z14 = true;
                                                                    z16 = true;
                                                                }
                                                                iMax2 = Math.max(this.f56e0, k());
                                                                if (iMax2 > k()) {
                                                                    L(iMax2);
                                                                    r14 = 1;
                                                                    aVarArr[1] = aVar5;
                                                                    z14 = true;
                                                                    z16 = true;
                                                                } else {
                                                                    r14 = 1;
                                                                }
                                                                if (z16) {
                                                                    z13 = z16;
                                                                    i17 = 8;
                                                                } else {
                                                                    if (aVarArr[0] == aVar) {
                                                                        this.F0 = r14;
                                                                        aVarArr[0] = aVar5;
                                                                        O(i10);
                                                                        z14 = true;
                                                                        z16 = true;
                                                                    }
                                                                    if (aVarArr[r14] == aVar) {
                                                                        z13 = z16;
                                                                        i17 = 8;
                                                                    } else {
                                                                        z13 = z16;
                                                                        i17 = 8;
                                                                    }
                                                                }
                                                                if (i15 > i17) {
                                                                    z14 = false;
                                                                }
                                                                i14 = i15;
                                                                z12 = z12;
                                                                aVar3 = aVar5;
                                                                eVar = eVar3;
                                                            }
                                                        } catch (Exception e11) {
                                                            e = e11;
                                                            z12 = z12;
                                                            z16 = z13;
                                                        }
                                                    } else {
                                                        z16 = z13;
                                                        eVar4 = eVar;
                                                        z12 = z12;
                                                    }
                                                    try {
                                                        weakReference2 = this.J0;
                                                        if (weakReference2 != null && weakReference2.get() != null) {
                                                            dVar.f(dVar.k(this.M), dVar.k((e) this.J0.get()), 0, 5);
                                                            this.J0 = null;
                                                        }
                                                        weakReference3 = this.I0;
                                                        if (weakReference3 != null && weakReference3.get() != null) {
                                                            obj2 = obj;
                                                            try {
                                                                obj = obj2;
                                                                dVar.f(dVar.k((e) this.I0.get()), dVar.k(obj2), 0, 5);
                                                                this.I0 = null;
                                                            } catch (Exception e12) {
                                                                e = e12;
                                                                obj = obj2;
                                                                eVar2 = eVar4;
                                                                z14 = true;
                                                                e.printStackTrace();
                                                                eVar3 = eVar2;
                                                                System.out.println("EXCEPTION : " + e);
                                                            }
                                                        }
                                                        weakReference4 = this.K0;
                                                        if (weakReference4 == null && weakReference4.get() != null) {
                                                            dVar.f(dVar.k(this.L), dVar.k((e) this.K0.get()), 0, 5);
                                                            try {
                                                                this.K0 = null;
                                                            } catch (Exception e13) {
                                                                e = e13;
                                                                eVar2 = eVar4;
                                                                z14 = true;
                                                                e.printStackTrace();
                                                                eVar3 = eVar2;
                                                                System.out.println("EXCEPTION : " + e);
                                                            }
                                                        }
                                                        dVar.p();
                                                        eVar3 = eVar4;
                                                        z14 = true;
                                                    } catch (Exception e14) {
                                                        e = e14;
                                                    }
                                                } catch (Exception e15) {
                                                    e = e15;
                                                    z16 = z13;
                                                    eVar4 = eVar;
                                                    z12 = z12;
                                                }
                                            } else {
                                                z16 = z13;
                                                eVar4 = eVar;
                                                z12 = z12;
                                                weakReference2 = this.J0;
                                                if (weakReference2 != null) {
                                                    dVar.f(dVar.k(this.M), dVar.k((e) this.J0.get()), 0, 5);
                                                    this.J0 = null;
                                                }
                                                weakReference3 = this.I0;
                                                if (weakReference3 != null) {
                                                    obj2 = obj;
                                                    obj = obj2;
                                                    dVar.f(dVar.k((e) this.I0.get()), dVar.k(obj2), 0, 5);
                                                    this.I0 = null;
                                                }
                                                weakReference4 = this.K0;
                                                if (weakReference4 == null) {
                                                }
                                                dVar.p();
                                                eVar3 = eVar4;
                                                z14 = true;
                                            }
                                        } catch (Exception e16) {
                                            e = e16;
                                            z16 = z13;
                                            eVar4 = eVar;
                                            z12 = z12;
                                        }
                                    } catch (Exception e17) {
                                        e = e17;
                                        eVar2 = eVar;
                                        z16 = z13;
                                        e.printStackTrace();
                                        eVar3 = eVar2;
                                        System.out.println("EXCEPTION : " + e);
                                        zArr = m.f128a;
                                        if (z14) {
                                            zArr[2] = false;
                                            zW2 = W(64);
                                            Q(dVar, zW2);
                                            size = this.f136r0.size();
                                            i18 = 0;
                                            z14 = false;
                                            while (i18 < size) {
                                                boolean[] zArr4 = zArr;
                                                hVar = this.f136r0.get(i18);
                                                hVar.Q(dVar, zW2);
                                                int i58 = i18;
                                                boolean z25 = zW2;
                                                if (hVar.f61h == -1) {
                                                    z14 = true;
                                                } else {
                                                    z14 = true;
                                                }
                                                i18 = i58 + 1;
                                                zArr = zArr4;
                                                zW2 = z25;
                                            }
                                            zArr2 = zArr;
                                        } else {
                                            zArr2 = zArr;
                                            Q(dVar, zW);
                                            while (i16 < i12) {
                                                this.f136r0.get(i16).Q(dVar, zW);
                                            }
                                            z14 = false;
                                        }
                                        if (!z12) {
                                        }
                                        iMax = Math.max(this.f54d0, q());
                                        if (iMax > q()) {
                                            O(iMax);
                                            aVarArr[0] = aVar5;
                                            z14 = true;
                                            z16 = true;
                                        }
                                        iMax2 = Math.max(this.f56e0, k());
                                        if (iMax2 > k()) {
                                            L(iMax2);
                                            r14 = 1;
                                            aVarArr[1] = aVar5;
                                            z14 = true;
                                            z16 = true;
                                        } else {
                                            r14 = 1;
                                        }
                                        if (z16) {
                                            z13 = z16;
                                            i17 = 8;
                                        } else {
                                            if (aVarArr[0] == aVar) {
                                                this.F0 = r14;
                                                aVarArr[0] = aVar5;
                                                O(i10);
                                                z14 = true;
                                                z16 = true;
                                            }
                                            if (aVarArr[r14] == aVar) {
                                                z13 = z16;
                                                i17 = 8;
                                            } else {
                                                z13 = z16;
                                                i17 = 8;
                                            }
                                        }
                                        if (i15 > i17) {
                                            z14 = false;
                                        }
                                        i14 = i15;
                                        z12 = z12;
                                        aVar3 = aVar5;
                                        eVar = eVar3;
                                    }
                                } catch (Exception e18) {
                                    e = e18;
                                    eVar2 = eVar;
                                    aVar5 = aVar3;
                                }
                                zArr = m.f128a;
                                if (z14) {
                                    zArr[2] = false;
                                    zW2 = W(64);
                                    Q(dVar, zW2);
                                    size = this.f136r0.size();
                                    i18 = 0;
                                    z14 = false;
                                    while (i18 < size) {
                                        boolean[] zArr5 = zArr;
                                        hVar = this.f136r0.get(i18);
                                        hVar.Q(dVar, zW2);
                                        int i59 = i18;
                                        boolean z26 = zW2;
                                        if (hVar.f61h == -1 || hVar.f63i != -1) {
                                            z14 = true;
                                        }
                                        i18 = i59 + 1;
                                        zArr = zArr5;
                                        zW2 = z26;
                                    }
                                    zArr2 = zArr;
                                } else {
                                    zArr2 = zArr;
                                    Q(dVar, zW);
                                    while (i16 < i12) {
                                        this.f136r0.get(i16).Q(dVar, zW);
                                    }
                                    z14 = false;
                                }
                                if (!z12 && i15 < 8) {
                                    if (zArr2[2]) {
                                        int iMax5 = 0;
                                        int iMax6 = 0;
                                        for (int i60 = 0; i60 < i12; i60++) {
                                            h hVar14 = this.f136r0.get(i60);
                                            iMax6 = Math.max(iMax6, hVar14.q() + hVar14.f48a0);
                                            iMax5 = Math.max(iMax5, hVar14.k() + hVar14.f50b0);
                                        }
                                        int iMax7 = Math.max(this.f54d0, iMax6);
                                        int iMax8 = Math.max(this.f56e0, iMax5);
                                        if (aVar2 == aVar && q() < iMax7) {
                                            O(iMax7);
                                            aVarArr[0] = aVar;
                                            z14 = true;
                                            z16 = true;
                                        }
                                        if (aVar4 == aVar && k() < iMax8) {
                                            L(iMax8);
                                            aVarArr[1] = aVar;
                                            z14 = true;
                                            z16 = true;
                                        }
                                    }
                                }
                                iMax = Math.max(this.f54d0, q());
                                if (iMax > q()) {
                                    O(iMax);
                                    aVarArr[0] = aVar5;
                                    z14 = true;
                                    z16 = true;
                                }
                                iMax2 = Math.max(this.f56e0, k());
                                if (iMax2 > k()) {
                                    L(iMax2);
                                    r14 = 1;
                                    aVarArr[1] = aVar5;
                                    z14 = true;
                                    z16 = true;
                                } else {
                                    r14 = 1;
                                }
                                if (z16) {
                                    z13 = z16;
                                    i17 = 8;
                                } else {
                                    if (aVarArr[0] == aVar && i10 > 0 && q() > i10) {
                                        this.F0 = r14;
                                        aVarArr[0] = aVar5;
                                        O(i10);
                                        z14 = true;
                                        z16 = true;
                                    }
                                    if (aVarArr[r14] == aVar || iMax4 <= 0 || k() <= iMax4) {
                                        z13 = z16;
                                        i17 = 8;
                                    } else {
                                        this.G0 = r14;
                                        aVarArr[r14] = aVar5;
                                        L(iMax4);
                                        i17 = 8;
                                        z13 = true;
                                        z14 = true;
                                    }
                                }
                                if (i15 > i17) {
                                    z14 = false;
                                }
                                i14 = i15;
                                z12 = z12;
                                aVar3 = aVar5;
                                eVar = eVar3;
                            }
                            z15 = z13;
                            this.f136r0 = arrayList10;
                            if (z15) {
                                aVarArr[0] = aVar2;
                                aVarArr[1] = aVar4;
                            }
                            F(dVar.f36954m);
                        }
                        dVar = dVar4;
                        aVar3 = aVar23;
                        oVar = null;
                        if (aVarArr[1] == aVar) {
                            size2 = arrayList9.size();
                            i23 = 0;
                            i24 = 0;
                            oVar2 = null;
                            while (i24 < size2) {
                                b0.o oVar9 = arrayList9.get(i24);
                                i24++;
                                oVar3 = oVar9;
                                if (oVar3.f4387c != 0) {
                                    oVar2 = oVar3;
                                    i23 = iB;
                                }
                            }
                            if (oVar2 != null) {
                                N(aVar3);
                                L(i23);
                            } else {
                                oVar2 = null;
                            }
                        } else {
                            oVar2 = null;
                        }
                        if (oVar == null) {
                        }
                        aVar2 = aVar7;
                        if (aVar2 == aVar) {
                            i21 = i20;
                            if (i21 < q()) {
                            }
                            iQ = q();
                            aVar4 = aVar6;
                            if (aVar4 == aVar) {
                                i22 = iMax4;
                                if (i22 < k()) {
                                }
                                iK = k();
                                iMax4 = iK;
                                i10 = iQ;
                                z10 = true;
                                if (W(64)) {
                                    z11 = true;
                                } else {
                                    z11 = true;
                                }
                                dVar.getClass();
                                dVar.f36950h = false;
                                if (this.E0 == 0) {
                                    c10 = 1;
                                } else {
                                    c10 = 1;
                                }
                                ArrayList<h> arrayList11 = this.f136r0;
                                if (aVarArr[0] != aVar) {
                                    z12 = true;
                                } else {
                                    z12 = true;
                                }
                                this.A0 = 0;
                                this.B0 = 0;
                                i12 = i11;
                                while (i13 < i12) {
                                    hVar2 = this.f136r0.get(i13);
                                    if (hVar2 instanceof p) {
                                        ((p) hVar2).R();
                                    }
                                }
                                zW = W(64);
                                z13 = z10;
                                i14 = 0;
                                z14 = true;
                                while (z14) {
                                    i15 = i14 + 1;
                                    dVar.t();
                                    aVar5 = aVar3;
                                    this.A0 = 0;
                                    this.B0 = 0;
                                    g(dVar);
                                    while (i19 < i12) {
                                        this.f136r0.get(i19).g(dVar);
                                    }
                                    T(dVar);
                                    weakReference = this.H0;
                                    if (weakReference != null) {
                                        if (weakReference.get() != null) {
                                            eVar4 = eVar;
                                            z12 = z12;
                                            z16 = z13;
                                            dVar.f(dVar.k((e) this.H0.get()), dVar.k(eVar4), 0, 5);
                                            this.H0 = null;
                                        } else {
                                            z16 = z13;
                                            eVar4 = eVar;
                                            z12 = z12;
                                        }
                                        weakReference2 = this.J0;
                                        if (weakReference2 != null) {
                                            dVar.f(dVar.k(this.M), dVar.k((e) this.J0.get()), 0, 5);
                                            this.J0 = null;
                                        }
                                        weakReference3 = this.I0;
                                        if (weakReference3 != null) {
                                            obj2 = obj;
                                            obj = obj2;
                                            dVar.f(dVar.k((e) this.I0.get()), dVar.k(obj2), 0, 5);
                                            this.I0 = null;
                                        }
                                        weakReference4 = this.K0;
                                        if (weakReference4 == null) {
                                        }
                                        dVar.p();
                                        eVar3 = eVar4;
                                        z14 = true;
                                    } else {
                                        z16 = z13;
                                        eVar4 = eVar;
                                        z12 = z12;
                                        weakReference2 = this.J0;
                                        if (weakReference2 != null) {
                                            dVar.f(dVar.k(this.M), dVar.k((e) this.J0.get()), 0, 5);
                                            this.J0 = null;
                                        }
                                        weakReference3 = this.I0;
                                        if (weakReference3 != null) {
                                            obj2 = obj;
                                            obj = obj2;
                                            dVar.f(dVar.k((e) this.I0.get()), dVar.k(obj2), 0, 5);
                                            this.I0 = null;
                                        }
                                        weakReference4 = this.K0;
                                        if (weakReference4 == null) {
                                        }
                                        dVar.p();
                                        eVar3 = eVar4;
                                        z14 = true;
                                    }
                                    zArr = m.f128a;
                                    if (z14) {
                                        zArr[2] = false;
                                        zW2 = W(64);
                                        Q(dVar, zW2);
                                        size = this.f136r0.size();
                                        i18 = 0;
                                        z14 = false;
                                        while (i18 < size) {
                                            boolean[] zArr6 = zArr;
                                            hVar = this.f136r0.get(i18);
                                            hVar.Q(dVar, zW2);
                                            int i510 = i18;
                                            boolean z27 = zW2;
                                            if (hVar.f61h == -1) {
                                                z14 = true;
                                            } else {
                                                z14 = true;
                                            }
                                            i18 = i510 + 1;
                                            zArr = zArr6;
                                            zW2 = z27;
                                        }
                                        zArr2 = zArr;
                                    } else {
                                        zArr2 = zArr;
                                        Q(dVar, zW);
                                        while (i16 < i12) {
                                            this.f136r0.get(i16).Q(dVar, zW);
                                        }
                                        z14 = false;
                                    }
                                    if (!z12) {
                                    }
                                    iMax = Math.max(this.f54d0, q());
                                    if (iMax > q()) {
                                        O(iMax);
                                        aVarArr[0] = aVar5;
                                        z14 = true;
                                        z16 = true;
                                    }
                                    iMax2 = Math.max(this.f56e0, k());
                                    if (iMax2 > k()) {
                                        L(iMax2);
                                        r14 = 1;
                                        aVarArr[1] = aVar5;
                                        z14 = true;
                                        z16 = true;
                                    } else {
                                        r14 = 1;
                                    }
                                    if (z16) {
                                        z13 = z16;
                                        i17 = 8;
                                    } else {
                                        if (aVarArr[0] == aVar) {
                                            this.F0 = r14;
                                            aVarArr[0] = aVar5;
                                            O(i10);
                                            z14 = true;
                                            z16 = true;
                                        }
                                        if (aVarArr[r14] == aVar) {
                                            z13 = z16;
                                            i17 = 8;
                                        } else {
                                            z13 = z16;
                                            i17 = 8;
                                        }
                                    }
                                    if (i15 > i17) {
                                        z14 = false;
                                    }
                                    i14 = i15;
                                    z12 = z12;
                                    aVar3 = aVar5;
                                    eVar = eVar3;
                                }
                                z15 = z13;
                                this.f136r0 = arrayList11;
                                if (z15) {
                                    aVarArr[0] = aVar2;
                                    aVarArr[1] = aVar4;
                                }
                                F(dVar.f36954m);
                            }
                            i22 = iMax4;
                            iK = i22;
                            iMax4 = iK;
                            i10 = iQ;
                            z10 = true;
                            if (W(64)) {
                                z11 = true;
                            } else {
                                z11 = true;
                            }
                            dVar.getClass();
                            dVar.f36950h = false;
                            if (this.E0 == 0) {
                                c10 = 1;
                            } else {
                                c10 = 1;
                            }
                            ArrayList<h> arrayList12 = this.f136r0;
                            if (aVarArr[0] != aVar) {
                                z12 = true;
                            } else {
                                z12 = true;
                            }
                            this.A0 = 0;
                            this.B0 = 0;
                            i12 = i11;
                            while (i13 < i12) {
                                hVar2 = this.f136r0.get(i13);
                                if (hVar2 instanceof p) {
                                    ((p) hVar2).R();
                                }
                            }
                            zW = W(64);
                            z13 = z10;
                            i14 = 0;
                            z14 = true;
                            while (z14) {
                                i15 = i14 + 1;
                                dVar.t();
                                aVar5 = aVar3;
                                this.A0 = 0;
                                this.B0 = 0;
                                g(dVar);
                                while (i19 < i12) {
                                    this.f136r0.get(i19).g(dVar);
                                }
                                T(dVar);
                                weakReference = this.H0;
                                if (weakReference != null) {
                                    if (weakReference.get() != null) {
                                        eVar4 = eVar;
                                        z12 = z12;
                                        z16 = z13;
                                        dVar.f(dVar.k((e) this.H0.get()), dVar.k(eVar4), 0, 5);
                                        this.H0 = null;
                                    } else {
                                        z16 = z13;
                                        eVar4 = eVar;
                                        z12 = z12;
                                    }
                                    weakReference2 = this.J0;
                                    if (weakReference2 != null) {
                                        dVar.f(dVar.k(this.M), dVar.k((e) this.J0.get()), 0, 5);
                                        this.J0 = null;
                                    }
                                    weakReference3 = this.I0;
                                    if (weakReference3 != null) {
                                        obj2 = obj;
                                        obj = obj2;
                                        dVar.f(dVar.k((e) this.I0.get()), dVar.k(obj2), 0, 5);
                                        this.I0 = null;
                                    }
                                    weakReference4 = this.K0;
                                    if (weakReference4 == null) {
                                    }
                                    dVar.p();
                                    eVar3 = eVar4;
                                    z14 = true;
                                } else {
                                    z16 = z13;
                                    eVar4 = eVar;
                                    z12 = z12;
                                    weakReference2 = this.J0;
                                    if (weakReference2 != null) {
                                        dVar.f(dVar.k(this.M), dVar.k((e) this.J0.get()), 0, 5);
                                        this.J0 = null;
                                    }
                                    weakReference3 = this.I0;
                                    if (weakReference3 != null) {
                                        obj2 = obj;
                                        obj = obj2;
                                        dVar.f(dVar.k((e) this.I0.get()), dVar.k(obj2), 0, 5);
                                        this.I0 = null;
                                    }
                                    weakReference4 = this.K0;
                                    if (weakReference4 == null) {
                                    }
                                    dVar.p();
                                    eVar3 = eVar4;
                                    z14 = true;
                                }
                                zArr = m.f128a;
                                if (z14) {
                                    zArr[2] = false;
                                    zW2 = W(64);
                                    Q(dVar, zW2);
                                    size = this.f136r0.size();
                                    i18 = 0;
                                    z14 = false;
                                    while (i18 < size) {
                                        boolean[] zArr7 = zArr;
                                        hVar = this.f136r0.get(i18);
                                        hVar.Q(dVar, zW2);
                                        int i511 = i18;
                                        boolean z28 = zW2;
                                        if (hVar.f61h == -1) {
                                            z14 = true;
                                        } else {
                                            z14 = true;
                                        }
                                        i18 = i511 + 1;
                                        zArr = zArr7;
                                        zW2 = z28;
                                    }
                                    zArr2 = zArr;
                                } else {
                                    zArr2 = zArr;
                                    Q(dVar, zW);
                                    while (i16 < i12) {
                                        this.f136r0.get(i16).Q(dVar, zW);
                                    }
                                    z14 = false;
                                }
                                if (!z12) {
                                }
                                iMax = Math.max(this.f54d0, q());
                                if (iMax > q()) {
                                    O(iMax);
                                    aVarArr[0] = aVar5;
                                    z14 = true;
                                    z16 = true;
                                }
                                iMax2 = Math.max(this.f56e0, k());
                                if (iMax2 > k()) {
                                    L(iMax2);
                                    r14 = 1;
                                    aVarArr[1] = aVar5;
                                    z14 = true;
                                    z16 = true;
                                } else {
                                    r14 = 1;
                                }
                                if (z16) {
                                    z13 = z16;
                                    i17 = 8;
                                } else {
                                    if (aVarArr[0] == aVar) {
                                        this.F0 = r14;
                                        aVarArr[0] = aVar5;
                                        O(i10);
                                        z14 = true;
                                        z16 = true;
                                    }
                                    if (aVarArr[r14] == aVar) {
                                        z13 = z16;
                                        i17 = 8;
                                    } else {
                                        z13 = z16;
                                        i17 = 8;
                                    }
                                }
                                if (i15 > i17) {
                                    z14 = false;
                                }
                                i14 = i15;
                                z12 = z12;
                                aVar3 = aVar5;
                                eVar = eVar3;
                            }
                            z15 = z13;
                            this.f136r0 = arrayList12;
                            if (z15) {
                                aVarArr[0] = aVar2;
                                aVarArr[1] = aVar4;
                            }
                            F(dVar.f36954m);
                        }
                        i21 = i20;
                        iQ = i21;
                        aVar4 = aVar6;
                        if (aVar4 == aVar) {
                            i22 = iMax4;
                            if (i22 < k()) {
                            }
                            iK = k();
                            iMax4 = iK;
                            i10 = iQ;
                            z10 = true;
                            if (W(64)) {
                                z11 = true;
                            } else {
                                z11 = true;
                            }
                            dVar.getClass();
                            dVar.f36950h = false;
                            if (this.E0 == 0) {
                                c10 = 1;
                            } else {
                                c10 = 1;
                            }
                            ArrayList<h> arrayList13 = this.f136r0;
                            if (aVarArr[0] != aVar) {
                                z12 = true;
                            } else {
                                z12 = true;
                            }
                            this.A0 = 0;
                            this.B0 = 0;
                            i12 = i11;
                            while (i13 < i12) {
                                hVar2 = this.f136r0.get(i13);
                                if (hVar2 instanceof p) {
                                    ((p) hVar2).R();
                                }
                            }
                            zW = W(64);
                            z13 = z10;
                            i14 = 0;
                            z14 = true;
                            while (z14) {
                                i15 = i14 + 1;
                                dVar.t();
                                aVar5 = aVar3;
                                this.A0 = 0;
                                this.B0 = 0;
                                g(dVar);
                                while (i19 < i12) {
                                    this.f136r0.get(i19).g(dVar);
                                }
                                T(dVar);
                                weakReference = this.H0;
                                if (weakReference != null) {
                                    if (weakReference.get() != null) {
                                        eVar4 = eVar;
                                        z12 = z12;
                                        z16 = z13;
                                        dVar.f(dVar.k((e) this.H0.get()), dVar.k(eVar4), 0, 5);
                                        this.H0 = null;
                                    } else {
                                        z16 = z13;
                                        eVar4 = eVar;
                                        z12 = z12;
                                    }
                                    weakReference2 = this.J0;
                                    if (weakReference2 != null) {
                                        dVar.f(dVar.k(this.M), dVar.k((e) this.J0.get()), 0, 5);
                                        this.J0 = null;
                                    }
                                    weakReference3 = this.I0;
                                    if (weakReference3 != null) {
                                        obj2 = obj;
                                        obj = obj2;
                                        dVar.f(dVar.k((e) this.I0.get()), dVar.k(obj2), 0, 5);
                                        this.I0 = null;
                                    }
                                    weakReference4 = this.K0;
                                    if (weakReference4 == null) {
                                    }
                                    dVar.p();
                                    eVar3 = eVar4;
                                    z14 = true;
                                } else {
                                    z16 = z13;
                                    eVar4 = eVar;
                                    z12 = z12;
                                    weakReference2 = this.J0;
                                    if (weakReference2 != null) {
                                        dVar.f(dVar.k(this.M), dVar.k((e) this.J0.get()), 0, 5);
                                        this.J0 = null;
                                    }
                                    weakReference3 = this.I0;
                                    if (weakReference3 != null) {
                                        obj2 = obj;
                                        obj = obj2;
                                        dVar.f(dVar.k((e) this.I0.get()), dVar.k(obj2), 0, 5);
                                        this.I0 = null;
                                    }
                                    weakReference4 = this.K0;
                                    if (weakReference4 == null) {
                                    }
                                    dVar.p();
                                    eVar3 = eVar4;
                                    z14 = true;
                                }
                                zArr = m.f128a;
                                if (z14) {
                                    zArr[2] = false;
                                    zW2 = W(64);
                                    Q(dVar, zW2);
                                    size = this.f136r0.size();
                                    i18 = 0;
                                    z14 = false;
                                    while (i18 < size) {
                                        boolean[] zArr8 = zArr;
                                        hVar = this.f136r0.get(i18);
                                        hVar.Q(dVar, zW2);
                                        int i512 = i18;
                                        boolean z29 = zW2;
                                        if (hVar.f61h == -1) {
                                            z14 = true;
                                        } else {
                                            z14 = true;
                                        }
                                        i18 = i512 + 1;
                                        zArr = zArr8;
                                        zW2 = z29;
                                    }
                                    zArr2 = zArr;
                                } else {
                                    zArr2 = zArr;
                                    Q(dVar, zW);
                                    while (i16 < i12) {
                                        this.f136r0.get(i16).Q(dVar, zW);
                                    }
                                    z14 = false;
                                }
                                if (!z12) {
                                }
                                iMax = Math.max(this.f54d0, q());
                                if (iMax > q()) {
                                    O(iMax);
                                    aVarArr[0] = aVar5;
                                    z14 = true;
                                    z16 = true;
                                }
                                iMax2 = Math.max(this.f56e0, k());
                                if (iMax2 > k()) {
                                    L(iMax2);
                                    r14 = 1;
                                    aVarArr[1] = aVar5;
                                    z14 = true;
                                    z16 = true;
                                } else {
                                    r14 = 1;
                                }
                                if (z16) {
                                    z13 = z16;
                                    i17 = 8;
                                } else {
                                    if (aVarArr[0] == aVar) {
                                        this.F0 = r14;
                                        aVarArr[0] = aVar5;
                                        O(i10);
                                        z14 = true;
                                        z16 = true;
                                    }
                                    if (aVarArr[r14] == aVar) {
                                        z13 = z16;
                                        i17 = 8;
                                    } else {
                                        z13 = z16;
                                        i17 = 8;
                                    }
                                }
                                if (i15 > i17) {
                                    z14 = false;
                                }
                                i14 = i15;
                                z12 = z12;
                                aVar3 = aVar5;
                                eVar = eVar3;
                            }
                            z15 = z13;
                            this.f136r0 = arrayList13;
                            if (z15) {
                                aVarArr[0] = aVar2;
                                aVarArr[1] = aVar4;
                            }
                            F(dVar.f36954m);
                        }
                        i22 = iMax4;
                        iK = i22;
                        iMax4 = iK;
                        i10 = iQ;
                        z10 = true;
                        if (W(64)) {
                            z11 = true;
                        } else {
                            z11 = true;
                        }
                        dVar.getClass();
                        dVar.f36950h = false;
                        if (this.E0 == 0) {
                            c10 = 1;
                        } else {
                            c10 = 1;
                        }
                        ArrayList<h> arrayList14 = this.f136r0;
                        if (aVarArr[0] != aVar) {
                            z12 = true;
                        } else {
                            z12 = true;
                        }
                        this.A0 = 0;
                        this.B0 = 0;
                        i12 = i11;
                        while (i13 < i12) {
                            hVar2 = this.f136r0.get(i13);
                            if (hVar2 instanceof p) {
                                ((p) hVar2).R();
                            }
                        }
                        zW = W(64);
                        z13 = z10;
                        i14 = 0;
                        z14 = true;
                        while (z14) {
                            i15 = i14 + 1;
                            dVar.t();
                            aVar5 = aVar3;
                            this.A0 = 0;
                            this.B0 = 0;
                            g(dVar);
                            while (i19 < i12) {
                                this.f136r0.get(i19).g(dVar);
                            }
                            T(dVar);
                            weakReference = this.H0;
                            if (weakReference != null) {
                                if (weakReference.get() != null) {
                                    eVar4 = eVar;
                                    z12 = z12;
                                    z16 = z13;
                                    dVar.f(dVar.k((e) this.H0.get()), dVar.k(eVar4), 0, 5);
                                    this.H0 = null;
                                } else {
                                    z16 = z13;
                                    eVar4 = eVar;
                                    z12 = z12;
                                }
                                weakReference2 = this.J0;
                                if (weakReference2 != null) {
                                    dVar.f(dVar.k(this.M), dVar.k((e) this.J0.get()), 0, 5);
                                    this.J0 = null;
                                }
                                weakReference3 = this.I0;
                                if (weakReference3 != null) {
                                    obj2 = obj;
                                    obj = obj2;
                                    dVar.f(dVar.k((e) this.I0.get()), dVar.k(obj2), 0, 5);
                                    this.I0 = null;
                                }
                                weakReference4 = this.K0;
                                if (weakReference4 == null) {
                                }
                                dVar.p();
                                eVar3 = eVar4;
                                z14 = true;
                            } else {
                                z16 = z13;
                                eVar4 = eVar;
                                z12 = z12;
                                weakReference2 = this.J0;
                                if (weakReference2 != null) {
                                    dVar.f(dVar.k(this.M), dVar.k((e) this.J0.get()), 0, 5);
                                    this.J0 = null;
                                }
                                weakReference3 = this.I0;
                                if (weakReference3 != null) {
                                    obj2 = obj;
                                    obj = obj2;
                                    dVar.f(dVar.k((e) this.I0.get()), dVar.k(obj2), 0, 5);
                                    this.I0 = null;
                                }
                                weakReference4 = this.K0;
                                if (weakReference4 == null) {
                                }
                                dVar.p();
                                eVar3 = eVar4;
                                z14 = true;
                            }
                            zArr = m.f128a;
                            if (z14) {
                                zArr[2] = false;
                                zW2 = W(64);
                                Q(dVar, zW2);
                                size = this.f136r0.size();
                                i18 = 0;
                                z14 = false;
                                while (i18 < size) {
                                    boolean[] zArr9 = zArr;
                                    hVar = this.f136r0.get(i18);
                                    hVar.Q(dVar, zW2);
                                    int i513 = i18;
                                    boolean z210 = zW2;
                                    if (hVar.f61h == -1) {
                                        z14 = true;
                                    } else {
                                        z14 = true;
                                    }
                                    i18 = i513 + 1;
                                    zArr = zArr9;
                                    zW2 = z210;
                                }
                                zArr2 = zArr;
                            } else {
                                zArr2 = zArr;
                                Q(dVar, zW);
                                while (i16 < i12) {
                                    this.f136r0.get(i16).Q(dVar, zW);
                                }
                                z14 = false;
                            }
                            if (!z12) {
                            }
                            iMax = Math.max(this.f54d0, q());
                            if (iMax > q()) {
                                O(iMax);
                                aVarArr[0] = aVar5;
                                z14 = true;
                                z16 = true;
                            }
                            iMax2 = Math.max(this.f56e0, k());
                            if (iMax2 > k()) {
                                L(iMax2);
                                r14 = 1;
                                aVarArr[1] = aVar5;
                                z14 = true;
                                z16 = true;
                            } else {
                                r14 = 1;
                            }
                            if (z16) {
                                z13 = z16;
                                i17 = 8;
                            } else {
                                if (aVarArr[0] == aVar) {
                                    this.F0 = r14;
                                    aVarArr[0] = aVar5;
                                    O(i10);
                                    z14 = true;
                                    z16 = true;
                                }
                                if (aVarArr[r14] == aVar) {
                                    z13 = z16;
                                    i17 = 8;
                                } else {
                                    z13 = z16;
                                    i17 = 8;
                                }
                            }
                            if (i15 > i17) {
                                z14 = false;
                            }
                            i14 = i15;
                            z12 = z12;
                            aVar3 = aVar5;
                            eVar = eVar3;
                        }
                        z15 = z13;
                        this.f136r0 = arrayList14;
                        if (z15) {
                            aVarArr[0] = aVar2;
                            aVarArr[1] = aVar4;
                        }
                        F(dVar.f36954m);
                    }
                    aVar3 = aVar23;
                    dVar = dVar4;
                    aVar = aVar22;
                }
                aVar4 = aVar6;
                i10 = i20;
                aVar2 = aVar7;
            }
        }
        z10 = false;
        if (W(64)) {
            z11 = true;
        } else {
            z11 = true;
        }
        dVar.getClass();
        dVar.f36950h = false;
        if (this.E0 == 0) {
            c10 = 1;
        } else {
            c10 = 1;
        }
        ArrayList<h> arrayList15 = this.f136r0;
        if (aVarArr[0] != aVar) {
            z12 = true;
        } else {
            z12 = true;
        }
        this.A0 = 0;
        this.B0 = 0;
        i12 = i11;
        while (i13 < i12) {
            hVar2 = this.f136r0.get(i13);
            if (hVar2 instanceof p) {
                ((p) hVar2).R();
            }
        }
        zW = W(64);
        z13 = z10;
        i14 = 0;
        z14 = true;
        while (z14) {
            i15 = i14 + 1;
            dVar.t();
            aVar5 = aVar3;
            this.A0 = 0;
            this.B0 = 0;
            g(dVar);
            while (i19 < i12) {
                this.f136r0.get(i19).g(dVar);
            }
            T(dVar);
            weakReference = this.H0;
            if (weakReference != null) {
                if (weakReference.get() != null) {
                    eVar4 = eVar;
                    z12 = z12;
                    z16 = z13;
                    dVar.f(dVar.k((e) this.H0.get()), dVar.k(eVar4), 0, 5);
                    this.H0 = null;
                } else {
                    z16 = z13;
                    eVar4 = eVar;
                    z12 = z12;
                }
                weakReference2 = this.J0;
                if (weakReference2 != null) {
                    dVar.f(dVar.k(this.M), dVar.k((e) this.J0.get()), 0, 5);
                    this.J0 = null;
                }
                weakReference3 = this.I0;
                if (weakReference3 != null) {
                    obj2 = obj;
                    obj = obj2;
                    dVar.f(dVar.k((e) this.I0.get()), dVar.k(obj2), 0, 5);
                    this.I0 = null;
                }
                weakReference4 = this.K0;
                if (weakReference4 == null) {
                }
                dVar.p();
                eVar3 = eVar4;
                z14 = true;
            } else {
                z16 = z13;
                eVar4 = eVar;
                z12 = z12;
                weakReference2 = this.J0;
                if (weakReference2 != null) {
                    dVar.f(dVar.k(this.M), dVar.k((e) this.J0.get()), 0, 5);
                    this.J0 = null;
                }
                weakReference3 = this.I0;
                if (weakReference3 != null) {
                    obj2 = obj;
                    obj = obj2;
                    dVar.f(dVar.k((e) this.I0.get()), dVar.k(obj2), 0, 5);
                    this.I0 = null;
                }
                weakReference4 = this.K0;
                if (weakReference4 == null) {
                }
                dVar.p();
                eVar3 = eVar4;
                z14 = true;
            }
            zArr = m.f128a;
            if (z14) {
                zArr[2] = false;
                zW2 = W(64);
                Q(dVar, zW2);
                size = this.f136r0.size();
                i18 = 0;
                z14 = false;
                while (i18 < size) {
                    boolean[] zArr10 = zArr;
                    hVar = this.f136r0.get(i18);
                    hVar.Q(dVar, zW2);
                    int i514 = i18;
                    boolean z211 = zW2;
                    if (hVar.f61h == -1) {
                        z14 = true;
                    } else {
                        z14 = true;
                    }
                    i18 = i514 + 1;
                    zArr = zArr10;
                    zW2 = z211;
                }
                zArr2 = zArr;
            } else {
                zArr2 = zArr;
                Q(dVar, zW);
                while (i16 < i12) {
                    this.f136r0.get(i16).Q(dVar, zW);
                }
                z14 = false;
            }
            if (!z12) {
            }
            iMax = Math.max(this.f54d0, q());
            if (iMax > q()) {
                O(iMax);
                aVarArr[0] = aVar5;
                z14 = true;
                z16 = true;
            }
            iMax2 = Math.max(this.f56e0, k());
            if (iMax2 > k()) {
                L(iMax2);
                r14 = 1;
                aVarArr[1] = aVar5;
                z14 = true;
                z16 = true;
            } else {
                r14 = 1;
            }
            if (z16) {
                z13 = z16;
                i17 = 8;
            } else {
                if (aVarArr[0] == aVar) {
                    this.F0 = r14;
                    aVarArr[0] = aVar5;
                    O(i10);
                    z14 = true;
                    z16 = true;
                }
                if (aVarArr[r14] == aVar) {
                    z13 = z16;
                    i17 = 8;
                } else {
                    z13 = z16;
                    i17 = 8;
                }
            }
            if (i15 > i17) {
                z14 = false;
            }
            i14 = i15;
            z12 = z12;
            aVar3 = aVar5;
            eVar = eVar3;
        }
        z15 = z13;
        this.f136r0 = arrayList15;
        if (z15) {
            aVarArr[0] = aVar2;
            aVarArr[1] = aVar4;
        }
        F(dVar.f36954m);
    }

    public final void S(h hVar, int i10) {
        if (i10 == 0) {
            int i11 = this.A0 + 1;
            d[] dVarArr = this.D0;
            if (i11 >= dVarArr.length) {
                this.D0 = (d[]) Arrays.copyOf(dVarArr, dVarArr.length * 2);
            }
            d[] dVarArr2 = this.D0;
            int i12 = this.A0;
            dVarArr2[i12] = new d(hVar, 0, this.f96w0);
            this.A0 = i12 + 1;
            return;
        }
        if (i10 == 1) {
            int i13 = this.B0 + 1;
            d[] dVarArr3 = this.C0;
            if (i13 >= dVarArr3.length) {
                this.C0 = (d[]) Arrays.copyOf(dVarArr3, dVarArr3.length * 2);
            }
            d[] dVarArr4 = this.C0;
            int i14 = this.B0;
            dVarArr4[i14] = new d(hVar, 1, this.f96w0);
            this.B0 = i14 + 1;
        }
    }

    public final void T(y.d dVar) {
        i iVar;
        y.d dVar2;
        boolean zW = W(64);
        b(dVar, zW);
        int size = this.f136r0.size();
        boolean z10 = false;
        for (int i10 = 0; i10 < size; i10++) {
            h hVar = this.f136r0.get(i10);
            boolean[] zArr = hVar.T;
            zArr[0] = false;
            zArr[1] = false;
            if (hVar instanceof b) {
                z10 = true;
            }
        }
        if (z10) {
            for (int i11 = 0; i11 < size; i11++) {
                h hVar2 = this.f136r0.get(i11);
                if (hVar2 instanceof b) {
                    b bVar = (b) hVar2;
                    for (int i12 = 0; i12 < bVar.f127s0; i12++) {
                        h hVar3 = bVar.f126r0[i12];
                        if (bVar.f8u0 || hVar3.c()) {
                            int i13 = bVar.f7t0;
                            if (i13 == 0 || i13 == 1) {
                                hVar3.T[0] = true;
                            } else if (i13 == 2 || i13 == 3) {
                                hVar3.T[1] = true;
                            }
                        }
                    }
                }
            }
        }
        HashSet<h> hashSet = this.L0;
        hashSet.clear();
        for (int i14 = 0; i14 < size; i14++) {
            h hVar4 = this.f136r0.get(i14);
            hVar4.getClass();
            boolean z11 = hVar4 instanceof o;
            if (z11 || (hVar4 instanceof k)) {
                if (z11) {
                    hashSet.add(hVar4);
                } else {
                    hVar4.b(dVar, zW);
                }
            }
        }
        while (hashSet.size() > 0) {
            int size2 = hashSet.size();
            Iterator<h> it = hashSet.iterator();
            while (it.hasNext()) {
                o oVar = (o) it.next();
                for (int i15 = 0; i15 < oVar.f127s0; i15++) {
                    if (hashSet.contains(oVar.f126r0[i15])) {
                        oVar.b(dVar, zW);
                        hashSet.remove(oVar);
                        break;
                    }
                }
            }
            if (size2 == hashSet.size()) {
                Iterator<h> it2 = hashSet.iterator();
                while (it2.hasNext()) {
                    it2.next().b(dVar, zW);
                }
                hashSet.clear();
            }
        }
        boolean z12 = y.d.f36942q;
        h.a aVar = h.a.f88b;
        if (z12) {
            HashSet<h> hashSet2 = new HashSet<>();
            for (int i16 = 0; i16 < size; i16++) {
                h hVar5 = this.f136r0.get(i16);
                hVar5.getClass();
                if (!(hVar5 instanceof o) && !(hVar5 instanceof k)) {
                    hashSet2.add(hVar5);
                }
            }
            iVar = this;
            dVar2 = dVar;
            iVar.a(this, dVar2, hashSet2, this.U[0] == aVar ? 0 : 1, false);
            for (h hVar6 : hashSet2) {
                m.a(this, dVar2, hVar6);
                hVar6.b(dVar2, zW);
            }
        } else {
            iVar = this;
            dVar2 = dVar;
            for (int i17 = 0; i17 < size; i17++) {
                h hVar7 = iVar.f136r0.get(i17);
                if (hVar7 instanceof i) {
                    h.a[] aVarArr = hVar7.U;
                    h.a aVar2 = aVarArr[0];
                    h.a aVar3 = aVarArr[1];
                    h.a aVar4 = h.a.f87a;
                    if (aVar2 == aVar) {
                        hVar7.M(aVar4);
                    }
                    if (aVar3 == aVar) {
                        hVar7.N(aVar4);
                    }
                    hVar7.b(dVar2, zW);
                    if (aVar2 == aVar) {
                        hVar7.M(aVar2);
                    }
                    if (aVar3 == aVar) {
                        hVar7.N(aVar3);
                    }
                } else {
                    m.a(this, dVar2, hVar7);
                    if (!(hVar7 instanceof o) && !(hVar7 instanceof k)) {
                        hVar7.b(dVar2, zW);
                    }
                }
            }
        }
        if (iVar.A0 > 0) {
            c.a(this, dVar2, null, 0);
        }
        if (iVar.B0 > 0) {
            c.a(this, dVar2, null, 1);
        }
    }

    public final boolean U(int i10, boolean z10) {
        boolean z11;
        boolean z12;
        h.a aVar;
        boolean z13;
        b0.e eVar = this.f93t0;
        ArrayList<b0.p> arrayList = eVar.f4353e;
        i iVar = eVar.f4349a;
        h.a aVarJ = iVar.j(0);
        h.a[] aVarArr = iVar.U;
        h.a aVarJ2 = iVar.j(1);
        int iR = iVar.r();
        int iS = iVar.s();
        h.a aVar2 = h.a.f87a;
        if (z10 && (aVarJ == (aVar = h.a.f88b) || aVarJ2 == aVar)) {
            int size = arrayList.size();
            int i11 = 0;
            while (true) {
                if (i11 >= size) {
                    z13 = z10;
                    break;
                }
                b0.p pVar = arrayList.get(i11);
                i11++;
                b0.p pVar2 = pVar;
                if (pVar2.f4395f == i10 && !pVar2.k()) {
                    z13 = false;
                    break;
                }
            }
            if (i10 == 0) {
                if (z13 && aVarJ == aVar) {
                    iVar.M(aVar2);
                    iVar.O(eVar.d(iVar, 0));
                    iVar.f53d.f4394e.d(iVar.q());
                }
            } else if (z13 && aVarJ2 == aVar) {
                iVar.N(aVar2);
                iVar.L(eVar.d(iVar, 1));
                iVar.f55e.f4394e.d(iVar.k());
            }
        }
        h.a aVar3 = h.a.f90d;
        if (i10 == 0) {
            h.a aVar4 = aVarArr[0];
            if (aVar4 == aVar2 || aVar4 == aVar3) {
                int iQ = iVar.q() + iR;
                iVar.f53d.f4398i.d(iQ);
                iVar.f53d.f4394e.d(iQ - iR);
                z11 = true;
            } else {
                z11 = false;
            }
        } else {
            h.a aVar5 = aVarArr[1];
            if (aVar5 == aVar2 || aVar5 == aVar3) {
                int iK = iVar.k() + iS;
                iVar.f55e.f4398i.d(iK);
                iVar.f55e.f4394e.d(iK - iS);
                z11 = true;
            } else {
                z11 = false;
            }
        }
        eVar.g();
        int size2 = arrayList.size();
        int i12 = 0;
        while (i12 < size2) {
            b0.p pVar3 = arrayList.get(i12);
            i12++;
            b0.p pVar4 = pVar3;
            if (pVar4.f4395f == i10 && (pVar4.f4391b != iVar || pVar4.f4396g)) {
                pVar4.e();
            }
        }
        int size3 = arrayList.size();
        int i13 = 0;
        while (i13 < size3) {
            b0.p pVar5 = arrayList.get(i13);
            i13++;
            b0.p pVar6 = pVar5;
            if (pVar6.f4395f == i10 && (z11 || pVar6.f4391b != iVar)) {
                if (!pVar6.f4397h.j || !pVar6.f4398i.j || (!(pVar6 instanceof b0.c) && !pVar6.f4394e.j)) {
                    z12 = false;
                    iVar.M(aVarJ);
                    iVar.N(aVarJ2);
                    return z12;
                }
            }
        }
        z12 = true;
        iVar.M(aVarJ);
        iVar.N(aVarJ2);
        return z12;
    }

    public final boolean W(int i10) {
        return (this.E0 & i10) == i10;
    }

    @Override // a0.h
    public final void n(StringBuilder sb2) {
        sb2.append(this.j + ":{\n");
        StringBuilder sb3 = new StringBuilder("  actualWidth:");
        sb3.append(this.W);
        sb2.append(sb3.toString());
        sb2.append("\n");
        sb2.append("  actualHeight:" + this.X);
        sb2.append("\n");
        ArrayList<h> arrayList = this.f136r0;
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            h hVar = arrayList.get(i10);
            i10++;
            hVar.n(sb2);
            sb2.append(",\n");
        }
        sb2.append("}");
    }
}
