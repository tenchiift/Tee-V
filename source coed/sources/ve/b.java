package ve;

import cd.q0;
import com.huawei.hms.framework.common.NetworkUtil;

/* JADX INFO: loaded from: classes.dex */
public final class b extends e {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final c f35468l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int[] f35469m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final f f35470n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f35471o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f35472p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f35473q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f35474r;

    public b(int i10, int i11, int i12, int i13, int i14, qe.a aVar) {
        super(i10, i11, i12, i13, aVar);
        this.f35473q = -1;
        this.f35468l = new c(i10, aVar);
        int i15 = i10 + 1;
        this.f35472p = i15;
        this.f35469m = aVar.b(i15, false);
        this.f35474r = i15;
        this.f35470n = new f(i13 - 1);
        this.f35471o = i14 <= 0 ? (i13 / 4) + 4 : i14;
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0061  */
    /* JADX WARN: Code duplicated, block: B:27:0x0095 A[DONT_INVERT, PHI: r14
      0x0095: PHI (r14v3 int) = (r14v2 int), (r14v9 int) binds: [B:23:0x0084, B:25:0x0092] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:29:0x0098  */
    @Override // ve.e
    public final f d() {
        int iE;
        int i10;
        f fVar = this.f35470n;
        fVar.f35504c = 0;
        int[] iArr = fVar.f35503b;
        int[] iArr2 = fVar.f35502a;
        int iJ = j();
        int i11 = this.f35494c;
        int i12 = this.f35495d;
        if (iJ < i11) {
            if (iJ != 0) {
                if (i12 > iJ) {
                    i12 = iJ;
                }
            }
            return fVar;
        }
        iJ = i11;
        int i13 = this.f35498g;
        c cVar = this.f35468l;
        byte[] bArr = this.f35496e;
        cVar.a(i13, bArr);
        int i14 = this.f35474r;
        int i15 = i14 - cVar.f35477b[cVar.f35481f];
        int i16 = i14 - cVar.f35478c[cVar.f35482g];
        int i17 = cVar.f35479d[cVar.f35483h];
        cVar.b(i14);
        int i18 = this.f35473q;
        int[] iArr3 = this.f35469m;
        iArr3[i18] = i17;
        int i19 = this.f35472p;
        if (i15 < i19) {
            int i20 = this.f35498g;
            if (bArr[i20 - i15] == bArr[i20]) {
                iE = 2;
                iArr2[0] = 2;
                iArr[0] = i15 - 1;
                fVar.f35504c = 1;
            } else {
                iE = 0;
            }
        } else {
            iE = 0;
        }
        if (i15 != i16 && i16 < i19) {
            int i21 = this.f35498g;
            if (bArr[i21 - i16] == bArr[i21]) {
                int i22 = fVar.f35504c;
                fVar.f35504c = i22 + 1;
                iArr[i22] = i16 - 1;
                i15 = i16;
                iE = 3;
            }
        }
        if (fVar.f35504c > 0) {
            iE = q0.e(bArr, this.f35498g, i15, iE, iJ);
            iArr2[fVar.f35504c - 1] = iE;
            if (iE < i12) {
                int i23 = iE >= 3 ? iE : 3;
                i10 = this.f35471o;
                while (true) {
                    int i24 = this.f35474r - i17;
                    int i25 = i10 - 1;
                    if (i10 == 0 || i24 >= i19) {
                        break;
                    }
                    int i26 = this.f35473q;
                    i17 = iArr3[(i26 - i24) + (i24 > i26 ? i19 : 0)];
                    int i27 = this.f35498g;
                    int i28 = i27 + i23;
                    if (bArr[i28 - i24] == bArr[i28] && bArr[i27 - i24] == bArr[i27]) {
                        int iE2 = q0.e(bArr, i27, i24, 1, iJ);
                        if (iE2 > i23) {
                            int i29 = fVar.f35504c;
                            iArr2[i29] = iE2;
                            iArr[i29] = i24 - 1;
                            fVar.f35504c = i29 + 1;
                            if (iE2 >= i12) {
                                break;
                            }
                            i23 = iE2;
                        } else {
                            continue;
                        }
                    }
                    i10 = i25;
                }
            }
        } else {
            if (iE >= 3) {
            }
            i10 = this.f35471o;
            while (true) {
                int i210 = this.f35474r - i17;
                int i211 = i10 - 1;
                if (i10 == 0) {
                    break;
                }
                break;
                break;
                i10 = i211;
            }
        }
        return fVar;
    }

    @Override // ve.e
    public final void h(qe.a aVar) {
        aVar.d(this.f35469m);
        c cVar = this.f35468l;
        aVar.d(cVar.f35479d);
        aVar.d(cVar.f35478c);
        aVar.d(cVar.f35477b);
        aVar.c(this.f35496e);
    }

    @Override // ve.e
    public final void i(int i10) {
        while (true) {
            int i11 = i10 - 1;
            if (i10 <= 0) {
                return;
            }
            if (j() != 0) {
                byte[] bArr = this.f35496e;
                int i12 = this.f35498g;
                c cVar = this.f35468l;
                cVar.a(i12, bArr);
                this.f35469m[this.f35473q] = cVar.f35479d[cVar.f35483h];
                cVar.b(this.f35474r);
            }
            i10 = i11;
        }
    }

    public final int j() {
        int iE = e(4);
        if (iE != 0) {
            int i10 = this.f35474r + 1;
            this.f35474r = i10;
            int i11 = this.f35472p;
            if (i10 == Integer.MAX_VALUE) {
                int i12 = NetworkUtil.UNAVAILABLE - i11;
                c cVar = this.f35468l;
                e.f(cVar.f35477b, 1024, i12);
                e.f(cVar.f35478c, 65536, i12);
                e.f(cVar.f35479d, cVar.f35480e, i12);
                e.f(this.f35469m, i11, i12);
                this.f35474r -= i12;
            }
            int i13 = this.f35473q + 1;
            this.f35473q = i13;
            if (i13 == i11) {
                this.f35473q = 0;
            }
        }
        return iE;
    }
}
