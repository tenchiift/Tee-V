package ve;

import cd.q0;
import com.huawei.hms.framework.common.NetworkUtil;

/* JADX INFO: loaded from: classes.dex */
public final class a extends e {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final c f35461l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int[] f35462m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final f f35463n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f35464o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f35465p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f35466q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f35467r;

    public a(int i10, int i11, int i12, int i13, int i14, qe.a aVar) {
        super(i10, i11, i12, i13, aVar);
        this.f35466q = -1;
        int i15 = i10 + 1;
        this.f35465p = i15;
        this.f35467r = i15;
        this.f35461l = new c(i10, aVar);
        this.f35462m = aVar.b(i15 * 2, false);
        this.f35463n = new f(i13 - 1);
        this.f35464o = i14 <= 0 ? (i13 / 2) + 16 : i14;
    }

    /* JADX WARN: Code duplicated, block: B:14:0x005a  */
    @Override // ve.e
    public final f d() {
        int iE;
        int i10;
        int i11;
        int[] iArr;
        f fVar = this.f35463n;
        fVar.f35504c = 0;
        int[] iArr2 = fVar.f35503b;
        int[] iArr3 = fVar.f35502a;
        int iJ = j();
        int i12 = this.f35494c;
        int i13 = this.f35495d;
        if (iJ >= i12) {
            iJ = i12;
        } else {
            if (iJ == 0) {
                return fVar;
            }
            if (i13 > iJ) {
                i13 = iJ;
            }
        }
        int i14 = this.f35498g;
        c cVar = this.f35461l;
        byte[] bArr = this.f35496e;
        cVar.a(i14, bArr);
        int i15 = this.f35467r;
        int i16 = i15 - cVar.f35477b[cVar.f35481f];
        int i17 = i15 - cVar.f35478c[cVar.f35482g];
        int i18 = cVar.f35479d[cVar.f35483h];
        cVar.b(i15);
        int i19 = this.f35465p;
        if (i16 < i19) {
            int i20 = this.f35498g;
            if (bArr[i20 - i16] == bArr[i20]) {
                iE = 2;
                iArr3[0] = 2;
                iArr2[0] = i16 - 1;
                fVar.f35504c = 1;
            } else {
                iE = 0;
            }
        } else {
            iE = 0;
        }
        if (i16 == i17 || i17 >= i19) {
            i10 = 0;
        } else {
            int i21 = this.f35498g;
            i10 = 0;
            if (bArr[i21 - i17] == bArr[i21]) {
                int i22 = fVar.f35504c;
                fVar.f35504c = i22 + 1;
                iArr2[i22] = i17 - 1;
                i16 = i17;
                iE = 3;
            }
        }
        if (fVar.f35504c > 0) {
            iE = q0.e(bArr, this.f35498g, i16, iE, iJ);
            iArr3[fVar.f35504c - 1] = iE;
            if (iE >= i13) {
                k(i13, i18);
                return fVar;
            }
        }
        int i23 = iE >= 3 ? iE : 3;
        int i24 = this.f35466q << 1;
        int i25 = i24 + 1;
        int i26 = this.f35464o;
        int i27 = 0;
        int i28 = 0;
        while (true) {
            int i29 = this.f35467r - i18;
            int i30 = i26 - 1;
            i11 = i24;
            iArr = this.f35462m;
            if (i26 == 0 || i29 >= i19) {
                break;
            }
            int i31 = this.f35466q;
            int i32 = ((i31 - i29) + (i29 > i31 ? i19 : 0)) << 1;
            int iMin = Math.min(i27, i28);
            int i33 = this.f35498g;
            int i34 = i33 + iMin;
            int[] iArr4 = iArr2;
            int[] iArr5 = iArr3;
            if (bArr[i34 - i29] == bArr[i34]) {
                int iE2 = q0.e(bArr, i33, i29, iMin + 1, iJ);
                if (iE2 > i23) {
                    int i35 = fVar.f35504c;
                    iArr5[i35] = iE2;
                    iArr4[i35] = i29 - 1;
                    fVar.f35504c = i35 + 1;
                    if (iE2 >= i13) {
                        iArr[i11] = iArr[i32];
                        iArr[i25] = iArr[i32 + 1];
                        return fVar;
                    }
                    i23 = iE2;
                    iMin = i23;
                } else {
                    iMin = iE2;
                }
            }
            int i36 = this.f35498g + iMin;
            if ((bArr[i36 - i29] & 255) < (bArr[i36] & 255)) {
                iArr[i11] = i18;
                int i37 = i32 + 1;
                i18 = iArr[i37];
                i24 = i37;
                i28 = iMin;
            } else {
                iArr[i25] = i18;
                i18 = iArr[i32];
                i25 = i32;
                i24 = i11;
                i27 = iMin;
            }
            i26 = i30;
            iArr3 = iArr5;
            iArr2 = iArr4;
        }
        iArr[i25] = i10;
        iArr[i11] = i10;
        return fVar;
    }

