package ve;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final int[] f35475i = new int[256];

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f35476a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int[] f35477b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int[] f35478c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int[] f35479d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f35480e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f35481f = 0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f35482g = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f35483h = 0;

    static {
        for (int i10 = 0; i10 < 256; i10++) {
            int i11 = i10;
            for (int i12 = 0; i12 < 8; i12++) {
                i11 = (i11 & 1) != 0 ? (i11 >>> 1) ^ (-306674912) : i11 >>> 1;
            }
            f35475i[i10] = i11;
        }
    }

    public c(int i10, qe.a aVar) {
        this.f35477b = aVar.b(1024, true);
        this.f35478c = aVar.b(65536, true);
        int i11 = i10 - 1;
        int i12 = i11 | (i11 >>> 1);
        int i13 = i12 | (i12 >>> 2);
        int i14 = i13 | (i13 >>> 4);
        int i15 = ((i14 | (i14 >>> 8)) >>> 1) | 65535;
        i15 = i15 > 16777216 ? i15 >>> 1 : i15;
        int i16 = i15 + 1;
        this.f35480e = i16;
        this.f35479d = aVar.b(i16, true);
        this.f35476a = i15;
    }

    public final void a(int i10, byte[] bArr) {
        int i11 = bArr[i10] & 255;
        int[] iArr = f35475i;
        int i12 = iArr[i11] ^ (bArr[i10 + 1] & 255);
        this.f35481f = i12 & 1023;
        int i13 = i12 ^ ((bArr[i10 + 2] & 255) << 8);
        this.f35482g = 65535 & i13;
        this.f35483h = ((iArr[bArr[i10 + 3] & 255] << 5) ^ i13) & this.f35476a;
    }

    public final void b(int i10) {
        this.f35477b[this.f35481f] = i10;
        this.f35478c[this.f35482g] = i10;
        this.f35479d[this.f35483h] = i10;
    }
}
