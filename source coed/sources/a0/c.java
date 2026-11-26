package a0;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class c {
    /* JADX WARN: Code duplicated, block: B:189:0x0294  */
    /* JADX WARN: Code duplicated, block: B:206:0x02dc  */
    /* JADX WARN: Code duplicated, block: B:208:0x02df  */
    /* JADX WARN: Code duplicated, block: B:210:0x02e5  */
    /* JADX WARN: Code duplicated, block: B:212:0x0306  */
    /* JADX WARN: Code duplicated, block: B:235:0x0374  */
    /* JADX WARN: Code duplicated, block: B:237:0x038c  */
    /* JADX WARN: Code duplicated, block: B:239:0x0391  */
    /* JADX WARN: Code duplicated, block: B:243:0x03bc  */
    /* JADX WARN: Code duplicated, block: B:254:0x0425  */
    /* JADX WARN: Code duplicated, block: B:301:0x04cf  */
    /* JADX WARN: Code duplicated, block: B:407:0x0699  */
    /* JADX WARN: Code duplicated, block: B:410:0x06a4  */
    /* JADX WARN: Code duplicated, block: B:411:0x06a7  */
    /* JADX WARN: Code duplicated, block: B:414:0x06ad  */
    /* JADX WARN: Code duplicated, block: B:415:0x06b0  */
    /* JADX WARN: Code duplicated, block: B:417:0x06b4  */
    /* JADX WARN: Code duplicated, block: B:419:0x06bc  */
    /* JADX WARN: Code duplicated, block: B:422:0x06c4  */
    /* JADX WARN: Code duplicated, block: B:424:0x06c8 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:434:0x06e4 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:66:0x00f4  */
    /* JADX WARN: Code duplicated, block: B:75:0x0115  */
    public static void a(i iVar, y.d dVar, ArrayList<h> arrayList, int i10) {
        int i11;
        d[] dVarArr;
        int i12;
        int i13;
        boolean z10;
        boolean z11;
        boolean z12;
        int i14;
        h hVar;
        y.d dVar2;
        y.f fVar;
        e eVar;
        y.f fVar2;
        h hVar2;
        e eVar2;
        y.f fVar3;
        h hVar3;
        int i15;
        e[] eVarArr;
        int i16;
        e eVar3;
        e eVar4;
        y.f fVar4;
        e eVar5;
        y.f fVar5;
        int size;
        ArrayList<h> arrayList2;
        y.f fVar6;
        y.f fVar7;
        y.f fVar8;
        y.f fVar9;
        y.b bVarL;
        e eVar6;
        h hVar4;
        int i17;
        int i18;
        int i19;
        h hVar5;
        float f10;
        i iVar2 = iVar;
        if (i10 == 0) {
            i11 = iVar2.A0;
            dVarArr = iVar2.D0;
            i12 = 0;
        } else {
            i11 = iVar2.B0;
            dVarArr = iVar2.C0;
            i12 = 2;
        }
        int i20 = i11;
        d[] dVarArr2 = dVarArr;
        int i21 = 0;
        while (i21 < i20) {
            d dVar3 = dVarArr2[i21];
            boolean z13 = dVar3.f26q;
            h hVar6 = dVar3.f11a;
            e[] eVarArr2 = hVar6.R;
            h.a aVar = h.a.f89c;
            int i22 = 8;
            float f11 = 0.0f;
            if (z13) {
                i13 = i21;
            } else {
                int i23 = dVar3.f21l;
                int i24 = i23 * 2;
                h hVar7 = hVar6;
                h hVar8 = hVar7;
                boolean z14 = false;
                while (!z14) {
                    dVar3.f19i++;
                    h[] hVarArr = hVar7.o0;
                    e[] eVarArr3 = hVar7.R;
                    hVarArr[i23] = null;
                    hVar7.f73n0[i23] = null;
                    if (hVar7.f64i0 != i22) {
                        hVar7.j(i23);
                        eVarArr3[i24].e();
                        int i25 = i24 + 1;
                        eVarArr3[i25].e();
                        eVarArr3[i24].e();
                        eVarArr3[i25].e();
                        if (dVar3.f12b == null) {
                            dVar3.f12b = hVar7;
                        }
                        dVar3.f14d = hVar7;
                        h.a aVar2 = hVar7.U[i23];
                        if (aVar2 == aVar) {
                            int i26 = hVar7.f81t[i23];
                            i18 = i21;
                            if (i26 == 0 || i26 == 3 || i26 == 2) {
                                dVar3.j++;
                                float f12 = hVar7.f71m0[i23];
                                if (f12 > 0.0f) {
                                    f10 = f12;
                                    dVar3.f20k += f10;
                                } else {
                                    f10 = f12;
                                }
                                i19 = i23;
                                if (hVar7.f64i0 != 8 && aVar2 == aVar && (i26 == 0 || i26 == 3)) {
                                    if (f10 < 0.0f) {
                                        dVar3.f23n = true;
                                    } else {
                                        dVar3.f24o = true;
                                    }
                                    if (dVar3.f18h == null) {
                                        dVar3.f18h = new ArrayList<>();
                                    }
                                    dVar3.f18h.add(hVar7);
                                }
                                if (dVar3.f16f == null) {
                                    dVar3.f16f = hVar7;
                                }
                                h hVar9 = dVar3.f17g;
                                if (hVar9 != null) {
                                    hVar9.f73n0[i19] = hVar7;
                                }
                                dVar3.f17g = hVar7;
                            } else {
                                i19 = i23;
                            }
                            if (i19 == 0) {
                                if (hVar7.f79r == 0 && hVar7.u == 0) {
                                    int i27 = hVar7.f82v;
                                }
                            } else if (hVar7.f80s == 0 && hVar7.f84x == 0) {
                                int i28 = hVar7.f85y;
                            }
                        } else {
                            i18 = i21;
                            i19 = i23;
                        }
                    } else {
                        i18 = i21;
                        i19 = i23;
                    }
                    h hVar10 = hVar8;
                    if (hVar10 != hVar7) {
                        hVar10.o0[i19] = hVar7;
                    }
                    e eVar7 = eVarArr3[i24 + 1].f32f;
                    if (eVar7 != null) {
                        hVar5 = eVar7.f30d;
                        e eVar8 = hVar5.R[i24].f32f;
                        if (eVar8 == null || eVar8.f30d != hVar7) {
                            hVar5 = null;
                        }
                    } else {
                        hVar5 = null;
                    }
                    if (hVar5 == null) {
                        hVar5 = hVar7;
                        z14 = true;
                    }
                    hVar8 = hVar7;
                    i23 = i19;
                    i22 = 8;
                    hVar7 = hVar5;
                    i21 = i18;
                }
                i13 = i21;
                int i29 = i23;
                h hVar11 = dVar3.f12b;
                if (hVar11 != null) {
                    hVar11.R[i24].e();
                }
                h hVar12 = dVar3.f14d;
                if (hVar12 != null) {
                    hVar12.R[i24 + 1].e();
                }
                dVar3.f13c = hVar7;
                if (i29 == 0 && dVar3.f22m) {
                    dVar3.f15e = hVar7;
                } else {
                    dVar3.f15e = hVar6;
                }
                dVar3.f25p = dVar3.f24o && dVar3.f23n;
            }
            dVar3.f26q = true;
            if (arrayList == null || arrayList.contains(hVar6)) {
                h hVar13 = dVar3.f13c;
                h hVar14 = dVar3.f12b;
                h hVar15 = dVar3.f14d;
                h hVar16 = dVar3.f15e;
                float f13 = dVar3.f20k;
                h.a[] aVarArr = iVar2.U;
                e[] eVarArr4 = eVarArr2;
                e[] eVarArr5 = iVar2.R;
                boolean z15 = aVarArr[i10] == h.a.f88b;
                if (i10 == 0) {
                    int i30 = hVar16.f67k0;
                    boolean z16 = i30 == 0;
                    z11 = i30 == 1;
                    z12 = i30 == 2;
                    z10 = z16;
                } else {
                    int i31 = hVar16.f69l0;
                    z10 = i31 == 0;
                    z11 = i31 == 1;
                    z12 = i31 == 2;
                }
                boolean z17 = z11;
                boolean z18 = false;
                while (!z18) {
                    e[] eVarArr6 = hVar6.R;
                    h.a[] aVarArr2 = hVar6.U;
                    e eVar9 = eVarArr6[i12];
                    int i32 = z12 ? 1 : 4;
                    int iE = eVar9.e();
                    boolean z19 = z12;
                    boolean z20 = aVarArr2[i10] == aVar && hVar6.f81t[i10] == 0;
                    e eVar10 = eVar9.f32f;
                    if (eVar10 != null && hVar6 != hVar6) {
                        iE = eVar10.e() + iE;
                    }
                    int i33 = iE;
                    if (z19 && hVar6 != hVar6 && hVar6 != hVar14) {
                        i32 = 8;
                    }
                    h hVar17 = hVar6;
                    e eVar11 = eVar9.f32f;
                    if (eVar11 != null) {
                        if (hVar6 == hVar14) {
                            dVar.f(eVar9.f35i, eVar11.f35i, i33, 6);
                        } else {
                            dVar.f(eVar9.f35i, eVar11.f35i, i33, 8);
                        }
                        if (z20 && !z19) {
                            i32 = 5;
                        }
                        dVar.e(eVar9.f35i, eVar9.f32f.f35i, i33, (hVar6 == hVar14 && z19 && hVar6.T[i10]) ? 5 : i32);
                    } else {
                        i20 = i20;
                    }
                    if (z15) {
                        if (hVar6.f64i0 == 8 || aVarArr2[i10] != aVar) {
                            i17 = 0;
                        } else {
                            i17 = 0;
                            dVar.f(eVarArr6[i12 + 1].f35i, eVarArr6[i12].f35i, 0, 5);
                        }
                        dVar.f(eVarArr6[i12].f35i, eVarArr5[i12].f35i, i17, 8);
                    }
                    e eVar12 = eVarArr6[i12 + 1].f32f;
                    if (eVar12 != null) {
                        hVar4 = eVar12.f30d;
                        e eVar13 = hVar4.R[i12].f32f;
                        if (eVar13 == null || eVar13.f30d != hVar6) {
                            hVar4 = null;
                        }
                    } else {
                        hVar4 = null;
                    }
                    if (hVar4 != null) {
                        hVar6 = hVar4;
                    } else {
                        z18 = true;
                    }
                    hVar6 = hVar17;
                    z12 = z19;
                    i20 = i20;
                }
                boolean z21 = z12;
                i14 = i20;
                if (hVar15 != null) {
                    int i34 = i12 + 1;
                    if (hVar13.R[i34].f32f != null) {
                        e eVar14 = hVar15.R[i34];
                        if (hVar15.U[i10] == aVar && hVar15.f81t[i10] == 0 && !z21) {
                            e eVar15 = eVar14.f32f;
                            if (eVar15.f30d == iVar2) {
                                dVar.e(eVar14.f35i, eVar15.f35i, -eVar14.e(), 5);
                            } else if (z21) {
                                eVar6 = eVar14.f32f;
                                if (eVar6.f30d == iVar2) {
                                    dVar.e(eVar14.f35i, eVar6.f35i, -eVar14.e(), 4);
                                }
                            }
                        } else if (z21) {
                            eVar6 = eVar14.f32f;
                            if (eVar6.f30d == iVar2) {
                                dVar.e(eVar14.f35i, eVar6.f35i, -eVar14.e(), 4);
                            }
                        }
                        dVar.g(eVar14.f35i, hVar13.R[i34].f32f.f35i, -eVar14.e(), 6);
                    }
                }
                if (z15) {
                    int i35 = i12 + 1;
                    y.f fVar10 = eVarArr5[i35].f35i;
                    e eVar16 = hVar13.R[i35];
                    dVar.f(fVar10, eVar16.f35i, eVar16.e(), 8);
                }
                ArrayList<h> arrayList3 = dVar3.f18h;
                if (arrayList3 != null && (size = arrayList3.size()) > 1) {
                    float f14 = (!dVar3.f23n || dVar3.f25p) ? f13 : dVar3.j;
                    h hVar18 = null;
                    int i36 = 0;
                    float f15 = 0.0f;
                    while (i36 < size) {
                        h hVar19 = arrayList3.get(i36);
                        float[] fArr = hVar19.f71m0;
                        e[] eVarArr7 = hVar19.R;
                        f15 = fArr[i10];
                        if (f15 >= f11) {
                            arrayList2 = arrayList3;
                            if (f15 == f11) {
                                dVar.e(eVarArr7[i12 + 1].f35i, eVarArr7[i12].f35i, 0, 8);
                                size = size;
                                f14 = f14;
                            } else {
                                i36 = i36;
                                if (hVar18 != null) {
                                    e[] eVarArr8 = hVar18.R;
                                    fVar6 = eVarArr8[i12].f35i;
                                    int i37 = i12 + 1;
                                    fVar7 = eVarArr8[i37].f35i;
                                    fVar8 = eVarArr7[i12].f35i;
                                    fVar9 = eVarArr7[i37].f35i;
                                    bVarL = dVar.l();
                                    bVarL.f36935b = 0.0f;
                                    f11 = 0.0f;
                                    if (f14 != 0.0f || f15 == f15) {
                                        bVarL.f36937d.j(fVar6, 1.0f);
                                        bVarL.f36937d.j(fVar7, -1.0f);
                                        bVarL.f36937d.j(fVar9, 1.0f);
                                        bVarL.f36937d.j(fVar8, -1.0f);
                                    } else if (f15 == 0.0f) {
                                        bVarL.f36937d.j(fVar6, 1.0f);
                                        bVarL.f36937d.j(fVar7, -1.0f);
                                    } else if (f15 == f11) {
                                        bVarL.f36937d.j(fVar8, 1.0f);
                                        bVarL.f36937d.j(fVar9, -1.0f);
                                    } else {
                                        float f16 = (f15 / f14) / (f15 / f14);
                                        bVarL.f36937d.j(fVar6, 1.0f);
                                        bVarL.f36937d.j(fVar7, -1.0f);
                                        bVarL.f36937d.j(fVar9, f16);
                                        bVarL.f36937d.j(fVar8, -f16);
                                    }
                                    dVar.c(bVarL);
                                } else {
                                    f14 = f14;
                                    f15 = f15;
                                }
                                hVar18 = hVar19;
                            }
                        } else {
                            if (dVar3.f25p) {
                                arrayList2 = arrayList3;
                                dVar.e(eVarArr7[i12 + 1].f35i, eVarArr7[i12].f35i, 0, 4);
                            } else {
                                f15 = 1.0f;
                                arrayList2 = arrayList3;
                                if (f15 == f11) {
                                    dVar.e(eVarArr7[i12 + 1].f35i, eVarArr7[i12].f35i, 0, 8);
                                } else {
                                    i36 = i36;
                                    if (hVar18 != null) {
                                        e[] eVarArr9 = hVar18.R;
                                        fVar6 = eVarArr9[i12].f35i;
                                        int i38 = i12 + 1;
                                        fVar7 = eVarArr9[i38].f35i;
                                        fVar8 = eVarArr7[i12].f35i;
                                        fVar9 = eVarArr7[i38].f35i;
                                        bVarL = dVar.l();
                                        bVarL.f36935b = 0.0f;
                                        f11 = 0.0f;
                                        if (f14 != 0.0f) {
                                            bVarL.f36937d.j(fVar6, 1.0f);
                                            bVarL.f36937d.j(fVar7, -1.0f);
                                            bVarL.f36937d.j(fVar9, 1.0f);
                                            bVarL.f36937d.j(fVar8, -1.0f);
                                        } else {
                                            bVarL.f36937d.j(fVar6, 1.0f);
                                            bVarL.f36937d.j(fVar7, -1.0f);
                                            bVarL.f36937d.j(fVar9, 1.0f);
                                            bVarL.f36937d.j(fVar8, -1.0f);
                                        }
                                        dVar.c(bVarL);
                                    } else {
                                        f14 = f14;
                                        f15 = f15;
                                    }
                                    hVar18 = hVar19;
                                }
                            }
                            size = size;
                            f14 = f14;
                        }
                        i36++;
                        size = size;
                        arrayList3 = arrayList2;
                        f14 = f14;
                    }
                }
                if (hVar14 == null || !(hVar14 == hVar15 || z21)) {
                    hVar = hVar15;
                    if (!z10 || hVar14 == null) {
                        int i39 = 8;
                        if (z17 && hVar14 != null) {
                            int i40 = dVar3.j;
                            boolean z22 = i40 > 0 && dVar3.f19i == i40;
                            h hVar20 = hVar14;
                            h hVar21 = hVar20;
                            while (hVar21 != null) {
                                e[] eVarArr10 = hVar21.R;
                                h hVar22 = hVar21.o0[i10];
                                while (hVar22 != null && hVar22.f64i0 == i39) {
                                    hVar22 = hVar22.o0[i10];
                                }
                                if (hVar21 == hVar14 || hVar21 == hVar || hVar22 == null) {
                                    hVar20 = hVar20;
                                } else {
                                    if (hVar22 == hVar) {
                                        hVar22 = null;
                                    }
                                    e eVar17 = eVarArr10[i12];
                                    y.f fVar11 = eVar17.f35i;
                                    int i41 = i12 + 1;
                                    y.f fVar12 = hVar20.R[i41].f35i;
                                    int iE2 = eVar17.e();
                                    int iE3 = eVarArr10[i41].e();
                                    if (hVar22 != null) {
                                        eVar = hVar22.R[i12];
                                        fVar2 = eVar.f35i;
                                        e eVar18 = eVar.f32f;
                                        fVar = eVar18 != null ? eVar18.f35i : null;
                                    } else {
                                        e eVar19 = hVar.R[i12];
                                        y.f fVar13 = eVar19 != null ? eVar19.f35i : null;
                                        fVar = eVarArr10[i41].f35i;
                                        eVar = eVar19;
                                        fVar2 = fVar13;
                                    }
                                    if (eVar != null) {
                                        iE3 += eVar.e();
                                    }
                                    int iE4 = iE2 + hVar20.R[i41].e();
                                    h hVar23 = hVar22;
                                    y.f fVar14 = fVar2;
                                    int i42 = z22 ? 8 : 4;
                                    if (fVar11 == null || fVar12 == null || fVar14 == null || fVar == null) {
                                        hVar2 = hVar23;
                                    } else {
                                        hVar2 = hVar23;
                                        dVar.b(fVar11, fVar12, iE4, 0.5f, fVar14, fVar, iE3, i42);
                                    }
                                    hVar22 = hVar2;
                                }
                                if (hVar21.f64i0 != 8) {
                                    hVar20 = hVar21;
                                }
                                hVar21 = hVar22;
                                hVar20 = hVar20;
                                i39 = 8;
                            }
                            dVar2 = dVar;
                            e eVar20 = hVar14.R[i12];
                            e eVar21 = eVarArr4[i12].f32f;
                            int i43 = i12 + 1;
                            e eVar22 = hVar.R[i43];
                            e eVar23 = hVar13.R[i43].f32f;
                            if (eVar21 != null) {
                                if (hVar14 != hVar) {
                                    dVar2.e(eVar20.f35i, eVar21.f35i, eVar20.e(), 5);
                                } else if (eVar23 != null) {
                                    dVar2.b(eVar20.f35i, eVar21.f35i, eVar20.e(), 0.5f, eVar22.f35i, eVar23.f35i, eVar22.e(), 5);
                                }
                            }
                            if (eVar23 != null && hVar14 != hVar) {
                                dVar2.e(eVar22.f35i, eVar23.f35i, -eVar22.e(), 5);
                            }
                        }
                        if ((z10 || z17) && hVar14 != null && hVar14 != hVar) {
                            eVarArr = hVar14.R;
                            e eVar24 = eVarArr[i12];
                            if (hVar == null) {
                                hVar = hVar14;
                            }
                            e[] eVarArr11 = hVar.R;
                            i16 = i12 + 1;
                            eVar3 = eVarArr11[i16];
                            eVar4 = eVar24.f32f;
                            if (eVar4 != null) {
                                fVar4 = eVar4.f35i;
                            } else {
                                fVar4 = null;
                            }
                            eVar5 = eVar3.f32f;
                            if (eVar5 != null) {
                                fVar5 = eVar5.f35i;
                            } else {
                                fVar5 = null;
                            }
                            if (hVar13 != hVar) {
                                e eVar25 = hVar13.R[i16].f32f;
                                fVar5 = eVar25 != null ? eVar25.f35i : null;
                            }
                            if (hVar14 == hVar) {
                                eVar3 = eVarArr[i16];
                            }
                            if (fVar4 == null && fVar5 != null) {
                                dVar2.b(eVar24.f35i, fVar4, eVar24.e(), 0.5f, fVar5, eVar3.f35i, eVarArr11[i16].e(), 5);
                            }
                        }
                    } else {
                        int i44 = dVar3.j;
                        boolean z23 = i44 > 0 && dVar3.f19i == i44;
                        h hVar24 = hVar14;
                        h hVar25 = hVar24;
                        while (hVar24 != null) {
                            e[] eVarArr12 = hVar24.R;
                            h hVar26 = hVar24.o0[i10];
                            while (hVar26 != null && hVar26.f64i0 == 8) {
                                hVar26 = hVar26.o0[i10];
                            }
                            if (hVar26 != null || hVar24 == hVar) {
                                e eVar26 = eVarArr12[i12];
                                y.f fVar15 = eVar26.f35i;
                                e eVar27 = eVar26.f32f;
                                y.f fVar16 = eVar27 != null ? eVar27.f35i : null;
                                if (hVar25 != hVar24) {
                                    fVar16 = hVar25.R[i12 + 1].f35i;
                                } else if (hVar24 == hVar14) {
                                    e eVar28 = eVarArr4[i12].f32f;
                                    fVar16 = eVar28 != null ? eVar28.f35i : null;
                                }
                                int iE5 = eVar26.e();
                                int i45 = i12 + 1;
                                int iE6 = eVarArr12[i45].e();
                                if (hVar26 != null) {
                                    eVar2 = hVar26.R[i12];
                                    fVar3 = eVar2.f35i;
                                } else {
                                    eVar2 = hVar13.R[i45].f32f;
                                    fVar3 = eVar2 != null ? eVar2.f35i : null;
                                }
                                y.f fVar17 = eVarArr12[i45].f35i;
                                if (eVar2 != null) {
                                    iE6 += eVar2.e();
                                }
                                int iE7 = hVar25.R[i45].e() + iE5;
                                if (fVar15 == null || fVar16 == null || fVar3 == null || fVar17 == null) {
                                    hVar3 = hVar26;
                                    i15 = 8;
                                } else {
                                    if (hVar24 == hVar14) {
                                        iE7 = hVar14.R[i12].e();
                                    }
                                    if (hVar24 == hVar) {
                                        iE6 = hVar.R[i45].e();
                                    }
                                    hVar3 = hVar26;
                                    i15 = 8;
                                    dVar.b(fVar15, fVar16, iE7, 0.5f, fVar3, fVar17, iE6, z23 ? 8 : 5);
                                }
                            } else {
                                hVar3 = hVar26;
                                i15 = 8;
                            }
                            if (hVar24.f64i0 != i15) {
                                hVar25 = hVar24;
                            }
                            hVar24 = hVar3;
                            hVar25 = hVar25;
                            eVarArr4 = eVarArr4;
                        }
                    }
                } else {
                    e eVar29 = eVarArr4[i12];
                    int i46 = i12 + 1;
                    e eVar30 = hVar13.R[i46];
                    e eVar31 = eVar29.f32f;
                    y.f fVar18 = eVar31 != null ? eVar31.f35i : null;
                    e eVar32 = eVar30.f32f;
                    y.f fVar19 = eVar32 != null ? eVar32.f35i : null;
                    e eVar33 = hVar14.R[i12];
                    if (hVar15 != null) {
                        eVar30 = hVar15.R[i46];
                    }
                    if (fVar18 == null || fVar19 == null) {
                        hVar = hVar15;
                    } else {
                        float f17 = i10 == 0 ? hVar16.f58f0 : hVar16.f60g0;
                        int iE8 = eVar33.e();
                        int iE9 = eVar30.e();
                        y.f fVar20 = eVar33.f35i;
                        y.f fVar21 = eVar30.f35i;
                        y.f fVar22 = fVar18;
                        hVar = hVar15;
                        dVar.b(fVar20, fVar22, iE8, f17, fVar19, fVar21, iE9, 7);
                    }
                }
                dVar2 = dVar;
                if (z10) {
                    eVarArr = hVar14.R;
                    e eVar210 = eVarArr[i12];
                    if (hVar == null) {
                        hVar = hVar14;
                    }
                    e[] eVarArr13 = hVar.R;
                    i16 = i12 + 1;
                    eVar3 = eVarArr13[i16];
                    eVar4 = eVar210.f32f;
                    if (eVar4 != null) {
                        fVar4 = eVar4.f35i;
                    } else {
                        fVar4 = null;
                    }
                    eVar5 = eVar3.f32f;
                    if (eVar5 != null) {
                        fVar5 = eVar5.f35i;
                    } else {
                        fVar5 = null;
                    }
                    if (hVar13 != hVar) {
                        e eVar211 = hVar13.R[i16].f32f;
                        fVar5 = eVar211 != null ? eVar211.f35i : null;
                    }
                    if (hVar14 == hVar) {
                        eVar3 = eVarArr[i16];
                    }
                    if (fVar4 == null) {
                    }
                } else {
                    eVarArr = hVar14.R;
                    e eVar212 = eVarArr[i12];
                    if (hVar == null) {
                        hVar = hVar14;
                    }
                    e[] eVarArr14 = hVar.R;
                    i16 = i12 + 1;
                    eVar3 = eVarArr14[i16];
                    eVar4 = eVar212.f32f;
                    if (eVar4 != null) {
                        fVar4 = eVar4.f35i;
                    } else {
                        fVar4 = null;
                    }
                    eVar5 = eVar3.f32f;
                    if (eVar5 != null) {
                        fVar5 = eVar5.f35i;
                    } else {
                        fVar5 = null;
                    }
                    if (hVar13 != hVar) {
                        e eVar213 = hVar13.R[i16].f32f;
                        fVar5 = eVar213 != null ? eVar213.f35i : null;
                    }
                    if (hVar14 == hVar) {
                        eVar3 = eVarArr[i16];
                    }
                    if (fVar4 == null) {
                    }
                }
            } else {
                i14 = i20;
            }
            i21 = i13 + 1;
            iVar2 = iVar;
            i20 = i14;
        }
    }
}
