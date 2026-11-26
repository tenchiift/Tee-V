package we;

import cd.q0;
import org.videolan.libvlc.MediaPlayer;

/* JADX INFO: loaded from: classes.dex */
public final class e extends c {
    public final f[] B;
    public int C;
    public int D;
    public ve.f E;
    public final int[] F;
    public final g G;

    public e(xe.b bVar, int i10, int i11, int i12, int i13, int i14, int i15, int i16, qe.a aVar) {
        ve.e bVar2;
        int iMax = Math.max(i13, 4096);
        if (i15 == 4) {
            bVar2 = new ve.b(i12, iMax, 4096, i14, i16, aVar);
        } else {
            if (i15 != 20) {
                throw new IllegalArgumentException();
            }
            bVar2 = new ve.a(i12, iMax, 4096, i14, i16, aVar);
        }
        super(bVar, bVar2, i10, i11, i12, i14);
        this.B = new f[4096];
        this.C = 0;
        this.D = 0;
        this.F = new int[4];
        this.G = new g();
        for (int i17 = 0; i17 < 4096; i17++) {
            this.B[i17] = new f();
        }
    }

    @Override // we.c, we.a
    public final void a() {
        this.C = 0;
        this.D = 0;
        super.a();
    }

    /* JADX WARN: Code duplicated, block: B:173:0x044d  */
    /* JADX WARN: Code duplicated, block: B:174:0x0453  */
    /* JADX WARN: Code duplicated, block: B:176:0x0456  */
    /* JADX WARN: Code duplicated, block: B:184:0x048f  */
    /* JADX WARN: Code duplicated, block: B:185:0x0496  */
    /* JADX WARN: Code duplicated, block: B:188:0x049d A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:193:0x04c0  */
    /* JADX WARN: Code duplicated, block: B:196:0x04e4 A[LOOP:18: B:194:0x04e0->B:196:0x04e4, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:199:0x04f5  */
    /* JADX WARN: Code duplicated, block: B:202:0x0507  */
    /* JADX WARN: Code duplicated, block: B:205:0x0510  */
    /* JADX WARN: Code duplicated, block: B:207:0x0525  */
    /* JADX WARN: Code duplicated, block: B:208:0x052b A[LOOP:20: B:208:0x052b->B:210:0x0533, LOOP_START] */
    /* JADX WARN: Code duplicated, block: B:210:0x0533 A[LOOP:20: B:208:0x052b->B:210:0x0533, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:214:0x054a  */
    /* JADX WARN: Code duplicated, block: B:216:0x0561  */
    /* JADX WARN: Code duplicated, block: B:220:0x0575  */
    /* JADX WARN: Code duplicated, block: B:224:0x0582 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:225:0x0584  */
    /* JADX WARN: Code duplicated, block: B:228:0x059e  */
    /* JADX WARN: Code duplicated, block: B:231:0x05e8 A[LOOP:22: B:229:0x05e4->B:231:0x05e8, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:234:0x05f9  */
    /* JADX WARN: Code duplicated, block: B:238:0x061e  */
    /* JADX WARN: Code duplicated, block: B:240:0x0626  */
    /* JADX WARN: Code duplicated, block: B:243:0x0633 A[LOOP:23: B:241:0x0629->B:243:0x0633, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:248:0x0650 A[LOOP:24: B:248:0x0650->B:250:0x0661, LOOP_START] */
    /* JADX WARN: Code duplicated, block: B:250:0x0661 A[LOOP:24: B:248:0x0650->B:250:0x0661, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:254:0x0686 A[LOOP:25: B:252:0x067e->B:254:0x0686, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:257:0x069d  */
    /* JADX WARN: Code duplicated, block: B:260:0x06aa  */
    /* JADX WARN: Code duplicated, block: B:261:0x06b2  */
    /* JADX WARN: Code duplicated, block: B:263:0x06bb A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:264:0x06bd  */
    /* JADX WARN: Code duplicated, block: B:267:0x06ce  */
    /* JADX WARN: Code duplicated, block: B:270:0x070f A[LOOP:27: B:268:0x070b->B:270:0x070f, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:273:0x0722  */
    /* JADX WARN: Code duplicated, block: B:276:0x073f  */
    /* JADX WARN: Code duplicated, block: B:281:0x0751  */
    /* JADX WARN: Code duplicated, block: B:324:0x04ef A[EDGE_INSN: B:324:0x04ef->B:197:0x04ef BREAK  A[LOOP:18: B:194:0x04e0->B:196:0x04e4], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:328:0x060d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:329:0x060d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:330:0x060d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:331:0x053e A[EDGE_INSN: B:331:0x053e->B:211:0x053e BREAK  A[LOOP:20: B:208:0x052b->B:210:0x0533], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:334:0x0564 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:335:0x05f3 A[EDGE_INSN: B:335:0x05f3->B:232:0x05f3 BREAK  A[LOOP:22: B:229:0x05e4->B:231:0x05e8], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:336:0x0638 A[EDGE_INSN: B:336:0x0638->B:244:0x0638 BREAK  A[LOOP:23: B:241:0x0629->B:243:0x0633], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:337:0x066e A[EDGE_INSN: B:337:0x066e->B:251:0x066e BREAK  A[LOOP:24: B:248:0x0650->B:250:0x0661], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:340:0x074b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:341:0x071a A[EDGE_INSN: B:341:0x071a->B:271:0x071a BREAK  A[LOOP:27: B:268:0x070b->B:270:0x070f], SYNTHETIC] */
    @Override // we.c
    public final int j() {
        int[] iArr;
        int[] iArr2;
        int i10;
        short[] sArr;
        short[][] sArr2;
        int i11;
        int i12;
        int i13;
        int i14;
        int i15;
        int iU;
        int iU2;
        int iB;
        int iB2;
        int iB3;
        int i16;
        f fVar;
        int i17;
        boolean z10;
        boolean z11;
        int i18;
        g gVar;
        int i19;
        short[][] sArr3;
        int iMin;
        int i20;
        int i21;
        ve.f fVar2;
        int i22;
        ve.f fVar3;
        int i23;
        int i24;
        ve.f fVar4;
        int iU3;
        int i25;
        int i26;
        int iH;
        int i27;
        f fVar5;
        int i28;
        int iE;
        int iF;
        int i29;
        int i30;
        f fVar6;
        ve.f fVar7;
        int[] iArr3;
        int i31;
        int iE2;
        int i32;
        int i33;
        int iG;
        int i34;
        int i35;
        short[][] sArr4;
        int i36;
        int i37;
        int iE3;
        int iF2;
        int i38;
        int i39;
        f fVar8;
        int i40;
        int i41;
        f fVar9;
        int iE4;
        int iF3;
        int i42;
        int i43;
        f fVar10;
        int i44;
        f fVar11;
        int iU4;
        int i45;
        f fVar12;
        int[][] iArr4;
        int i46;
        int[][] iArr5;
        int[][] iArr6;
        int i47;
        int i48;
        int i49 = this.C;
        int i50 = this.D;
        f[] fVarArr = this.B;
        if (i49 < i50) {
            int i51 = fVarArr[i49].f36380d;
            int i52 = i51 - i49;
            this.C = i51;
            this.f36369y = fVarArr[i51].f36381e;
            return i52;
        }
        this.C = 0;
        this.D = 0;
        this.f36369y = -1;
        if (this.f36370z == -1) {
            this.E = i();
        }
        ve.e eVar = this.f36359n;
        int i53 = eVar.j;
        byte[] bArr = eVar.f35496e;
        int iMin2 = Math.min(i53 - eVar.f35498g, MediaPlayer.Event.LengthChanged);
        if (iMin2 >= 2) {
            int i54 = 0;
            int i55 = 0;
            while (true) {
                iArr = this.f36332b;
                iArr2 = this.F;
                if (i54 >= 4) {
                    break;
                }
                int iE5 = q0.e(bArr, eVar.f35498g, iArr[i54] + 1, 0, iMin2);
                iArr2[i54] = iE5;
                if (iE5 < 2) {
                    iArr2[i54] = 0;
                } else if (iE5 > iArr2[i55]) {
                    i55 = i54;
                }
                i54++;
            }
            int i56 = iArr2[i55];
            int i57 = this.f36363r;
            if (i56 >= i57) {
                this.f36369y = i55;
                k(i56 - 1);
                return iArr2[i55];
            }
            ve.f fVar13 = this.E;
            int i58 = fVar13.f35504c;
            if (i58 > 0) {
                int i59 = i58 - 1;
                i10 = fVar13.f35502a[i59];
                int i60 = fVar13.f35503b[i59];
                if (i10 >= i57) {
                    this.f36369y = i60 + 4;
                    k(i10 - 1);
                    return i10;
                }
            } else {
                i10 = 0;
            }
            int iB4 = eVar.b(0);
            int iB5 = eVar.b(iArr[0] + 1);
            if (i10 >= 2 || iB4 == iB5 || iArr2[i55] >= 2) {
                int i61 = eVar.f35498g;
                int i62 = this.f36331a;
                int i63 = i61 & i62;
                int iB6 = eVar.b(1);
                c.b bVar = this.f36360o;
                g gVar2 = this.f36333c;
                fVarArr[1].a(bVar.b(iB4, iB5, iB6, i61, gVar2), 0, -1);
                int i64 = gVar2.f36386a;
                short[][] sArr5 = this.f36334d;
                int iU5 = xe.b.u(sArr5[i64][i63], 1);
                int i65 = gVar2.f36386a;
                short[] sArr6 = this.f36335e;
                int iU6 = xe.b.u(sArr6[i65], 1) + iU5;
                short[][] sArr7 = this.f36339i;
                short[] sArr8 = this.f36336f;
                if (iB5 == iB4) {
                    sArr = sArr8;
                    int iU7 = xe.b.u(sArr7[gVar2.f36386a][i63], 0) + xe.b.u(sArr8[gVar2.f36386a], 0) + iU6;
                    i11 = 1;
                    f fVar14 = fVarArr[1];
                    sArr2 = sArr5;
                    if (iU7 < fVar14.f36379c) {
                        fVar14.a(iU7, 0, 0);
                    }
                } else {
                    sArr = sArr8;
                    sArr2 = sArr5;
                    i11 = 1;
                }
                int iMax = Math.max(i10, iArr2[i55]);
                this.D = iMax;
                if (iMax < 2) {
                    this.f36369y = fVarArr[i11].f36381e;
                    return i11;
                }
                if (this.f36364s <= 0) {
                    this.f36364s = 128;
                    int i66 = 0;
                    while (true) {
                        iArr5 = this.f36367w;
                        iArr6 = this.f36366v;
                        if (i66 >= 4) {
                            break;
                        }
                        int i67 = 0;
                        while (true) {
                            i48 = this.u;
                            if (i67 >= i48) {
                                break;
                            }
                            int i68 = i66;
                            iArr6[i66][i67] = xe.b.v(this.j[i68], i67);
                            i67++;
                            i66 = i68;
                        }
                        int i69 = i66;
                        int i70 = 14;
                        while (i70 < i48) {
                            int[] iArr7 = iArr6[i69];
                            int i71 = iArr7[i70];
                            int[] iArr8 = xe.b.f36844g;
                            int i72 = i70;
                            iArr7[i72] = i71 + (((i70 >>> 1) - 5) << 4);
                            i70 = i72 + 1;
                        }
                        for (int i73 = 0; i73 < 4; i73++) {
                            iArr5[i69][i73] = iArr6[i69][i73];
                        }
                        i66 = i69 + 1;
                    }
                    int i74 = 4;
                    int i75 = 4;
                    while (i74 < 14) {
                        int i76 = ((i74 & 1) | 2) << ((i74 >>> 1) - 1);
                        int i77 = i74 - 4;
                        short[][] sArr9 = this.f36340k;
                        int i78 = i74;
                        int length = sArr9[i77].length;
                        int[][] iArr9 = iArr5;
                        int i79 = 0;
                        while (i79 < length) {
                            int i80 = length;
                            short[] sArr10 = sArr9[i77];
                            int i81 = i79;
                            int length2 = (i75 - i76) | sArr10.length;
                            int iU8 = 0;
                            int i82 = 1;
                            while (true) {
                                short[] sArr11 = sArr10;
                                int i83 = length2 & 1;
                                length2 >>>= 1;
                                i47 = i75;
                                iU8 = xe.b.u(sArr11[i82], i83) + iU8;
                                i82 = (i82 << 1) | i83;
                                if (length2 == 1) {
                                    break;
                                }
                                sArr10 = sArr11;
                                i75 = i47;
                            }
                            for (int i84 = 0; i84 < 4; i84++) {
                                iArr9[i84][i47] = iArr6[i84][i78] + iU8;
                            }
                            i75 = i47 + 1;
                            i79 = i81 + 1;
                            length = i80;
                        }
                        i74 = i78 + 1;
                        iArr5 = iArr9;
                    }
                }
                if (this.f36365t <= 0) {
                    this.f36365t = 16;
                    int i85 = 0;
                    for (int i86 = 16; i85 < i86; i86 = 16) {
                        short[] sArr12 = this.f36341l;
                        int length3 = sArr12.length | i85;
                        int iU9 = 0;
                        int i87 = 1;
                        while (true) {
                            int i88 = length3 & 1;
                            i46 = i85;
                            length3 >>>= 1;
                            iU9 += xe.b.u(sArr12[i87], i88);
                            i87 = (i87 << 1) | i88;
                            if (length3 == 1) {
                                break;
                            }
                            i85 = i46;
                        }
                        this.f36368x[i46] = iU9;
                        i85 = i46 + 1;
                    }
                }
                this.f36361p.c();
                c.a aVar = this.f36362q;
                aVar.c();
                int[][] iArr10 = aVar.f36372f;
                f fVar15 = fVarArr[0];
                fVar15.f36377a.f36386a = gVar2.f36386a;
                System.arraycopy(iArr, 0, fVar15.f36378b, 0, 4);
                int i89 = this.D;
                while (true) {
                    i12 = 2;
                    if (i89 < 2) {
                        break;
                    }
                    fVarArr[i89].f36379c = 1073741824;
                    i89--;
                }
                int i90 = 0;
                for (int i91 = 4; i90 < i91; i91 = 4) {
                    int i92 = iArr2[i90];
                    if (i92 < i12) {
                        iArr4 = iArr10;
                    } else {
                        int iG2 = g(iU6, i90, gVar2, i63);
                        while (true) {
                            int i93 = iArr10[i63][i92 - 2] + iG2;
                            f fVar16 = fVarArr[i92];
                            iArr4 = iArr10;
                            if (i93 < fVar16.f36379c) {
                                fVar16.a(i93, 0, i90);
                            }
                            i92--;
                            if (i92 < 2) {
                                break;
                            }
                            iArr10 = iArr4;
                        }
                    }
                    i90++;
                    iArr10 = iArr4;
                    i12 = 2;
                }
                int[][] iArr11 = iArr10;
                int iMax2 = Math.max(iArr2[0] + 1, 2);
                if (iMax2 <= i10) {
                    int iU10 = xe.b.u(sArr6[gVar2.f36386a], 0) + iU5;
                    int i94 = 0;
                    while (iMax2 > this.E.f35502a[i94]) {
                        i94++;
                    }
                    while (true) {
                        int i95 = this.E.f35503b[i94];
                        int iH2 = h(iU10, i95, iMax2, i63);
                        f fVar17 = fVarArr[iMax2];
                        if (iH2 < fVar17.f36379c) {
                            fVar17.a(iH2, 0, i95 + 4);
                        }
                        ve.f fVar18 = this.E;
                        if (iMax2 == fVar18.f35502a[i94] && (i94 = i94 + 1) == fVar18.f35504c) {
                            break;
                        }
                        iMax2++;
                    }
                }
                int iMin3 = Math.min(eVar.j - eVar.f35498g, 4095);
                int i96 = i61;
                while (true) {
                    int i97 = this.C + 1;
                    this.C = i97;
                    if (i97 >= this.D) {
                        break;
                    }
                    ve.f fVarI = i();
                    this.E = fVarI;
                    int i98 = fVarI.f35504c;
                    if (i98 > 0 && fVarI.f35502a[i98 - 1] >= i57) {
                        break;
                    }
                    int i99 = iMin3 - 1;
                    int i100 = i96 + 1;
                    int i101 = i100 & i62;
                    f fVar19 = fVarArr[this.C];
                    int i102 = fVar19.f36380d;
                    g gVar3 = fVar19.f36377a;
                    if (fVar19.f36382f) {
                        i102--;
                        if (fVar19.f36383g) {
                            gVar3.f36386a = fVarArr[fVar19.f36384h].f36377a.f36386a;
                            if (fVar19.f36385i < 4) {
                                gVar3.c();
                            } else {
                                gVar3.d();
                            }
                        } else {
                            gVar3.f36386a = fVarArr[i102].f36377a.f36386a;
                        }
                        fVarArr[this.C].f36377a.b();
                    } else {
                        gVar3.f36386a = fVarArr[i102].f36377a.f36386a;
                    }
                    int i103 = this.C;
                    if (i102 == i103 - 1) {
                        f fVar20 = fVarArr[i103];
                        int i104 = fVar20.f36381e;
                        g gVar4 = fVar20.f36377a;
                        if (i104 == 0) {
                            gVar4.f36386a = gVar4.f36386a < 7 ? 9 : 11;
                        } else {
                            gVar4.b();
                        }
                        System.arraycopy(fVarArr[i102].f36378b, 0, fVarArr[this.C].f36378b, 0, 4);
                    } else {
                        f fVar21 = fVarArr[i103];
                        boolean z12 = fVar21.f36382f;
                        g gVar5 = fVar21.f36377a;
                        if (z12 && fVar21.f36383g) {
                            i102 = fVar21.f36384h;
                            i13 = fVar21.f36385i;
                            gVar5.c();
                            i14 = 4;
                        } else {
                            i13 = fVar21.f36381e;
                            i14 = 4;
                            if (i13 < 4) {
                                gVar5.c();
                            } else {
                                gVar5.d();
                            }
                        }
                        if (i13 < i14) {
                            fVarArr[this.C].f36378b[0] = fVarArr[i102].f36378b[i13];
                            int i105 = 1;
                            while (i105 <= i13) {
                                fVarArr[this.C].f36378b[i105] = fVarArr[i102].f36378b[i105 - 1];
                                i105++;
                            }
                            while (i105 < 4) {
                                fVarArr[this.C].f36378b[i105] = fVarArr[i102].f36378b[i105];
                                i105++;
                            }
                        } else {
                            int[] iArr12 = fVarArr[this.C].f36378b;
                            iArr12[0] = i13 - 4;
                            i15 = 1;
                            System.arraycopy(fVarArr[i102].f36378b, 0, iArr12, 1, 3);
                        }
                        f fVar22 = fVarArr[this.C];
                        iU = xe.b.u(sArr2[fVar22.f36377a.f36386a][i101], i15) + fVar22.f36379c;
                        iU2 = xe.b.u(sArr6[fVarArr[this.C].f36377a.f36386a], i15) + iU;
                        iB = eVar.b(0);
                        iB2 = eVar.b(fVarArr[this.C].f36378b[0] + i15);
                        iB3 = fVarArr[this.C].f36379c + this.f36360o.b(iB, iB2, eVar.b(i15), i100, fVarArr[this.C].f36377a);
                        i16 = this.C;
                        fVar = fVarArr[i16 + 1];
                        i17 = iMin3;
                        if (iB3 < fVar.f36379c) {
                            fVar.a(iB3, i16, -1);
                            z10 = true;
                        } else {
                            z10 = false;
                        }
                        if (iB2 == iB) {
                            i44 = this.C;
                            fVar11 = fVarArr[i44 + 1];
                            z11 = z10;
                            if (fVar11.f36380d != i44 || fVar11.f36381e != 0) {
                                g gVar6 = fVarArr[i44].f36377a;
                                iU4 = xe.b.u(sArr7[gVar6.f36386a][i101], 0) + xe.b.u(sArr[gVar6.f36386a], 0) + iU2;
                                i45 = this.C;
                                fVar12 = fVarArr[i45 + 1];
                                i18 = iU;
                                if (iU4 <= fVar12.f36379c) {
                                    fVar12.a(iU4, i45, 0);
                                    z11 = true;
                                }
                            }
                            gVar = this.G;
                            if (!z11 && iB2 != iB && i99 > 2) {
                                iE4 = q0.e(bArr, eVar.f35498g + 1, fVarArr[this.C].f36378b[0] + 1, 0, Math.min(i57, i17 - 2));
                                if (iE4 >= 2) {
                                    g gVar7 = fVarArr[this.C].f36377a;
                                    gVar.getClass();
                                    gVar.f36386a = gVar7.f36386a;
                                    gVar.b();
                                    iF3 = f(iE4, gVar, (i96 + 2) & i62) + iB3;
                                    i42 = this.C + 1 + iE4;
                                    while (true) {
                                        i43 = this.D;
                                        if (i43 < i42) {
                                            break;
                                        }
                                        int i106 = i43 + 1;
                                        this.D = i106;
                                        fVarArr[i106].f36379c = 1073741824;
                                    }
                                    fVar10 = fVarArr[i42];
                                    if (iF3 < fVar10.f36379c) {
                                        int i107 = this.C;
                                        fVar10.f36379c = iF3;
                                        fVar10.f36380d = i107 + 1;
                                        fVar10.f36381e = 0;
                                        fVar10.f36382f = true;
                                        fVar10.f36383g = false;
                                    }
                                }
                            }
                            i19 = 2;
                            if (i99 >= 2) {
                                iMin = Math.min(i99, i57);
                                i20 = 2;
                                i21 = 0;
                                while (i21 < 4) {
                                    iE2 = q0.e(bArr, eVar.f35498g, fVarArr[this.C].f36378b[i21] + 1, 0, iMin);
                                    if (iE2 < i19) {
                                        sArr4 = sArr7;
                                        i36 = iU2;
                                    } else {
                                        while (true) {
                                            i32 = this.D;
                                            i33 = this.C;
                                            if (i32 < i33 + iE2) {
                                                break;
                                            }
                                            int i108 = i32 + 1;
                                            this.D = i108;
                                            fVarArr[i108].f36379c = 1073741824;
                                        }
                                        iG = g(iU2, i21, fVarArr[i33].f36377a, i101);
                                        i34 = iE2;
                                        while (i34 >= 2) {
                                            i40 = iArr11[i101][i34 - 2] + iG;
                                            int i109 = iG;
                                            i41 = this.C;
                                            short[][] sArr13 = sArr7;
                                            fVar9 = fVarArr[i41 + i34];
                                            int i110 = iU2;
                                            if (i40 < fVar9.f36379c) {
                                                fVar9.a(i40, i41, i21);
                                            }
                                            i34--;
                                            iG = i109;
                                            iU2 = i110;
                                            sArr7 = sArr13;
                                        }
                                        i35 = iG;
                                        sArr4 = sArr7;
                                        i36 = iU2;
                                        if (i21 == 0) {
                                            i20 = iE2 + 1;
                                        }
                                        i37 = (i99 - iE2) - 1;
                                        if (i37 >= 2) {
                                            if (i37 > i57) {
                                                i37 = i57;
                                            }
                                            iE3 = q0.e(bArr, eVar.f35498g + iE2 + 1, fVarArr[this.C].f36378b[i21] + 1, 0, i37);
                                            if (iE3 >= 2) {
                                                int i111 = iArr11[i101][iE2 - 2] + i35;
                                                g gVar8 = fVarArr[this.C].f36377a;
                                                gVar.getClass();
                                                gVar.f36386a = gVar8.f36386a;
                                                gVar.c();
                                                int i112 = i100 + iE2;
                                                int iB7 = i111 + this.f36360o.b(eVar.c(iE2, 0), eVar.b(0), eVar.c(iE2, 1), i112, this.G);
                                                gVar.b();
                                                iF2 = f(iE3, gVar, (i112 + 1) & i62) + iB7;
                                                i38 = this.C + iE2 + 1 + iE3;
                                                while (true) {
                                                    i39 = this.D;
                                                    if (i39 < i38) {
                                                        break;
                                                    }
                                                    int i113 = i39 + 1;
                                                    this.D = i113;
                                                    fVarArr[i113].f36379c = 1073741824;
                                                }
                                                fVar8 = fVarArr[i38];
                                                if (iF2 < fVar8.f36379c) {
                                                    int i114 = this.C;
                                                    fVar8.f36379c = iF2;
                                                    fVar8.f36380d = iE2 + i114 + 1;
                                                    fVar8.f36381e = 0;
                                                    fVar8.f36382f = true;
                                                    fVar8.f36383g = true;
                                                    fVar8.f36384h = i114;
                                                    fVar8.f36385i = i21;
                                                }
                                            }
                                        }
                                    }
                                    i21++;
                                    iU2 = i36;
                                    sArr7 = sArr4;
                                    i19 = 2;
                                }
                                sArr3 = sArr7;
                                fVar2 = this.E;
                                i22 = fVar2.f35504c;
                                if (i22 > 0) {
                                    if (fVar2.f35502a[i22 - 1] > i99) {
                                        fVar2.f35504c = 0;
                                        while (true) {
                                            fVar7 = this.E;
                                            iArr3 = fVar7.f35502a;
                                            i31 = fVar7.f35504c;
                                            if (iArr3[i31] < i99) {
                                                break;
                                            }
                                            fVar7.f35504c = i31 + 1;
                                        }
                                        fVar7.f35504c = i31 + 1;
                                        iArr3[i31] = i99;
                                    }
                                    fVar3 = this.E;
                                    if (fVar3.f35502a[fVar3.f35504c - 1] < i20) {
                                        while (true) {
                                            i23 = this.D;
                                            i24 = this.C;
                                            fVar4 = this.E;
                                            if (i23 < fVar4.f35502a[fVar4.f35504c - 1] + i24) {
                                                break;
                                            }
                                            int i115 = i23 + 1;
                                            this.D = i115;
                                            fVarArr[i115].f36379c = 1073741824;
                                        }
                                        iU3 = xe.b.u(sArr6[fVarArr[i24].f36377a.f36386a], 0) + i18;
                                        i25 = 0;
                                        while (i20 > this.E.f35502a[i25]) {
                                            i25++;
                                        }
                                        while (true) {
                                            i26 = this.E.f35503b[i25];
                                            iH = h(iU3, i26, i20, i101);
                                            i27 = this.C;
                                            fVar5 = fVarArr[i27 + i20];
                                            if (iH < fVar5.f36379c) {
                                                fVar5.a(iH, i27, i26 + 4);
                                            }
                                            if (i20 != this.E.f35502a[i25]) {
                                                i28 = (i99 - i20) - 1;
                                                if (i28 >= 2) {
                                                    if (i28 > i57) {
                                                        i28 = i57;
                                                    }
                                                    i99 = i99;
                                                    iE = q0.e(bArr, eVar.f35498g + i20 + 1, i26 + 1, 0, i28);
                                                    if (iE >= 2) {
                                                        g gVar9 = fVarArr[this.C].f36377a;
                                                        gVar.getClass();
                                                        gVar.f36386a = gVar9.f36386a;
                                                        gVar.d();
                                                        int i116 = i100 + i20;
                                                        int iB8 = iH + this.f36360o.b(eVar.c(i20, 0), eVar.b(0), eVar.c(i20, 1), i116, this.G);
                                                        gVar.b();
                                                        iF = f(iE, gVar, (i116 + 1) & i62) + iB8;
                                                        i29 = this.C + i20 + 1 + iE;
                                                        while (true) {
                                                            i30 = this.D;
                                                            if (i30 < i29) {
                                                                break;
                                                            }
                                                            int i117 = i30 + 1;
                                                            this.D = i117;
                                                            fVarArr[i117].f36379c = 1073741824;
                                                        }
                                                        fVar6 = fVarArr[i29];
                                                        if (iF < fVar6.f36379c) {
                                                            int i118 = this.C;
                                                            fVar6.f36379c = iF;
                                                            fVar6.f36380d = i118 + i20 + 1;
                                                            fVar6.f36381e = 0;
                                                            fVar6.f36382f = true;
                                                            fVar6.f36383g = true;
                                                            fVar6.f36384h = i118;
                                                            fVar6.f36385i = i26 + 4;
                                                        }
                                                        i25++;
                                                        if (i25 == this.E.f35504c) {
                                                            break;
                                                        }
                                                    }
                                                    i25++;
                                                    if (i25 == this.E.f35504c) {
                                                        break;
                                                    }
                                                } else {
                                                    i99 = i99;
                                                }
                                                i25++;
                                                if (i25 == this.E.f35504c) {
                                                    break;
                                                }
                                            } else {
                                                i99 = i99;
                                            }
                                            i20++;
                                            i99 = i99;
                                        }
                                    }
                                    iMin3 = i99;
                                    sArr7 = sArr3;
                                    i96 = i100;
                                }
                            } else {
                                sArr3 = sArr7;
                            }
                            iMin3 = i99;
                            sArr7 = sArr3;
                            i96 = i100;
                        } else {
                            z11 = z10;
                        }
                        i18 = iU;
                        gVar = this.G;
                        if (!z11) {
                            iE4 = q0.e(bArr, eVar.f35498g + 1, fVarArr[this.C].f36378b[0] + 1, 0, Math.min(i57, i17 - 2));
                            if (iE4 >= 2) {
                                g gVar10 = fVarArr[this.C].f36377a;
                                gVar.getClass();
                                gVar.f36386a = gVar10.f36386a;
                                gVar.b();
                                iF3 = f(iE4, gVar, (i96 + 2) & i62) + iB3;
                                i42 = this.C + 1 + iE4;
                                while (true) {
                                    i43 = this.D;
                                    if (i43 < i42) {
                                        break;
                                        break;
                                    }
                                    int i1010 = i43 + 1;
                                    this.D = i1010;
                                    fVarArr[i1010].f36379c = 1073741824;
                                }
                                fVar10 = fVarArr[i42];
                                if (iF3 < fVar10.f36379c) {
                                    int i1011 = this.C;
                                    fVar10.f36379c = iF3;
                                    fVar10.f36380d = i1011 + 1;
                                    fVar10.f36381e = 0;
                                    fVar10.f36382f = true;
                                    fVar10.f36383g = false;
                                }
                            }
                        }
                        i19 = 2;
                        if (i99 >= 2) {
                            iMin = Math.min(i99, i57);
                            i20 = 2;
                            i21 = 0;
                            while (i21 < 4) {
                                iE2 = q0.e(bArr, eVar.f35498g, fVarArr[this.C].f36378b[i21] + 1, 0, iMin);
                                if (iE2 < i19) {
                                    sArr4 = sArr7;
                                    i36 = iU2;
                                } else {
                                    while (true) {
                                        i32 = this.D;
                                        i33 = this.C;
                                        if (i32 < i33 + iE2) {
                                            break;
                                            break;
                                        }
                                        int i1012 = i32 + 1;
                                        this.D = i1012;
                                        fVarArr[i1012].f36379c = 1073741824;
                                    }
                                    iG = g(iU2, i21, fVarArr[i33].f36377a, i101);
                                    i34 = iE2;
                                    while (i34 >= 2) {
                                        i40 = iArr11[i101][i34 - 2] + iG;
                                        int i1013 = iG;
                                        i41 = this.C;
                                        short[][] sArr14 = sArr7;
                                        fVar9 = fVarArr[i41 + i34];
                                        int i119 = iU2;
                                        if (i40 < fVar9.f36379c) {
                                            fVar9.a(i40, i41, i21);
                                        }
                                        i34--;
                                        iG = i1013;
                                        iU2 = i119;
                                        sArr7 = sArr14;
                                    }
                                    i35 = iG;
                                    sArr4 = sArr7;
                                    i36 = iU2;
                                    if (i21 == 0) {
                                        i20 = iE2 + 1;
                                    }
                                    i37 = (i99 - iE2) - 1;
                                    if (i37 >= 2) {
                                        if (i37 > i57) {
                                            i37 = i57;
                                        }
                                        iE3 = q0.e(bArr, eVar.f35498g + iE2 + 1, fVarArr[this.C].f36378b[i21] + 1, 0, i37);
                                        if (iE3 >= 2) {
                                            int i1110 = iArr11[i101][iE2 - 2] + i35;
                                            g gVar11 = fVarArr[this.C].f36377a;
                                            gVar.getClass();
                                            gVar.f36386a = gVar11.f36386a;
                                            gVar.c();
                                            int i1111 = i100 + iE2;
                                            int iB9 = i1110 + this.f36360o.b(eVar.c(iE2, 0), eVar.b(0), eVar.c(iE2, 1), i1111, this.G);
                                            gVar.b();
                                            iF2 = f(iE3, gVar, (i1111 + 1) & i62) + iB9;
                                            i38 = this.C + iE2 + 1 + iE3;
                                            while (true) {
                                                i39 = this.D;
                                                if (i39 < i38) {
                                                    break;
                                                    break;
                                                }
                                                int i1112 = i39 + 1;
                                                this.D = i1112;
                                                fVarArr[i1112].f36379c = 1073741824;
                                            }
                                            fVar8 = fVarArr[i38];
                                            if (iF2 < fVar8.f36379c) {
                                                int i1113 = this.C;
                                                fVar8.f36379c = iF2;
                                                fVar8.f36380d = iE2 + i1113 + 1;
                                                fVar8.f36381e = 0;
                                                fVar8.f36382f = true;
                                                fVar8.f36383g = true;
                                                fVar8.f36384h = i1113;
                                                fVar8.f36385i = i21;
                                            }
                                        }
                                    }
                                }
                                i21++;
                                iU2 = i36;
                                sArr7 = sArr4;
                                i19 = 2;
                            }
                            sArr3 = sArr7;
                            fVar2 = this.E;
                            i22 = fVar2.f35504c;
                            if (i22 > 0) {
                                if (fVar2.f35502a[i22 - 1] > i99) {
                                    fVar2.f35504c = 0;
                                    while (true) {
                                        fVar7 = this.E;
                                        iArr3 = fVar7.f35502a;
                                        i31 = fVar7.f35504c;
                                        if (iArr3[i31] < i99) {
                                            break;
                                            break;
                                        }
                                        fVar7.f35504c = i31 + 1;
                                    }
                                    fVar7.f35504c = i31 + 1;
                                    iArr3[i31] = i99;
                                }
                                fVar3 = this.E;
                                if (fVar3.f35502a[fVar3.f35504c - 1] < i20) {
                                    while (true) {
                                        i23 = this.D;
                                        i24 = this.C;
                                        fVar4 = this.E;
                                        if (i23 < fVar4.f35502a[fVar4.f35504c - 1] + i24) {
                                            break;
                                            break;
                                        }
                                        int i1114 = i23 + 1;
                                        this.D = i1114;
                                        fVarArr[i1114].f36379c = 1073741824;
                                    }
                                    iU3 = xe.b.u(sArr6[fVarArr[i24].f36377a.f36386a], 0) + i18;
                                    i25 = 0;
                                    while (i20 > this.E.f35502a[i25]) {
                                        i25++;
                                    }
                                    while (true) {
                                        i26 = this.E.f35503b[i25];
                                        iH = h(iU3, i26, i20, i101);
                                        i27 = this.C;
                                        fVar5 = fVarArr[i27 + i20];
                                        if (iH < fVar5.f36379c) {
                                            fVar5.a(iH, i27, i26 + 4);
                                        }
                                        if (i20 != this.E.f35502a[i25]) {
                                            i28 = (i99 - i20) - 1;
                                            if (i28 >= 2) {
                                                if (i28 > i57) {
                                                    i28 = i57;
                                                }
                                                i99 = i99;
                                                iE = q0.e(bArr, eVar.f35498g + i20 + 1, i26 + 1, 0, i28);
                                                if (iE >= 2) {
                                                    g gVar12 = fVarArr[this.C].f36377a;
                                                    gVar.getClass();
                                                    gVar.f36386a = gVar12.f36386a;
                                                    gVar.d();
                                                    int i1115 = i100 + i20;
                                                    int iB10 = iH + this.f36360o.b(eVar.c(i20, 0), eVar.b(0), eVar.c(i20, 1), i1115, this.G);
                                                    gVar.b();
                                                    iF = f(iE, gVar, (i1115 + 1) & i62) + iB10;
                                                    i29 = this.C + i20 + 1 + iE;
                                                    while (true) {
                                                        i30 = this.D;
                                                        if (i30 < i29) {
                                                            break;
                                                            break;
                                                        }
                                                        int i1116 = i30 + 1;
                                                        this.D = i1116;
                                                        fVarArr[i1116].f36379c = 1073741824;
                                                    }
                                                    fVar6 = fVarArr[i29];
                                                    if (iF < fVar6.f36379c) {
                                                        int i1117 = this.C;
                                                        fVar6.f36379c = iF;
                                                        fVar6.f36380d = i1117 + i20 + 1;
                                                        fVar6.f36381e = 0;
                                                        fVar6.f36382f = true;
                                                        fVar6.f36383g = true;
                                                        fVar6.f36384h = i1117;
                                                        fVar6.f36385i = i26 + 4;
                                                    }
                                                    i25++;
                                                    if (i25 == this.E.f35504c) {
                                                        break;
                                                    }
                                                }
                                                i25++;
                                                if (i25 == this.E.f35504c) {
                                                    break;
                                                }
                                            } else {
                                                i99 = i99;
                                            }
                                            i25++;
                                            if (i25 == this.E.f35504c) {
                                                break;
                                            }
                                        } else {
                                            i99 = i99;
                                        }
                                        i20++;
                                        i99 = i99;
                                    }
                                }
                                iMin3 = i99;
                                sArr7 = sArr3;
                                i96 = i100;
                            }
                        } else {
                            sArr3 = sArr7;
                        }
                        iMin3 = i99;
                        sArr7 = sArr3;
                        i96 = i100;
                    }
                    i15 = 1;
                    f fVar23 = fVarArr[this.C];
                    iU = xe.b.u(sArr2[fVar23.f36377a.f36386a][i101], i15) + fVar23.f36379c;
                    iU2 = xe.b.u(sArr6[fVarArr[this.C].f36377a.f36386a], i15) + iU;
                    iB = eVar.b(0);
                    iB2 = eVar.b(fVarArr[this.C].f36378b[0] + i15);
                    iB3 = fVarArr[this.C].f36379c + this.f36360o.b(iB, iB2, eVar.b(i15), i100, fVarArr[this.C].f36377a);
                    i16 = this.C;
                    fVar = fVarArr[i16 + 1];
                    i17 = iMin3;
                    if (iB3 < fVar.f36379c) {
                        fVar.a(iB3, i16, -1);
                        z10 = true;
                    } else {
                        z10 = false;
                    }
                    if (iB2 == iB) {
                        i44 = this.C;
                        fVar11 = fVarArr[i44 + 1];
                        z11 = z10;
                        if (fVar11.f36380d != i44) {
                        }
                        g gVar13 = fVarArr[i44].f36377a;
                        iU4 = xe.b.u(sArr7[gVar13.f36386a][i101], 0) + xe.b.u(sArr[gVar13.f36386a], 0) + iU2;
                        i45 = this.C;
                        fVar12 = fVarArr[i45 + 1];
                        i18 = iU;
                        if (iU4 <= fVar12.f36379c) {
                            fVar12.a(iU4, i45, 0);
                            z11 = true;
                        }
                        gVar = this.G;
                        if (!z11) {
                            iE4 = q0.e(bArr, eVar.f35498g + 1, fVarArr[this.C].f36378b[0] + 1, 0, Math.min(i57, i17 - 2));
                            if (iE4 >= 2) {
                                g gVar14 = fVarArr[this.C].f36377a;
                                gVar.getClass();
                                gVar.f36386a = gVar14.f36386a;
                                gVar.b();
                                iF3 = f(iE4, gVar, (i96 + 2) & i62) + iB3;
                                i42 = this.C + 1 + iE4;
                                while (true) {
                                    i43 = this.D;
                                    if (i43 < i42) {
                                        break;
                                        break;
                                    }
                                    int i1014 = i43 + 1;
                                    this.D = i1014;
                                    fVarArr[i1014].f36379c = 1073741824;
                                }
                                fVar10 = fVarArr[i42];
                                if (iF3 < fVar10.f36379c) {
                                    int i1015 = this.C;
                                    fVar10.f36379c = iF3;
                                    fVar10.f36380d = i1015 + 1;
                                    fVar10.f36381e = 0;
                                    fVar10.f36382f = true;
                                    fVar10.f36383g = false;
                                }
                            }
                        }
                        i19 = 2;
                        if (i99 >= 2) {
                            iMin = Math.min(i99, i57);
                            i20 = 2;
                            i21 = 0;
                            while (i21 < 4) {
                                iE2 = q0.e(bArr, eVar.f35498g, fVarArr[this.C].f36378b[i21] + 1, 0, iMin);
                                if (iE2 < i19) {
                                    sArr4 = sArr7;
                                    i36 = iU2;
                                } else {
                                    while (true) {
                                        i32 = this.D;
                                        i33 = this.C;
                                        if (i32 < i33 + iE2) {
                                            break;
                                            break;
                                        }
                                        int i1016 = i32 + 1;
                                        this.D = i1016;
                                        fVarArr[i1016].f36379c = 1073741824;
                                    }
                                    iG = g(iU2, i21, fVarArr[i33].f36377a, i101);
                                    i34 = iE2;
                                    while (i34 >= 2) {
                                        i40 = iArr11[i101][i34 - 2] + iG;
                                        int i1017 = iG;
                                        i41 = this.C;
                                        short[][] sArr15 = sArr7;
                                        fVar9 = fVarArr[i41 + i34];
                                        int i1118 = iU2;
                                        if (i40 < fVar9.f36379c) {
                                            fVar9.a(i40, i41, i21);
                                        }
                                        i34--;
                                        iG = i1017;
                                        iU2 = i1118;
                                        sArr7 = sArr15;
                                    }
                                    i35 = iG;
                                    sArr4 = sArr7;
                                    i36 = iU2;
                                    if (i21 == 0) {
                                        i20 = iE2 + 1;
                                    }
                                    i37 = (i99 - iE2) - 1;
                                    if (i37 >= 2) {
                                        if (i37 > i57) {
                                            i37 = i57;
                                        }
                                        iE3 = q0.e(bArr, eVar.f35498g + iE2 + 1, fVarArr[this.C].f36378b[i21] + 1, 0, i37);
                                        if (iE3 >= 2) {
                                            int i1119 = iArr11[i101][iE2 - 2] + i35;
                                            g gVar15 = fVarArr[this.C].f36377a;
                                            gVar.getClass();
                                            gVar.f36386a = gVar15.f36386a;
                                            gVar.c();
                                            int i11110 = i100 + iE2;
                                            int iB11 = i1119 + this.f36360o.b(eVar.c(iE2, 0), eVar.b(0), eVar.c(iE2, 1), i11110, this.G);
                                            gVar.b();
                                            iF2 = f(iE3, gVar, (i11110 + 1) & i62) + iB11;
                                            i38 = this.C + iE2 + 1 + iE3;
                                            while (true) {
                                                i39 = this.D;
                                                if (i39 < i38) {
                                                    break;
                                                    break;
                                                }
                                                int i11111 = i39 + 1;
                                                this.D = i11111;
                                                fVarArr[i11111].f36379c = 1073741824;
                                            }
                                            fVar8 = fVarArr[i38];
                                            if (iF2 < fVar8.f36379c) {
                                                int i11112 = this.C;
                                                fVar8.f36379c = iF2;
                                                fVar8.f36380d = iE2 + i11112 + 1;
                                                fVar8.f36381e = 0;
                                                fVar8.f36382f = true;
                                                fVar8.f36383g = true;
                                                fVar8.f36384h = i11112;
                                                fVar8.f36385i = i21;
                                            }
                                        }
                                    }
                                }
                                i21++;
                                iU2 = i36;
                                sArr7 = sArr4;
                                i19 = 2;
                            }
                            sArr3 = sArr7;
                            fVar2 = this.E;
                            i22 = fVar2.f35504c;
                            if (i22 > 0) {
                                if (fVar2.f35502a[i22 - 1] > i99) {
                                    fVar2.f35504c = 0;
                                    while (true) {
                                        fVar7 = this.E;
                                        iArr3 = fVar7.f35502a;
                                        i31 = fVar7.f35504c;
                                        if (iArr3[i31] < i99) {
                                            break;
                                            break;
                                        }
                                        fVar7.f35504c = i31 + 1;
                                    }
                                    fVar7.f35504c = i31 + 1;
                                    iArr3[i31] = i99;
                                }
                                fVar3 = this.E;
                                if (fVar3.f35502a[fVar3.f35504c - 1] < i20) {
                                    while (true) {
                                        i23 = this.D;
                                        i24 = this.C;
                                        fVar4 = this.E;
                                        if (i23 < fVar4.f35502a[fVar4.f35504c - 1] + i24) {
                                            break;
                                            break;
                                        }
                                        int i11113 = i23 + 1;
                                        this.D = i11113;
                                        fVarArr[i11113].f36379c = 1073741824;
                                    }
                                    iU3 = xe.b.u(sArr6[fVarArr[i24].f36377a.f36386a], 0) + i18;
                                    i25 = 0;
                                    while (i20 > this.E.f35502a[i25]) {
                                        i25++;
                                    }
                                    while (true) {
                                        i26 = this.E.f35503b[i25];
                                        iH = h(iU3, i26, i20, i101);
                                        i27 = this.C;
                                        fVar5 = fVarArr[i27 + i20];
                                        if (iH < fVar5.f36379c) {
                                            fVar5.a(iH, i27, i26 + 4);
                                        }
                                        if (i20 != this.E.f35502a[i25]) {
                                            i28 = (i99 - i20) - 1;
                                            if (i28 >= 2) {
                                                if (i28 > i57) {
                                                    i28 = i57;
                                                }
                                                i99 = i99;
                                                iE = q0.e(bArr, eVar.f35498g + i20 + 1, i26 + 1, 0, i28);
                                                if (iE >= 2) {
                                                    g gVar16 = fVarArr[this.C].f36377a;
                                                    gVar.getClass();
                                                    gVar.f36386a = gVar16.f36386a;
                                                    gVar.d();
                                                    int i11114 = i100 + i20;
                                                    int iB12 = iH + this.f36360o.b(eVar.c(i20, 0), eVar.b(0), eVar.c(i20, 1), i11114, this.G);
                                                    gVar.b();
                                                    iF = f(iE, gVar, (i11114 + 1) & i62) + iB12;
                                                    i29 = this.C + i20 + 1 + iE;
                                                    while (true) {
                                                        i30 = this.D;
                                                        if (i30 < i29) {
                                                            break;
                                                            break;
                                                        }
                                                        int i11115 = i30 + 1;
                                                        this.D = i11115;
                                                        fVarArr[i11115].f36379c = 1073741824;
                                                    }
                                                    fVar6 = fVarArr[i29];
                                                    if (iF < fVar6.f36379c) {
                                                        int i11116 = this.C;
                                                        fVar6.f36379c = iF;
                                                        fVar6.f36380d = i11116 + i20 + 1;
                                                        fVar6.f36381e = 0;
                                                        fVar6.f36382f = true;
                                                        fVar6.f36383g = true;
                                                        fVar6.f36384h = i11116;
                                                        fVar6.f36385i = i26 + 4;
                                                    }
                                                    i25++;
                                                    if (i25 == this.E.f35504c) {
                                                        break;
                                                    }
                                                }
                                                i25++;
                                                if (i25 == this.E.f35504c) {
                                                    break;
                                                }
                                            } else {
                                                i99 = i99;
                                            }
                                            i25++;
                                            if (i25 == this.E.f35504c) {
                                                break;
                                            }
                                        } else {
                                            i99 = i99;
                                        }
                                        i20++;
                                        i99 = i99;
                                    }
                                }
                                iMin3 = i99;
                                sArr7 = sArr3;
                                i96 = i100;
                            }
                        } else {
                            sArr3 = sArr7;
                        }
                        iMin3 = i99;
                        sArr7 = sArr3;
                        i96 = i100;
                    } else {
                        z11 = z10;
                    }
                    i18 = iU;
                    gVar = this.G;
                    if (!z11) {
                        iE4 = q0.e(bArr, eVar.f35498g + 1, fVarArr[this.C].f36378b[0] + 1, 0, Math.min(i57, i17 - 2));
                        if (iE4 >= 2) {
                            g gVar17 = fVarArr[this.C].f36377a;
                            gVar.getClass();
                            gVar.f36386a = gVar17.f36386a;
                            gVar.b();
                            iF3 = f(iE4, gVar, (i96 + 2) & i62) + iB3;
                            i42 = this.C + 1 + iE4;
                            while (true) {
                                i43 = this.D;
                                if (i43 < i42) {
                                    break;
                                    break;
                                }
                                int i1018 = i43 + 1;
                                this.D = i1018;
                                fVarArr[i1018].f36379c = 1073741824;
                            }
                            fVar10 = fVarArr[i42];
                            if (iF3 < fVar10.f36379c) {
                                int i1019 = this.C;
                                fVar10.f36379c = iF3;
                                fVar10.f36380d = i1019 + 1;
                                fVar10.f36381e = 0;
                                fVar10.f36382f = true;
                                fVar10.f36383g = false;
                            }
                        }
                    }
                    i19 = 2;
                    if (i99 >= 2) {
                        iMin = Math.min(i99, i57);
                        i20 = 2;
                        i21 = 0;
                        while (i21 < 4) {
                            iE2 = q0.e(bArr, eVar.f35498g, fVarArr[this.C].f36378b[i21] + 1, 0, iMin);
                            if (iE2 < i19) {
                                sArr4 = sArr7;
                                i36 = iU2;
                            } else {
                                while (true) {
                                    i32 = this.D;
                                    i33 = this.C;
                                    if (i32 < i33 + iE2) {
                                        break;
                                        break;
                                    }
                                    int i10110 = i32 + 1;
                                    this.D = i10110;
                                    fVarArr[i10110].f36379c = 1073741824;
                                }
                                iG = g(iU2, i21, fVarArr[i33].f36377a, i101);
                                i34 = iE2;
                                while (i34 >= 2) {
                                    i40 = iArr11[i101][i34 - 2] + iG;
                                    int i10111 = iG;
                                    i41 = this.C;
                                    short[][] sArr16 = sArr7;
                                    fVar9 = fVarArr[i41 + i34];
                                    int i11117 = iU2;
                                    if (i40 < fVar9.f36379c) {
                                        fVar9.a(i40, i41, i21);
                                    }
                                    i34--;
                                    iG = i10111;
                                    iU2 = i11117;
                                    sArr7 = sArr16;
                                }
                                i35 = iG;
                                sArr4 = sArr7;
                                i36 = iU2;
                                if (i21 == 0) {
                                    i20 = iE2 + 1;
                                }
                                i37 = (i99 - iE2) - 1;
                                if (i37 >= 2) {
                                    if (i37 > i57) {
                                        i37 = i57;
                                    }
                                    iE3 = q0.e(bArr, eVar.f35498g + iE2 + 1, fVarArr[this.C].f36378b[i21] + 1, 0, i37);
                                    if (iE3 >= 2) {
                                        int i11118 = iArr11[i101][iE2 - 2] + i35;
                                        g gVar18 = fVarArr[this.C].f36377a;
                                        gVar.getClass();
                                        gVar.f36386a = gVar18.f36386a;
                                        gVar.c();
                                        int i11119 = i100 + iE2;
                                        int iB13 = i11118 + this.f36360o.b(eVar.c(iE2, 0), eVar.b(0), eVar.c(iE2, 1), i11119, this.G);
                                        gVar.b();
                                        iF2 = f(iE3, gVar, (i11119 + 1) & i62) + iB13;
                                        i38 = this.C + iE2 + 1 + iE3;
                                        while (true) {
                                            i39 = this.D;
                                            if (i39 < i38) {
                                                break;
                                                break;
                                            }
                                            int i111110 = i39 + 1;
                                            this.D = i111110;
                                            fVarArr[i111110].f36379c = 1073741824;
                                        }
                                        fVar8 = fVarArr[i38];
                                        if (iF2 < fVar8.f36379c) {
                                            int i111111 = this.C;
                                            fVar8.f36379c = iF2;
                                            fVar8.f36380d = iE2 + i111111 + 1;
                                            fVar8.f36381e = 0;
                                            fVar8.f36382f = true;
                                            fVar8.f36383g = true;
                                            fVar8.f36384h = i111111;
                                            fVar8.f36385i = i21;
                                        }
                                    }
                                }
                            }
                            i21++;
                            iU2 = i36;
                            sArr7 = sArr4;
                            i19 = 2;
                        }
                        sArr3 = sArr7;
                        fVar2 = this.E;
                        i22 = fVar2.f35504c;
                        if (i22 > 0) {
                            if (fVar2.f35502a[i22 - 1] > i99) {
                                fVar2.f35504c = 0;
                                while (true) {
                                    fVar7 = this.E;
                                    iArr3 = fVar7.f35502a;
                                    i31 = fVar7.f35504c;
                                    if (iArr3[i31] < i99) {
                                        break;
                                        break;
                                    }
                                    fVar7.f35504c = i31 + 1;
                                }
                                fVar7.f35504c = i31 + 1;
                                iArr3[i31] = i99;
                            }
                            fVar3 = this.E;
                            if (fVar3.f35502a[fVar3.f35504c - 1] < i20) {
                                while (true) {
                                    i23 = this.D;
                                    i24 = this.C;
                                    fVar4 = this.E;
                                    if (i23 < fVar4.f35502a[fVar4.f35504c - 1] + i24) {
                                        break;
                                        break;
                                    }
                                    int i111112 = i23 + 1;
                                    this.D = i111112;
                                    fVarArr[i111112].f36379c = 1073741824;
                                }
                                iU3 = xe.b.u(sArr6[fVarArr[i24].f36377a.f36386a], 0) + i18;
                                i25 = 0;
                                while (i20 > this.E.f35502a[i25]) {
                                    i25++;
                                }
                                while (true) {
                                    i26 = this.E.f35503b[i25];
                                    iH = h(iU3, i26, i20, i101);
                                    i27 = this.C;
                                    fVar5 = fVarArr[i27 + i20];
                                    if (iH < fVar5.f36379c) {
                                        fVar5.a(iH, i27, i26 + 4);
                                    }
                                    if (i20 != this.E.f35502a[i25]) {
                                        i28 = (i99 - i20) - 1;
                                        if (i28 >= 2) {
                                            if (i28 > i57) {
                                                i28 = i57;
                                            }
                                            i99 = i99;
                                            iE = q0.e(bArr, eVar.f35498g + i20 + 1, i26 + 1, 0, i28);
                                            if (iE >= 2) {
                                                g gVar19 = fVarArr[this.C].f36377a;
                                                gVar.getClass();
                                                gVar.f36386a = gVar19.f36386a;
                                                gVar.d();
                                                int i111113 = i100 + i20;
                                                int iB14 = iH + this.f36360o.b(eVar.c(i20, 0), eVar.b(0), eVar.c(i20, 1), i111113, this.G);
                                                gVar.b();
                                                iF = f(iE, gVar, (i111113 + 1) & i62) + iB14;
                                                i29 = this.C + i20 + 1 + iE;
                                                while (true) {
                                                    i30 = this.D;
                                                    if (i30 < i29) {
                                                        break;
                                                        break;
                                                    }
                                                    int i111114 = i30 + 1;
                                                    this.D = i111114;
                                                    fVarArr[i111114].f36379c = 1073741824;
                                                }
                                                fVar6 = fVarArr[i29];
                                                if (iF < fVar6.f36379c) {
                                                    int i111115 = this.C;
                                                    fVar6.f36379c = iF;
                                                    fVar6.f36380d = i111115 + i20 + 1;
                                                    fVar6.f36381e = 0;
                                                    fVar6.f36382f = true;
                                                    fVar6.f36383g = true;
                                                    fVar6.f36384h = i111115;
                                                    fVar6.f36385i = i26 + 4;
                                                }
                                                i25++;
                                                if (i25 == this.E.f35504c) {
                                                    break;
                                                }
                                            }
                                            i25++;
                                            if (i25 == this.E.f35504c) {
                                                break;
                                            }
                                        } else {
                                            i99 = i99;
                                        }
                                        i25++;
                                        if (i25 == this.E.f35504c) {
                                            break;
                                        }
                                    } else {
                                        i99 = i99;
                                    }
                                    i20++;
                                    i99 = i99;
                                }
                            }
                            iMin3 = i99;
                            sArr7 = sArr3;
                            i96 = i100;
                        }
                    } else {
                        sArr3 = sArr7;
                    }
                    iMin3 = i99;
                    sArr7 = sArr3;
                    i96 = i100;
                }
                int i120 = this.C;
                this.D = i120;
                int i121 = fVarArr[i120].f36380d;
                while (true) {
                    int i122 = this.C;
                    f fVar24 = fVarArr[i122];
                    if (fVar24.f36382f) {
                        f fVar25 = fVarArr[i121];
                        fVar25.f36380d = i122;
                        fVar25.f36381e = -1;
                        int i123 = i121 - 1;
                        this.C = i121;
                        if (fVar24.f36383g) {
                            f fVar26 = fVarArr[i123];
                            fVar26.f36380d = i121;
                            fVar26.f36381e = fVar24.f36385i;
                            this.C = i123;
                            i121 = fVar24.f36384h;
                        } else {
                            i121 = i123;
                        }
                    }
                    f fVar27 = fVarArr[i121];
                    int i124 = fVar27.f36380d;
                    fVar27.f36380d = this.C;
                    this.C = i121;
                    if (i121 <= 0) {
                        int i125 = fVarArr[0].f36380d;
                        this.C = i125;
                        this.f36369y = fVarArr[i125].f36381e;
                        return i125;
                    }
                    i121 = i124;
                }
            }
        }
        return 1;
    }
}
