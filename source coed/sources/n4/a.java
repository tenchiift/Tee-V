package n4;

import com.applovin.shadow.okio.Utf8;
import com.google.android.exoplayer.MediaFormat;

/* JADX INFO: loaded from: classes.dex */
public final class a extends e {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f28609b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final b5.l f28610c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final b5.m f28611d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f28612e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f28613f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f28614g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f28615h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public MediaFormat f28616i;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f28617k;

    public a(i4.m mVar, boolean z10) {
        super(mVar);
        this.f28609b = z10;
        byte[] bArr = new byte[8];
        this.f28610c = new b5.l(bArr, 8);
        this.f28611d = new b5.m(bArr);
        this.f28612e = 0;
    }

    @Override // n4.e
    public final void a(b5.m mVar) {
        int i10;
        int i11;
        int i12;
        MediaFormat mediaFormatF;
        int i13;
        while (mVar.a() > 0) {
            int i14 = this.f28612e;
            b5.m mVar2 = this.f28611d;
            if (i14 != 0) {
                i4.m mVar3 = this.f28644a;
                if (i14 == 1) {
                    byte[] bArr = mVar2.f4523a;
                    int iMin = Math.min(mVar.a(), 8 - this.f28613f);
                    mVar.c(this.f28613f, bArr, iMin);
                    int i15 = this.f28613f + iMin;
                    this.f28613f = i15;
                    if (i15 == 8) {
                        MediaFormat mediaFormat = this.f28616i;
                        boolean z10 = this.f28609b;
                        int[] iArr = b5.a.f4445b;
                        b5.l lVar = this.f28610c;
                        if (mediaFormat == null) {
                            int[] iArr2 = b5.a.f4447d;
                            if (z10) {
                                lVar.l(32);
                                int iF = lVar.f(2);
                                if (iF == 3) {
                                    i13 = b5.a.f4446c[lVar.f(2)];
                                } else {
                                    lVar.l(2);
                                    i13 = iArr[iF];
                                }
                                mediaFormatF = MediaFormat.f(null, "audio/eac3", -1, -1, -1L, iArr2[lVar.f(3)] + (lVar.e() ? 1 : 0), i13, null, null, -1);
                            } else {
                                lVar.l(32);
                                int iF2 = lVar.f(2);
                                lVar.l(14);
                                int iF3 = lVar.f(3);
                                if ((iF3 & 1) != 0 && iF3 != 1) {
                                    lVar.l(2);
                                }
                                if ((iF3 & 4) != 0) {
                                    lVar.l(2);
                                }
                                if (iF3 == 2) {
                                    lVar.l(2);
                                }
                                mediaFormatF = MediaFormat.f(null, "audio/ac3", -1, -1, -1L, iArr2[iF3] + (lVar.e() ? 1 : 0), iArr[iF2], null, null, -1);
                            }
                            this.f28616i = mediaFormatF;
                            mVar3.h(mediaFormatF);
                        }
                        int i16 = 6;
                        if (z10) {
                            byte[] bArr2 = lVar.f4519b;
                            i11 = (((bArr2[2] & 7) << 8) + (bArr2[3] & 255) + 1) * 2;
                        } else {
                            byte b10 = lVar.f4519b[4];
                            int i17 = (b10 & 192) >> 6;
                            int i18 = b10 & Utf8.REPLACEMENT_BYTE;
                            int i19 = iArr[i17];
                            if (i19 == 44100) {
                                i10 = ((i18 % 2) + b5.a.f4449f[i18 / 2]) * 2;
                            } else {
                                int i20 = b5.a.f4448e[i18 / 2];
                                i10 = i19 == 32000 ? i20 * 6 : i20 * 4;
                            }
                            i11 = i10;
                        }
                        this.j = i11;
                        if (z10) {
                            byte b11 = lVar.f4519b[4];
                            if (((b11 & 192) >> 6) != 3) {
                                i16 = b5.a.f4444a[(b11 & 48) >> 4];
                            }
                            i12 = i16 * 256;
                        } else {
                            i12 = 1536;
                        }
                        this.f28615h = (int) ((((long) i12) * 1000000) / ((long) this.f28616i.f9401r));
                        mVar2.w(0);
                        mVar3.i(8, mVar2);
                        this.f28612e = 2;
                    }
                } else if (i14 == 2) {
                    int iMin2 = Math.min(mVar.a(), this.j - this.f28613f);
                    mVar3.i(iMin2, mVar);
                    int i21 = this.f28613f + iMin2;
                    this.f28613f = i21;
                    int i22 = this.j;
                    if (i21 == i22) {
                        this.f28644a.g(this.f28617k, 1, i22, 0, null);
                        this.f28617k += this.f28615h;
                        this.f28612e = 0;
                    }
                }
            } else {
                while (mVar.a() > 0) {
                    if (this.f28614g) {
                        int iN = mVar.n();
                        if (iN == 119) {
                            this.f28614g = false;
                            this.f28612e = 1;
                            byte[] bArr3 = mVar2.f4523a;
                            bArr3[0] = 11;
                            bArr3[1] = 119;
                            this.f28613f = 2;
                            break;
                        }
                        this.f28614g = iN == 11;
                    } else {
                        this.f28614g = mVar.n() == 11;
                    }
                }
            }
        }
    }

    @Override // n4.e
    public final void b() {
    }

    @Override // n4.e
    public final void c(long j, boolean z10) {
        this.f28617k = j;
    }

    @Override // n4.e
    public final void d() {
        this.f28612e = 0;
        this.f28613f = 0;
        this.f28614g = false;
    }
}
