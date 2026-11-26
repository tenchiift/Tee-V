package n4;

import com.google.android.exoplayer.MediaFormat;

/* JADX INFO: loaded from: classes.dex */
public final class d extends e {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b5.m f28636b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f28637c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f28638d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f28639e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public long f28640f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public MediaFormat f28641g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f28642h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f28643i;

    public d(i4.m mVar) {
        super(mVar);
        byte[] bArr = new byte[15];
        this.f28636b = new b5.m(bArr);
        bArr[0] = 127;
        bArr[1] = -2;
        bArr[2] = -128;
        bArr[3] = 1;
        this.f28637c = 0;
    }

    @Override // n4.e
    public final void a(b5.m mVar) {
        while (mVar.a() > 0) {
            int i10 = this.f28637c;
            if (i10 != 0) {
                i4.m mVar2 = this.f28644a;
                if (i10 == 1) {
                    b5.m mVar3 = this.f28636b;
                    byte[] bArr = mVar3.f4523a;
                    int iMin = Math.min(mVar.a(), 15 - this.f28638d);
                    mVar.c(this.f28638d, bArr, iMin);
                    int i11 = this.f28638d + iMin;
                    this.f28638d = i11;
                    if (i11 == 15) {
                        byte[] bArr2 = mVar3.f4523a;
                        if (this.f28641g == null) {
                            int length = bArr2.length;
                            b5.l lVar = b5.c.f4456d;
                            lVar.f4519b = bArr2;
                            lVar.f4520c = 0;
                            lVar.f4521d = 0;
                            lVar.f4522e = length;
                            lVar.l(60);
                            int i12 = b5.c.f4453a[lVar.f(6)];
                            int i13 = b5.c.f4454b[lVar.f(4)];
                            int iF = lVar.f(5);
                            int i14 = iF >= 29 ? -1 : (b5.c.f4455c[iF] * 1000) / 2;
                            lVar.l(10);
                            MediaFormat mediaFormatF = MediaFormat.f(null, "audio/vnd.dts", i14, -1, -1L, i12 + (lVar.f(2) > 0 ? 1 : 0), i13, null, null, -1);
                            this.f28641g = mediaFormatF;
                            mVar2.h(mediaFormatF);
                        }
                        byte b10 = bArr2[5];
                        this.f28642h = (((b10 & 2) << 12) | ((bArr2[6] & 255) << 4) | ((bArr2[7] & 240) >> 4)) + 1;
                        this.f28640f = (int) ((((long) (((((bArr2[4] & 1) << 6) | ((b10 & 252) >> 2)) + 1) * 32)) * 1000000) / ((long) this.f28641g.f9401r));
                        mVar3.w(0);
                        mVar2.i(15, mVar3);
                        this.f28637c = 2;
                    }
                } else if (i10 == 2) {
                    int iMin2 = Math.min(mVar.a(), this.f28642h - this.f28638d);
                    mVar2.i(iMin2, mVar);
                    int i15 = this.f28638d + iMin2;
                    this.f28638d = i15;
                    int i16 = this.f28642h;
                    if (i15 == i16) {
                        this.f28644a.g(this.f28643i, 1, i16, 0, null);
                        this.f28643i += this.f28640f;
                        this.f28637c = 0;
                    }
                }
            } else {
                while (mVar.a() > 0) {
                    int i17 = this.f28639e << 8;
                    this.f28639e = i17;
                    int iN = i17 | mVar.n();
                    this.f28639e = iN;
                    if (iN == 2147385345) {
                        this.f28639e = 0;
                        this.f28638d = 4;
                        this.f28637c = 1;
                        break;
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
        this.f28643i = j;
    }

    @Override // n4.e
    public final void d() {
        this.f28637c = 0;
        this.f28638d = 0;
        this.f28639e = 0;
    }
}
