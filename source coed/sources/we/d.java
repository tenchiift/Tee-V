package we;

import cd.q0;
import org.videolan.libvlc.MediaPlayer;

/* JADX INFO: loaded from: classes.dex */
public final class d extends c {
    public ve.f B;

    @Override // we.c
    public final int j() {
        int i10;
        int i11;
        int i12;
        if (this.f36370z == -1) {
            this.B = i();
        }
        this.f36369y = -1;
        ve.e eVar = this.f36359n;
        int i13 = eVar.j;
        byte[] bArr = eVar.f35496e;
        int iMin = Math.min(i13 - eVar.f35498g, MediaPlayer.Event.LengthChanged);
        int i14 = 1;
        if (iMin < 2) {
            return 1;
        }
        int i15 = 0;
        int i16 = 0;
        int i17 = 0;
        while (true) {
            int i18 = this.f36363r;
            int[] iArr = this.f36332b;
            if (i15 < 4) {
                int iE = q0.e(bArr, eVar.f35498g, iArr[i15] + 1, 0, iMin);
                if (iE >= 2) {
                    if (iE >= i18) {
                        this.f36369y = i15;
                        k(iE - 1);
                        return iE;
                    }
                    if (iE > i16) {
                        i17 = i15;
                        i16 = iE;
                    }
                }
                i15++;
            } else {
                ve.f fVar = this.B;
                int i19 = fVar.f35504c;
                if (i19 > 0) {
                    int i20 = i19 - 1;
                    i12 = fVar.f35502a[i20];
                    i11 = fVar.f35503b[i20];
                    if (i12 >= i18) {
                        this.f36369y = i11 + 4;
                        k(i12 - 1);
                        return i12;
                    }
                    while (true) {
                        ve.f fVar2 = this.B;
                        int i21 = fVar2.f35504c;
                        if (i21 <= i14) {
                            i10 = 1;
                            break;
                        }
                        int[] iArr2 = fVar2.f35502a;
                        int i22 = i21 - 2;
                        i10 = 1;
                        if (i12 != iArr2[i22] + 1) {
                            break;
                        }
                        int[] iArr3 = fVar2.f35503b;
                        if (iArr3[i22] >= (i11 >>> 7)) {
                            break;
                        }
                        fVar2.f35504c = i21 - 1;
                        int i23 = i21 - 2;
                        i12 = iArr2[i23];
                        i11 = iArr3[i23];
                        i14 = 1;
                    }
                    if (i12 == 2 && i11 >= 128) {
                        i12 = 1;
                    }
                } else {
                    i10 = 1;
                    i11 = 0;
                    i12 = 0;
                }
                if (i16 >= 2 && (i16 + 1 >= i12 || ((i16 + 2 >= i12 && i11 >= 512) || (i16 + 3 >= i12 && i11 >= 32768)))) {
                    this.f36369y = i17;
                    k(i16 - 1);
                    return i16;
                }
                if (i12 < 2 || iMin <= 2) {
                    return i10;
                }
                ve.f fVarI = i();
                this.B = fVarI;
                int i24 = fVarI.f35504c;
                if (i24 > 0) {
                    int i25 = i24 - 1;
                    int i26 = fVarI.f35502a[i25];
                    int i27 = fVarI.f35503b[i25];
                    if (i26 >= i12 && i27 < i11) {
                        return i10;
                    }
                    int i28 = i12 + 1;
                    if ((i26 == i28 && i11 >= (i27 >>> 7)) || i26 > i28) {
                        return i10;
                    }
                    if (i26 + 1 >= i12 && i12 >= 3 && i27 < (i11 >>> 7)) {
                        return i10;
                    }
                }
                int iMax = Math.max(i12 - 1, 2);
                int i29 = 0;
                while (true) {
                    if (i29 >= 4) {
                        this.f36369y = i11 + 4;
                        k(i12 - 2);
                        return i12;
                    }
                    if (q0.e(bArr, eVar.f35498g, iArr[i29] + 1, 0, iMax) == iMax) {
                        return i10;
                    }
                    i29++;
                }
            }
        }
    }
}
