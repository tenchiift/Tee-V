package u8;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f34703a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final float f34704b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f34705c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f34706d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final float f34707e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final float f34708f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f34709g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final float f34710h;

    /* JADX WARN: Code duplicated, block: B:43:0x00cb  */
    /* JADX WARN: Code duplicated, block: B:44:0x00cf  */
    public a(int i10, float f10, float f11, float f12, int i11, float f13, int i12, float f14, int i13, float f15) {
        float fAbs;
        this.f34703a = i10;
        float fG = androidx.appcompat.widget.i.g(f10, f11, f12);
        this.f34704b = fG;
        this.f34705c = i11;
        this.f34707e = f13;
        this.f34706d = i12;
        this.f34708f = f14;
        this.f34709g = i13;
        float f16 = i13;
        float f17 = (f13 * i12) + (f14 * f16);
        float f18 = i11;
        float f19 = f15 - ((fG * f18) + f17);
        if (i11 > 0 && f19 > 0.0f) {
            this.f34704b = Math.min(f19 / f18, f12 - fG) + fG;
        } else if (i11 > 0 && f19 < 0.0f) {
            this.f34704b = Math.max(f19 / f18, f11 - fG) + fG;
        }
        int i14 = this.f34705c;
        float f20 = i14 > 0 ? this.f34704b : 0.0f;
        this.f34704b = f20;
        int i15 = this.f34706d;
        float f21 = i15;
        float f22 = f21 / 2.0f;
        float f23 = (f15 - ((i14 + f22) * (i14 > 0 ? f20 : 0.0f))) / (f22 + f16);
        this.f34708f = f23;
        float f24 = (f20 + f23) / 2.0f;
        this.f34707e = f24;
        if (i15 > 0 && f23 != f14) {
            float f25 = (f14 - f23) * f16;
            float fMin = Math.min(Math.abs(f25), f24 * 0.1f * f21);
            if (f25 > 0.0f) {
                this.f34707e -= fMin / this.f34706d;
                this.f34708f = (fMin / f16) + this.f34708f;
            } else {
                this.f34707e = (fMin / this.f34706d) + this.f34707e;
                this.f34708f -= fMin / f16;
            }
        }
        if (i13 > 0 && this.f34705c > 0 && this.f34706d > 0) {
            float f26 = this.f34708f;
            float f27 = this.f34707e;
            if (f26 <= f27 || f27 <= this.f34704b) {
                fAbs = Float.MAX_VALUE;
            } else {
                fAbs = i10 * Math.abs(f14 - this.f34708f);
            }
        } else if (i13 <= 0 || this.f34705c <= 0 || this.f34708f > this.f34704b) {
            fAbs = i10 * Math.abs(f14 - this.f34708f);
        } else {
            fAbs = Float.MAX_VALUE;
        }
        this.f34710h = fAbs;
    }

    public static a a(float f10, float f11, float f12, float f13, int[] iArr, float f14, int[] iArr2, float f15, int[] iArr3) {
        a aVar = null;
        int i10 = 1;
        for (int i11 : iArr3) {
            int length = iArr2.length;
            int i12 = 0;
            while (i12 < length) {
                int i13 = iArr2[i12];
                int length2 = iArr.length;
                int i14 = 0;
                while (i14 < length2) {
                    int i15 = length;
                    int i16 = i12;
                    int i17 = i10;
                    int i18 = length2;
                    int i19 = i14;
                    a aVar2 = new a(i17, f11, f12, f13, iArr[i14], f14, i13, f15, i11, f10);
                    float f16 = aVar2.f34710h;
                    if (aVar == null || f16 < aVar.f34710h) {
                        if (f16 == 0.0f) {
                            return aVar2;
                        }
                        aVar = aVar2;
                    }
                    int i20 = i17 + 1;
                    i14 = i19 + 1;
                    i12 = i16;
                    i10 = i20;
                    length = i15;
                    length2 = i18;
                }
                i12++;
                i10 = i10;
                length = length;
            }
        }
        return aVar;
    }

    public final String toString() {
        return "Arrangement [priority=" + this.f34703a + ", smallCount=" + this.f34705c + ", smallSize=" + this.f34704b + ", mediumCount=" + this.f34706d + ", mediumSize=" + this.f34707e + ", largeCount=" + this.f34709g + ", largeSize=" + this.f34708f + ", cost=" + this.f34710h + "]";
    }
}
