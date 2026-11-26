package m4;

import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final byte[] f28088a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f28089b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f28090c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f28091d;

    public g(byte[] bArr) {
        int length = bArr.length;
        this.f28088a = bArr;
        this.f28089b = length * 8;
    }

    public final boolean a() {
        return b(1) == 1;
    }

    public final int b(int i10) {
        int iMin;
        int i11;
        a1.h.f(((this.f28090c * 8) + this.f28091d) + i10 <= this.f28089b);
        if (i10 == 0) {
            return 0;
        }
        int i12 = this.f28091d;
        byte[] bArr = this.f28088a;
        if (i12 != 0) {
            iMin = Math.min(i10, 8 - i12);
            int i13 = SnappyFramed.STREAM_IDENTIFIER_FLAG >>> (8 - iMin);
            int i14 = this.f28090c;
            byte b10 = bArr[i14];
            int i15 = this.f28091d;
            i11 = i13 & (b10 >>> i15);
            int i16 = i15 + iMin;
            this.f28091d = i16;
            if (i16 == 8) {
                this.f28090c = i14 + 1;
                this.f28091d = 0;
            }
        } else {
            iMin = 0;
            i11 = 0;
        }
        int i17 = i10 - iMin;
        if (i17 > 7) {
            int i18 = i17 / 8;
            for (int i19 = 0; i19 < i18; i19++) {
                int i20 = this.f28090c;
                this.f28090c = i20 + 1;
                i11 = (int) (((long) i11) | ((((long) bArr[i20]) & 255) << iMin));
                iMin += 8;
            }
        }
        if (i10 <= iMin) {
            return i11;
        }
        int i21 = i10 - iMin;
        int i22 = (((SnappyFramed.STREAM_IDENTIFIER_FLAG >>> (8 - i21)) & bArr[this.f28090c]) << iMin) | i11;
        this.f28091d += i21;
        return i22;
    }

    public final void c(int i10) {
        a1.h.f(((this.f28090c * 8) + this.f28091d) + i10 <= this.f28089b);
        int i11 = (i10 / 8) + this.f28090c;
        this.f28090c = i11;
        int i12 = (i10 % 8) + this.f28091d;
        this.f28091d = i12;
        if (i12 > 7) {
            this.f28090c = i11 + 1;
            this.f28091d = i12 - 8;
        }
    }
}
