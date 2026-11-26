package n4;

import android.util.Log;
import android.util.Pair;
import com.google.android.exoplayer.MediaFormat;
import java.util.Arrays;
import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
public final class c extends e {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final byte[] f28623o = {73, 68, 51};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b5.l f28624b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final b5.m f28625c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final i4.m f28626d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f28627e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f28628f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f28629g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f28630h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f28631i;
    public long j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f28632k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f28633l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public i4.m f28634m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f28635n;

    public c(i4.m mVar, i4.m mVar2) {
        super(mVar);
        this.f28626d = mVar2;
        mVar2.h(new MediaFormat(null, "application/id3", -1, -1, -1L, -1, -1, -1, -1.0f, -1, -1, null, Long.MAX_VALUE, null, false, -1, -1, -1, -1, -1, null, -1, null));
        this.f28624b = new b5.l(new byte[7], 7);
        this.f28625c = new b5.m(Arrays.copyOf(f28623o, 10));
        this.f28627e = 0;
        this.f28628f = 0;
        this.f28629g = 256;
    }

    @Override // n4.e
    public final void a(b5.m mVar) {
        while (mVar.a() > 0) {
            int i10 = this.f28627e;
            b5.m mVar2 = this.f28625c;
            if (i10 == 0) {
                byte[] bArr = mVar.f4523a;
                int i11 = mVar.f4524b;
                int i12 = mVar.f4525c;
                while (true) {
                    if (i11 >= i12) {
                        mVar.w(i11);
                        break;
                    }
                    int i13 = i11 + 1;
                    byte b10 = bArr[i11];
                    int i14 = b10 & 255;
                    int i15 = this.f28629g;
                    if (i15 == 512 && i14 >= 240 && i14 != 255) {
                        this.f28630h = (b10 & 1) == 0;
                        this.f28627e = 2;
                        this.f28628f = 0;
                        mVar.w(i13);
                        break;
                    }
                    int i16 = i15 | i14;
                    if (i16 == 329) {
                        this.f28629g = 768;
                    } else if (i16 == 511) {
                        this.f28629g = 512;
                    } else if (i16 == 836) {
                        this.f28629g = 1024;
                    } else {
                        if (i16 == 1075) {
                            this.f28627e = 1;
                            this.f28628f = 3;
                            this.f28632k = 0;
                            mVar2.w(0);
                            mVar.w(i13);
                            break;
                        }
                        if (i15 != 256) {
                            this.f28629g = 256;
                        }
                    }
                    i11 = i13;
                }
            } else if (i10 == 1) {
                byte[] bArr2 = mVar2.f4523a;
                int iMin = Math.min(mVar.a(), 10 - this.f28628f);
                mVar.c(this.f28628f, bArr2, iMin);
                int i17 = this.f28628f + iMin;
                this.f28628f = i17;
                if (i17 == 10) {
                    i4.m mVar3 = this.f28626d;
                    mVar3.i(10, mVar2);
                    mVar2.w(6);
                    int iM = mVar2.m() + 10;
                    this.f28627e = 3;
                    this.f28628f = 10;
                    this.f28634m = mVar3;
                    this.f28635n = 0L;
                    this.f28632k = iM;
                }
            } else if (i10 == 2) {
                int i18 = this.f28630h ? 7 : 5;
                b5.l lVar = this.f28624b;
                byte[] bArr3 = lVar.f4519b;
                int iMin2 = Math.min(mVar.a(), i18 - this.f28628f);
                mVar.c(this.f28628f, bArr3, iMin2);
                int i19 = this.f28628f + iMin2;
                this.f28628f = i19;
                if (i19 == i18) {
                    lVar.i(0);
                    boolean z10 = this.f28631i;
                    i4.m mVar4 = this.f28644a;
                    if (z10) {
                        lVar.l(10);
                    } else {
                        int iF = lVar.f(2) + 1;
                        if (iF != 2) {
                            Log.w("AdtsReader", "Detected audio object type: " + iF + ", but assuming AAC LC.");
                            iF = 2;
                        }
                        int iF2 = lVar.f(4);
                        lVar.l(1);
                        byte[] bArr4 = {(byte) (((iF << 3) & 248) | ((iF2 >> 1) & 7)), (byte) (((iF2 << 7) & 128) | ((lVar.f(3) << 3) & 120))};
                        Pair<Integer, Integer> pairA = b5.b.a(bArr4);
                        MediaFormat mediaFormatF = MediaFormat.f(null, "audio/mp4a-latm", -1, -1, -1L, ((Integer) pairA.second).intValue(), ((Integer) pairA.first).intValue(), Collections.singletonList(bArr4), null, -1);
                        this.j = 1024000000 / ((long) mediaFormatF.f9401r);
                        mVar4.h(mediaFormatF);
                        this.f28631i = true;
                    }
                    lVar.l(4);
                    int iF3 = lVar.f(13);
                    int i20 = iF3 - 7;
                    if (this.f28630h) {
                        i20 = iF3 - 9;
                    }
                    long j = this.j;
                    this.f28627e = 3;
                    this.f28628f = 0;
                    this.f28634m = mVar4;
                    this.f28635n = j;
                    this.f28632k = i20;
                }
            } else if (i10 == 3) {
                int iMin3 = Math.min(mVar.a(), this.f28632k - this.f28628f);
                this.f28634m.i(iMin3, mVar);
                int i21 = this.f28628f + iMin3;
                this.f28628f = i21;
                int i22 = this.f28632k;
                if (i21 == i22) {
                    this.f28634m.g(this.f28633l, 1, i22, 0, null);
                    this.f28633l += this.f28635n;
                    this.f28627e = 0;
                    this.f28628f = 0;
                    this.f28629g = 256;
                }
            }
        }
    }

    @Override // n4.e
    public final void b() {
    }

    @Override // n4.e
    public final void c(long j, boolean z10) {
        this.f28633l = j;
    }

    @Override // n4.e
    public final void d() {
        this.f28627e = 0;
        this.f28628f = 0;
        this.f28629g = 256;
    }
}
