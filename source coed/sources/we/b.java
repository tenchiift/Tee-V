package we;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class b extends we.a {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ve.d f36349m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final xe.a f36350n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final C0384b f36351o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final a f36352p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final a f36353q;

    public class a extends we.a.AbstractC0382a {
        public a() {
        }

        public final int b(int i10) throws IOException {
            b bVar = b.this;
            xe.a aVar = bVar.f36350n;
            short[] sArr = this.f36342a;
            if (aVar.s(sArr, 0) == 0) {
                return bVar.f36350n.t(this.f36343b[i10]) + 2;
            }
            return bVar.f36350n.s(sArr, 1) == 0 ? bVar.f36350n.t(this.f36344c[i10]) + 10 : bVar.f36350n.t(this.f36345d) + 18;
        }
    }

    /* JADX INFO: renamed from: we.b$b, reason: collision with other inner class name */
    public class C0384b extends we.a.b {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final a[] f36355c;

        /* JADX INFO: renamed from: we.b$b$a */
        public class a extends we.a.b.AbstractC0383a {
            public a() {
            }
        }

        public C0384b(int i10, int i11) {
            super(i10, i11);
            this.f36355c = new a[1 << (i10 + i11)];
            int i12 = 0;
            while (true) {
                a[] aVarArr = this.f36355c;
                if (i12 >= aVarArr.length) {
                    return;
                }
                aVarArr[i12] = new a();
                i12++;
            }
        }
    }

    public b(ve.d dVar, xe.a aVar, int i10, int i11, int i12) {
        super(i12);
        this.f36352p = new a();
        this.f36353q = new a();
        this.f36349m = dVar;
        this.f36350n = aVar;
        this.f36351o = new C0384b(i10, i11);
        a();
    }

    @Override // we.a
    public final void a() {
        super.a();
        int i10 = 0;
        while (true) {
            C0384b.a[] aVarArr = this.f36351o.f36355c;
            if (i10 >= aVarArr.length) {
                this.f36352p.a();
                this.f36353q.a();
                return;
            } else {
                k7.c.m(aVarArr[i10].f36348a);
                i10++;
            }
        }
    }

    public final void b() throws IOException {
        int i10;
        int iB;
        ve.d dVar = this.f36349m;
        int i11 = dVar.f35490g;
        if (i11 > 0) {
            dVar.a(dVar.f35491h, i11);
        }
        while (true) {
            int i12 = dVar.f35487d;
            int i13 = dVar.f35489f;
            xe.a aVar = this.f36350n;
            if (i12 >= i13) {
                aVar.u();
                return;
            }
            int i14 = i12 & this.f36331a;
            short[][] sArr = this.f36334d;
            g gVar = this.f36333c;
            int iS = 1;
            if (aVar.s(sArr[gVar.f36386a], i14) == 0) {
                C0384b c0384b = this.f36351o;
                ve.d dVar2 = b.this.f36349m;
                int i15 = dVar2.f35487d;
                int i16 = i15 - 1;
                if (i15 <= 0) {
                    i16 += dVar2.f35485b;
                }
                C0384b.a aVar2 = c0384b.f36355c[c0384b.a(dVar2.f35484a[i16] & 255, i15)];
                short[] sArr2 = aVar2.f36348a;
                b bVar = b.this;
                xe.a aVar3 = bVar.f36350n;
                ve.d dVar3 = bVar.f36349m;
                g gVar2 = bVar.f36333c;
                if (gVar2.f36386a < 7) {
                    do {
                        iS = (iS << 1) | aVar3.s(sArr2, iS);
                    } while (iS < 256);
                } else {
                    int i17 = bVar.f36332b[0];
                    int i18 = dVar3.f35487d;
                    int i19 = (i18 - i17) - 1;
                    if (i17 >= i18) {
                        i19 += dVar3.f35485b;
                    }
                    int i20 = dVar3.f35484a[i19] & 255;
                    int i21 = 256;
                    int i22 = 1;
                    do {
                        i20 <<= 1;
                        int i23 = i20 & i21;
                        int iS2 = aVar3.s(sArr2, i21 + i23 + i22);
                        i22 = (i22 << 1) | iS2;
                        i21 &= (~i23) ^ (0 - iS2);
                    } while (i22 < 256);
                    iS = i22;
                }
                byte[] bArr = dVar3.f35484a;
                int i24 = dVar3.f35487d;
                int i25 = i24 + 1;
                dVar3.f35487d = i25;
                bArr[i24] = (byte) iS;
                if (dVar3.f35488e < i25) {
                    dVar3.f35488e = i25;
                }
                gVar2.b();
            } else {
                int iS3 = aVar.s(this.f36335e, gVar.f36386a);
                int[] iArr = this.f36332b;
                if (iS3 == 0) {
                    gVar.d();
                    iArr[3] = iArr[2];
                    iArr[2] = iArr[1];
                    iArr[1] = iArr[0];
                    iB = this.f36352p.b(i14);
                    int iT = aVar.t(this.j[iB < 6 ? iB - 2 : 3]);
                    if (iT < 4) {
                        iArr[0] = iT;
                    } else {
                        int i26 = iT >> 1;
                        int i27 = (2 | (iT & 1)) << (i26 - 1);
                        iArr[0] = i27;
                        if (iT < 14) {
                            short[] sArr3 = this.f36340k[iT - 4];
                            int i28 = 1;
                            int i29 = 0;
                            int i30 = 0;
                            while (true) {
                                int iS4 = aVar.s(sArr3, i28);
                                i28 = (i28 << 1) | iS4;
                                int i31 = i30 + 1;
                                i29 |= iS4 << i30;
                                if (i28 >= sArr3.length) {
                                    break;
                                } else {
                                    i30 = i31;
                                }
                            }
                            iArr[0] = i27 | i29;
                        } else {
                            int i32 = i26 - 5;
                            int i33 = 0;
                            do {
                                aVar.u();
                                int i34 = aVar.f36840a >>> 1;
                                aVar.f36840a = i34;
                                int i35 = aVar.f36841b;
                                int i36 = (i35 - i34) >>> 31;
                                aVar.f36841b = i35 - (i34 & (i36 - 1));
                                i33 = (i33 << 1) | (1 - i36);
                                i32--;
                            } while (i32 != 0);
                            int i37 = i27 | (i33 << 4);
                            iArr[0] = i37;
                            int i38 = 1;
                            int i39 = 0;
                            int i40 = 0;
                            while (true) {
                                short[] sArr4 = this.f36341l;
                                int iS5 = aVar.s(sArr4, i38);
                                i38 = (i38 << 1) | iS5;
                                int i41 = i40 + 1;
                                i39 |= iS5 << i40;
                                if (i38 >= sArr4.length) {
                                    break;
                                } else {
                                    i40 = i41;
                                }
                            }
                            iArr[0] = i37 | i39;
                        }
                    }
                } else {
                    if (aVar.s(this.f36336f, gVar.f36386a) == 0) {
                        if (aVar.s(this.f36339i[gVar.f36386a], i14) == 0) {
                            gVar.f36386a = gVar.f36386a < 7 ? 9 : 11;
                        }
                        iB = iS;
                    } else {
                        if (aVar.s(this.f36337g, gVar.f36386a) == 0) {
                            i10 = iArr[1];
                        } else {
                            if (aVar.s(this.f36338h, gVar.f36386a) == 0) {
                                i10 = iArr[2];
                            } else {
                                i10 = iArr[3];
                                iArr[3] = iArr[2];
                            }
                            iArr[2] = iArr[1];
                        }
                        iArr[1] = iArr[0];
                        iArr[0] = i10;
                    }
                    gVar.c();
                    iS = this.f36353q.b(i14);
                    iB = iS;
                }
                dVar.a(iArr[0], iB);
            }
        }
    }
}