    @Override // ve.e
    public final void h(qe.a aVar) {
        aVar.d(this.f35462m);
        c cVar = this.f35461l;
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
            int iJ = j();
            int i12 = this.f35495d;
            if (iJ < i12) {
                if (iJ == 0) {
                }
                i10 = i11;
            } else {
                iJ = i12;
            }
            byte[] bArr = this.f35496e;
            int i13 = this.f35498g;
            c cVar = this.f35461l;
            cVar.a(i13, bArr);
            int i14 = cVar.f35479d[cVar.f35483h];
            cVar.b(this.f35467r);
            k(iJ, i14);
            i10 = i11;
        }
    }

    public final int j() {
        int iE = e(this.f35495d);
        if (iE != 0) {
            int i10 = this.f35467r + 1;
            this.f35467r = i10;
            int i11 = this.f35465p;
            if (i10 == Integer.MAX_VALUE) {
                int i12 = NetworkUtil.UNAVAILABLE - i11;
                c cVar = this.f35461l;
                e.f(cVar.f35477b, 1024, i12);
                e.f(cVar.f35478c, 65536, i12);
                e.f(cVar.f35479d, cVar.f35480e, i12);
                e.f(this.f35462m, i11 * 2, i12);
                this.f35467r -= i12;
            }
            int i13 = this.f35466q + 1;
            this.f35466q = i13;
            if (i13 == i11) {
                this.f35466q = 0;
            }
        }
        return iE;
    }

    public final void k(int i10, int i11) {
        int[] iArr;
        int i12;
        int i13 = this.f35466q;
        int i14 = this.f35464o;
        int i15 = 0;
        int i16 = 0;
        int i17 = (i13 << 1) + 1;
        int i18 = i13 << 1;
        int i19 = i11;
        while (true) {
            int i20 = this.f35467r - i19;
            int i21 = i14 - 1;
            iArr = this.f35462m;
            if (i14 == 0 || i20 >= (i12 = this.f35465p)) {
                break;
            }
            int i22 = this.f35466q;
            int i23 = i22 - i20;
            if (i20 <= i22) {
                i12 = 0;
            }
            int i24 = (i23 + i12) << 1;
            int iMin = Math.min(i15, i16);
            int i25 = this.f35498g;
            byte[] bArr = this.f35496e;
            if (bArr[(i25 + iMin) - i20] == bArr[i25 + iMin] && (iMin = q0.e(bArr, i25, i20, iMin + 1, i10)) == i10) {
                iArr[i18] = iArr[i24];
                iArr[i17] = iArr[i24 + 1];
                return;
            }
            int i26 = this.f35498g;
            if ((bArr[(i26 + iMin) - i20] & 255) < (bArr[i26 + iMin] & 255)) {
                iArr[i18] = i19;
                int i27 = i24 + 1;
                i19 = iArr[i27];
                i18 = i27;
                i16 = iMin;
            } else {
                iArr[i17] = i19;
                i19 = iArr[i24];
                i17 = i24;
                i15 = iMin;
            }
            i14 = i21;
        }
        iArr[i17] = 0;
        iArr[i18] = 0;
    }
}
