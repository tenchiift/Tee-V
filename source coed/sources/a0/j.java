package a0;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class j extends o {

    /* JADX INFO: renamed from: b1, reason: collision with root package name */
    public h[] f101b1;
    public int E0 = -1;
    public int F0 = -1;
    public int G0 = -1;
    public int H0 = -1;
    public int I0 = -1;
    public int J0 = -1;
    public float K0 = 0.5f;
    public float L0 = 0.5f;
    public float M0 = 0.5f;
    public float N0 = 0.5f;
    public float O0 = 0.5f;
    public float P0 = 0.5f;
    public int Q0 = 0;
    public int R0 = 0;
    public int S0 = 2;
    public int T0 = 2;
    public int U0 = 0;
    public int V0 = -1;
    public int W0 = 0;
    public final ArrayList<a> X0 = new ArrayList<>();
    public h[] Y0 = null;
    public h[] Z0 = null;

    /* JADX INFO: renamed from: a1, reason: collision with root package name */
    public int[] f100a1 = null;

    /* JADX INFO: renamed from: c1, reason: collision with root package name */
    public int f102c1 = 0;

    public class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f103a;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public e f106d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public e f107e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public e f108f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public e f109g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f110h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f111i;
        public int j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public int f112k;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public int f118q;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public h f104b = null;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f105c = 0;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public int f113l = 0;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public int f114m = 0;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public int f115n = 0;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public int f116o = 0;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public int f117p = 0;

        public a(int i10, e eVar, e eVar2, e eVar3, e eVar4, int i11) {
            this.f103a = i10;
            this.f106d = eVar;
            this.f107e = eVar2;
            this.f108f = eVar3;
            this.f109g = eVar4;
            this.f110h = j.this.f133x0;
            this.f111i = j.this.f129t0;
            this.j = j.this.f134y0;
            this.f112k = j.this.f130u0;
            this.f118q = i11;
        }

        public final void a(h hVar) {
            int i10 = this.f103a;
            h.a aVar = h.a.f89c;
            j jVar = j.this;
            if (i10 == 0) {
                int iW = jVar.W(hVar, this.f118q);
                if (hVar.U[0] == aVar) {
                    this.f117p++;
                    iW = 0;
                }
                this.f113l = iW + (hVar.f64i0 != 8 ? jVar.Q0 : 0) + this.f113l;
                int iV = jVar.V(hVar, this.f118q);
                if (this.f104b == null || this.f105c < iV) {
                    this.f104b = hVar;
                    this.f105c = iV;
                    this.f114m = iV;
                }
            } else {
                int iW2 = jVar.W(hVar, this.f118q);
                int iV2 = jVar.V(hVar, this.f118q);
                if (hVar.U[1] == aVar) {
                    this.f117p++;
                    iV2 = 0;
                }
                this.f114m = iV2 + (hVar.f64i0 != 8 ? jVar.R0 : 0) + this.f114m;
                if (this.f104b == null || this.f105c < iW2) {
                    this.f104b = hVar;
                    this.f105c = iW2;
                    this.f113l = iW2;
                }
            }
            this.f116o++;
        }

        public final void b(int i10, boolean z10, boolean z11) {
            j jVar;
            int i11;
            int i12;
            h hVar;
            boolean z12;
            float f10;
            float f11;
            int i13;
            float f12;
            float f13;
            int i14;
            int i15 = this.f116o;
            int i16 = 0;
            while (true) {
                jVar = j.this;
                if (i16 >= i15 || (i14 = this.f115n + i16) >= jVar.f102c1) {
                    break;
                }
                h hVar2 = jVar.f101b1[i14];
                if (hVar2 != null) {
                    hVar2.D();
                }
                i16++;
            }
            if (i15 == 0 || this.f104b == null) {
                return;
            }
            boolean z13 = z11 && i10 == 0;
            int i17 = -1;
            int i18 = -1;
            for (int i19 = 0; i19 < i15; i19++) {
                int i20 = this.f115n + (z10 ? (i15 - 1) - i19 : i19);
                if (i20 >= jVar.f102c1) {
                    break;
                }
                h hVar3 = jVar.f101b1[i20];
                if (hVar3 != null && hVar3.f64i0 == 0) {
                    if (i17 == -1) {
                        i17 = i19;
                    }
                    i18 = i19;
                }
            }
            if (this.f103a == 0) {
                h hVar4 = this.f104b;
                hVar4.f69l0 = jVar.F0;
                e eVar = hVar4.M;
                e eVar2 = hVar4.K;
                int i21 = this.f111i;
                if (i10 > 0) {
                    i21 += jVar.R0;
                }
                eVar2.a(this.f107e, i21);
                if (z11) {
                    eVar.a(this.f109g, this.f112k);
                }
                if (i10 > 0) {
                    this.f107e.f30d.M.a(eVar2, 0);
                }
                if (jVar.T0 != 3 || hVar4.E) {
                    hVar = hVar4;
                    break;
                }
                int i22 = 0;
                while (true) {
                    if (i22 < i15) {
                        int i23 = this.f115n + (z10 ? (i15 - 1) - i22 : i22);
                        if (i23 < jVar.f102c1) {
                            hVar = jVar.f101b1[i23];
                            if (hVar.E) {
                                break;
                            } else {
                                i22++;
                            }
                        }
                    }
                    hVar = hVar4;
                    break;
                }
                h hVar5 = null;
                int i24 = 0;
                while (i24 < i15) {
                    int i25 = z10 ? (i15 - 1) - i24 : i24;
                    int i26 = this.f115n + i25;
                    if (i26 >= jVar.f102c1) {
                        return;
                    }
                    h hVar6 = jVar.f101b1[i26];
                    if (hVar6 == null) {
                        i15 = i15;
                        z12 = z13;
                        i18 = i18;
                    } else {
                        e eVar3 = hVar6.M;
                        e eVar4 = hVar6.K;
                        e eVar5 = hVar6.J;
                        z12 = z13;
                        if (i24 == 0) {
                            hVar6.f(eVar5, this.f106d, this.f110h);
                        }
                        if (i25 == 0) {
                            int i27 = jVar.E0;
                            if (z10) {
                                f10 = 1.0f;
                                f11 = 1.0f - jVar.K0;
                            } else {
                                f10 = 1.0f;
                                f11 = jVar.K0;
                            }
                            if (this.f115n != 0 || (i13 = jVar.G0) == -1) {
                                if (!z11 || (i13 = jVar.I0) == -1) {
                                    i13 = i27;
                                    f12 = f11;
                                } else if (z10) {
                                    f13 = jVar.O0;
                                    f12 = f10 - f13;
                                } else {
                                    f12 = jVar.O0;
                                }
                            } else if (z10) {
                                f13 = jVar.M0;
                                f12 = f10 - f13;
                            } else {
                                f12 = jVar.M0;
                            }
                            hVar6.f67k0 = i13;
                            hVar6.f58f0 = f12;
                        }
                        if (i24 == i15 - 1) {
                            hVar6.f(hVar6.L, this.f108f, this.j);
                        }
                        if (hVar5 != null) {
                            e eVar6 = hVar5.L;
                            eVar5.a(eVar6, jVar.Q0);
                            if (i24 == i17) {
                                int i28 = this.f110h;
                                if (eVar5.h()) {
                                    eVar5.f34h = i28;
                                }
                            }
                            eVar6.a(eVar5, 0);
                            if (i24 == i18 + 1) {
                                int i29 = this.j;
                                if (eVar6.h()) {
                                    eVar6.f34h = i29;
                                }
                            }
                        }
                        if (hVar6 != hVar4) {
                            int i30 = jVar.T0;
                            if (i30 == 3 && hVar.E && hVar6 != hVar && hVar6.E) {
                                hVar6.N.a(hVar.N, 0);
                            } else if (i30 == 0) {
                                eVar4.a(eVar2, 0);
                            } else if (i30 == 1) {
                                eVar3.a(eVar, 0);
                            } else if (z12) {
                                eVar4.a(this.f107e, this.f111i);
                                eVar3.a(this.f109g, this.f112k);
                            } else {
                                eVar4.a(eVar2, 0);
                                eVar3.a(eVar, 0);
                            }
                        }
                        hVar5 = hVar6;
                    }
                    i24++;
                    z13 = z12;
                    i18 = i18;
                    i15 = i15;
                }
                return;
            }
            int i31 = i15;
            boolean z14 = z13;
            int i32 = i18;
            h hVar7 = this.f104b;
            hVar7.f67k0 = jVar.E0;
            e eVar7 = hVar7.J;
            e eVar8 = hVar7.L;
            int i33 = this.f110h;
            if (i10 > 0) {
                i33 += jVar.Q0;
            }
            if (z10) {
                eVar8.a(this.f108f, i33);
                if (z11) {
                    eVar7.a(this.f106d, this.j);
                }
                if (i10 > 0) {
                    this.f108f.f30d.J.a(eVar8, 0);
                }
            } else {
                eVar7.a(this.f106d, i33);
                if (z11) {
                    eVar8.a(this.f108f, this.j);
                }
                if (i10 > 0) {
                    this.f106d.f30d.L.a(eVar7, 0);
                }
            }
            int i34 = 0;
            h hVar8 = null;
            while (true) {
                int i35 = i31;
                if (i34 >= i35 || (i11 = this.f115n + i34) >= jVar.f102c1) {
                    return;
                }
                h hVar9 = jVar.f101b1[i11];
                if (hVar9 == null) {
                    i31 = i35;
                } else {
                    e eVar9 = hVar9.K;
                    e eVar10 = hVar9.L;
                    e eVar11 = hVar9.J;
                    if (i34 == 0) {
                        hVar9.f(eVar9, this.f107e, this.f111i);
                        int i36 = jVar.F0;
                        float f14 = jVar.L0;
                        if (this.f115n == 0) {
                            int i37 = jVar.H0;
                            i31 = i35;
                            i12 = -1;
                            if (i37 != -1) {
                                f14 = jVar.N0;
                            }
                            i36 = i37;
                            hVar9.f69l0 = i36;
                            hVar9.f60g0 = f14;
                        } else {
                            i31 = i35;
                            i12 = -1;
                        }
                        if (z11 && (i37 = jVar.J0) != i12) {
                            f14 = jVar.P0;
                            i36 = i37;
                        }
                        hVar9.f69l0 = i36;
                        hVar9.f60g0 = f14;
                    } else {
                        i31 = i35;
                    }
                    if (i34 == i31 - 1) {
                        hVar9.f(hVar9.M, this.f109g, this.f112k);
                    }
                    if (hVar8 != null) {
                        e eVar12 = hVar8.M;
                        eVar9.a(eVar12, jVar.R0);
                        if (i34 == i17) {
                            int i38 = this.f111i;
                            if (eVar9.h()) {
                                eVar9.f34h = i38;
                            }
                        }
                        eVar12.a(eVar9, 0);
                        if (i34 == i32 + 1) {
                            int i39 = this.f112k;
                            if (eVar12.h()) {
                                eVar12.f34h = i39;
                            }
                        }
                    }
                    if (hVar9 != hVar7) {
                        if (z10) {
                            int i40 = jVar.S0;
                            if (i40 == 0) {
                                eVar10.a(eVar8, 0);
                            } else if (i40 == 1) {
                                eVar11.a(eVar7, 0);
                            } else if (i40 == 2) {
                                eVar11.a(eVar7, 0);
                                eVar10.a(eVar8, 0);
                            }
                        } else {
                            int i41 = jVar.S0;
                            if (i41 == 0) {
                                eVar11.a(eVar7, 0);
                            } else if (i41 == 1) {
                                eVar10.a(eVar8, 0);
                            } else if (i41 == 2) {
                                if (z14) {
                                    eVar11.a(this.f106d, this.f110h);
                                    eVar10.a(this.f108f, this.j);
                                } else {
                                    eVar11.a(eVar7, 0);
                                    eVar10.a(eVar8, 0);
                                }
                            }
                        }
                    }
                    hVar8 = hVar9;
                }
                i34++;
            }
        }

        public final int c() {
            return this.f103a == 1 ? this.f114m - j.this.R0 : this.f114m;
        }

        public final int d() {
            return this.f103a == 0 ? this.f113l - j.this.Q0 : this.f113l;
        }

        public final void e(int i10) {
            int i11 = this.f117p;
            if (i11 == 0) {
                return;
            }
            int i12 = this.f116o;
            int i13 = i10 / i11;
            for (int i14 = 0; i14 < i12; i14++) {
                int i15 = this.f115n;
                int i16 = i15 + i14;
                j jVar = j.this;
                if (i16 >= jVar.f102c1) {
                    break;
                }
                h hVar = jVar.f101b1[i15 + i14];
                int i17 = this.f103a;
                h.a aVar = h.a.f87a;
                h.a aVar2 = h.a.f89c;
                if (i17 == 0) {
                    if (hVar != null) {
                        h.a[] aVarArr = hVar.U;
                        if (aVarArr[0] == aVar2 && hVar.f79r == 0) {
                            jVar.U(hVar, aVar, i13, aVarArr[1], hVar.k());
                        }
                    }
                } else if (hVar != null) {
                    h.a[] aVarArr2 = hVar.U;
                    if (aVarArr2[1] == aVar2 && hVar.f80s == 0) {
                        int i18 = i13;
                        jVar.U(hVar, aVarArr2[0], hVar.q(), aVar, i18);
                        i13 = i18;
                    }
                }
            }
            this.f113l = 0;
            this.f114m = 0;
            this.f104b = null;
            this.f105c = 0;
            int i19 = this.f116o;
            for (int i20 = 0; i20 < i19; i20++) {
                int i21 = this.f115n + i20;
                j jVar2 = j.this;
                if (i21 >= jVar2.f102c1) {
                    return;
                }
                h hVar2 = jVar2.f101b1[i21];
                if (this.f103a == 0) {
                    int iQ = hVar2.q();
                    int i22 = jVar2.Q0;
                    if (hVar2.f64i0 == 8) {
                        i22 = 0;
                    }
                    this.f113l = iQ + i22 + this.f113l;
                    int iV = jVar2.V(hVar2, this.f118q);
                    if (this.f104b == null || this.f105c < iV) {
                        this.f104b = hVar2;
                        this.f105c = iV;
                        this.f114m = iV;
                    }
                } else {
                    int iW = jVar2.W(hVar2, this.f118q);
                    int iV2 = jVar2.V(hVar2, this.f118q);
                    int i23 = jVar2.R0;
                    if (hVar2.f64i0 == 8) {
                        i23 = 0;
                    }
                    this.f114m = iV2 + i23 + this.f114m;
                    if (this.f104b == null || this.f105c < iW) {
                        this.f104b = hVar2;
                        this.f105c = iW;
                        this.f113l = iW;
                    }
                }
            }
        }

        public final void f(int i10, e eVar, e eVar2, e eVar3, e eVar4, int i11, int i12, int i13, int i14, int i15) {
            this.f103a = i10;
            this.f106d = eVar;
            this.f107e = eVar2;
            this.f108f = eVar3;
            this.f109g = eVar4;
            this.f110h = i11;
            this.f111i = i12;
            this.j = i13;
            this.f112k = i14;
            this.f118q = i15;
        }
    }

    /* JADX WARN: Code duplicated, block: B:219:0x0379 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:220:0x037b  */
    /* JADX WARN: Code duplicated, block: B:221:0x0385  */
    /* JADX WARN: Code duplicated, block: B:224:0x0392  */
    /* JADX WARN: Code duplicated, block: B:226:0x0395  */
    /* JADX WARN: Code duplicated, block: B:231:0x03a4  */
    /* JADX WARN: Code duplicated, block: B:235:0x03ac  */
    /* JADX WARN: Code duplicated, block: B:238:0x03b3  */
    /* JADX WARN: Code duplicated, block: B:240:0x03b6  */
    /* JADX WARN: Code duplicated, block: B:242:0x03bc  */
    /* JADX WARN: Code duplicated, block: B:246:0x03c3  */
    /* JADX WARN: Code duplicated, block: B:251:0x03d2  */
    /* JADX WARN: Code duplicated, block: B:253:0x03d8  */
    /* JADX WARN: Code duplicated, block: B:256:0x03e6  */
    /* JADX WARN: Code duplicated, block: B:258:0x03ec  */
    /* JADX WARN: Code duplicated, block: B:263:0x03fa  */
    /* JADX WARN: Code duplicated, block: B:265:0x0400 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:266:0x0402  */
    /* JADX WARN: Code duplicated, block: B:271:0x0412  */
    /* JADX WARN: Code duplicated, block: B:273:0x0418 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:274:0x041a  */
    /* JADX WARN: Code duplicated, block: B:283:0x0437 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:444:0x0435 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:447:0x043d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:449:0x0374 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:459:0x03f0 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:463:0x040b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:466:0x0423 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:77:0x011a  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:279:0x042d -> B:216:0x0374). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:280:0x042f -> B:216:0x0374). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:282:0x0435 -> B:216:0x0374). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:283:0x0437 -> B:216:0x0374). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // a0.o
    public final void T(int r39, int r40, int r41, int r42) {
        /*
            Method dump skipped, instruction units count: 1759
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: a0.j.T(int, int, int, int):void");
    }

    public final int V(h hVar, int i10) {
        h hVar2;
        if (hVar == null) {
            return 0;
        }
        h.a[] aVarArr = hVar.U;
        if (aVarArr[1] == h.a.f89c) {
            int i11 = hVar.f80s;
            if (i11 == 0) {
                return 0;
            }
            if (i11 == 2) {
                int i12 = (int) (hVar.f86z * i10);
                if (i12 != hVar.k()) {
                    hVar.f59g = true;
                    U(hVar, aVarArr[0], hVar.q(), h.a.f87a, i12);
                }
                return i12;
            }
            hVar2 = hVar;
            if (i11 == 1) {
                return hVar2.k();
            }
            if (i11 == 3) {
                return (int) ((hVar2.q() * hVar2.Y) + 0.5f);
            }
        } else {
            hVar2 = hVar;
        }
        return hVar2.k();
    }

    public final int W(h hVar, int i10) {
        h hVar2;
        if (hVar == null) {
            return 0;
        }
        h.a[] aVarArr = hVar.U;
        if (aVarArr[0] == h.a.f89c) {
            int i11 = hVar.f79r;
            if (i11 == 0) {
                return 0;
            }
            if (i11 == 2) {
                int i12 = (int) (hVar.f83w * i10);
                if (i12 != hVar.q()) {
                    hVar.f59g = true;
                    U(hVar, h.a.f87a, i12, aVarArr[1], hVar.k());
                }
                return i12;
            }
            hVar2 = hVar;
            if (i11 == 1) {
                return hVar2.q();
            }
            if (i11 == 3) {
                return (int) ((hVar2.k() * hVar2.Y) + 0.5f);
            }
        } else {
            hVar2 = hVar;
        }
        return hVar2.q();
    }

    @Override // a0.h
    public final void b(y.d dVar, boolean z10) {
        h hVar;
        float f10;
        int i10;
        super.b(dVar, z10);
        h hVar2 = this.V;
        boolean z11 = hVar2 != null && ((i) hVar2).f96w0;
        int i11 = this.U0;
        ArrayList<a> arrayList = this.X0;
        if (i11 != 0) {
            if (i11 == 1) {
                int size = arrayList.size();
                int i12 = 0;
                while (i12 < size) {
                    arrayList.get(i12).b(i12, z11, i12 == size + (-1));
                    i12++;
                }
            } else if (i11 != 2) {
                if (i11 == 3) {
                    int size2 = arrayList.size();
                    int i13 = 0;
                    while (i13 < size2) {
                        arrayList.get(i13).b(i13, z11, i13 == size2 + (-1));
                        i13++;
                    }
                }
            } else if (this.f100a1 != null && this.Z0 != null && this.Y0 != null) {
                for (int i14 = 0; i14 < this.f102c1; i14++) {
                    this.f101b1[i14].D();
                }
                int[] iArr = this.f100a1;
                int i15 = iArr[0];
                int i16 = iArr[1];
                float f11 = this.K0;
                h hVar3 = null;
                int i17 = 0;
                while (i17 < i15) {
                    if (z11) {
                        i10 = (i15 - i17) - 1;
                        f10 = 1.0f - this.K0;
                    } else {
                        f10 = f11;
                        i10 = i17;
                    }
                    h hVar4 = this.Z0[i10];
                    if (hVar4 != null) {
                        e eVar = hVar4.J;
                        if (hVar4.f64i0 != 8) {
                            if (i17 == 0) {
                                hVar4.f(eVar, this.J, this.f133x0);
                                hVar4.f67k0 = this.E0;
                                hVar4.f58f0 = f10;
                            }
                            if (i17 == i15 - 1) {
                                hVar4.f(hVar4.L, this.L, this.f134y0);
                            }
                            if (i17 > 0 && hVar3 != null) {
                                e eVar2 = hVar3.L;
                                hVar4.f(eVar, eVar2, this.Q0);
                                hVar3.f(eVar2, eVar, 0);
                            }
                            hVar3 = hVar4;
                        }
                    }
                    i17++;
                    f11 = f10;
                }
                for (int i18 = 0; i18 < i16; i18++) {
                    h hVar5 = this.Y0[i18];
                    if (hVar5 != null) {
                        e eVar3 = hVar5.K;
                        if (hVar5.f64i0 != 8) {
                            if (i18 == 0) {
                                hVar5.f(eVar3, this.K, this.f129t0);
                                hVar5.f69l0 = this.F0;
                                hVar5.f60g0 = this.L0;
                            }
                            if (i18 == i16 - 1) {
                                hVar5.f(hVar5.M, this.M, this.f130u0);
                            }
                            if (i18 > 0 && hVar3 != null) {
                                e eVar4 = hVar3.M;
                                hVar5.f(eVar3, eVar4, this.R0);
                                hVar3.f(eVar4, eVar3, 0);
                            }
                            hVar3 = hVar5;
                        }
                    }
                }
                for (int i19 = 0; i19 < i15; i19++) {
                    for (int i20 = 0; i20 < i16; i20++) {
                        int i21 = (i20 * i15) + i19;
                        if (this.W0 == 1) {
                            i21 = (i19 * i16) + i20;
                        }
                        h[] hVarArr = this.f101b1;
                        if (i21 < hVarArr.length && (hVar = hVarArr[i21]) != null && hVar.f64i0 != 8) {
                            h hVar6 = this.Z0[i19];
                            h hVar7 = this.Y0[i20];
                            if (hVar != hVar6) {
                                hVar.f(hVar.J, hVar6.J, 0);
                                hVar.f(hVar.L, hVar6.L, 0);
                            }
                            if (hVar != hVar7) {
                                hVar.f(hVar.K, hVar7.K, 0);
                                hVar.f(hVar.M, hVar7.M, 0);
                            }
                        }
                    }
                }
            }
        } else if (arrayList.size() > 0) {
            arrayList.get(0).b(0, z11, true);
        }
        this.f135z0 = false;
    }
}
