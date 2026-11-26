package g4;

import java.util.Arrays;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class c implements f4.c, j6.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23117a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f23118b;

    public c() {
        this.f23117a = 2;
        this.f23118b = new HashMap();
    }

    public c(int i10, int[] iArr) {
        this.f23117a = 3;
        int length = iArr.length;
        int i11 = 0;
        while (true) {
            if (i11 >= length) {
                i11 = -1;
                break;
            } else if (iArr[i11] != 0) {
                break;
            } else {
                i11++;
            }
        }
        i11 = i11 < 0 ? 0 : i11;
        int length2 = (iArr.length - i11) + i10;
        int[] iArr2 = new int[length2];
        for (int i12 = 0; i12 < length2; i12++) {
            iArr2[i12] = 0;
        }
        this.f23118b = iArr2;
        int length3 = iArr.length - i11;
        for (int i13 = 0; i13 < length3; i13++) {
            iArr2[i13] = iArr[i11 + i13];
        }
    }

    public /* synthetic */ c(Object obj, int i10) {
        this.f23117a = i10;
        this.f23118b = obj;
    }

    @Override // j6.c
    public long a(long j) {
        return 0L;
    }

    @Override // f4.c
    public int b(long j, long j10) {
        return 0;
    }

    @Override // j6.c
    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public long mo250b(long j, long j10) {
        return 0L;
    }

    @Override // f4.c
    public boolean c() {
        switch (this.f23117a) {
        }
        return true;
    }

    @Override // f4.c
    public int d() {
        return 0;
    }

    @Override // j6.c
    /* JADX INFO: renamed from: d, reason: collision with other method in class */
    public long mo251d() {
        return 0L;
    }

    @Override // j6.c
    public long e(long j, long j10) {
        return j10;
    }

    @Override // j6.c
    public long f(long j, long j10) {
        return 0L;
    }

    @Override // f4.c
    public long g(int i10, long j) {
        return j;
    }

    @Override // f4.c
    public g h(int i10) {
        return (g) this.f23118b;
    }

    @Override // j6.c
    public long i(long j, long j10) {
        return -9223372036854775807L;
    }

    @Override // j6.c
    public k6.i j(long j) {
        return (k6.i) this.f23118b;
    }

    @Override // j6.c
    public long k(long j) {
        return 1L;
    }

    @Override // f4.c
    public int l(long j) {
        return 0;
    }

    @Override // f4.c
    public long m(int i10) {
        return 0L;
    }

    @Override // j6.c
    public long n(long j, long j10) {
        return 1L;
    }

    public c o(c cVar) {
        int[] iArr = (int[]) this.f23118b;
        int length = iArr.length;
        int[] iArr2 = (int[]) cVar.f23118b;
        if (length - iArr2.length < 0) {
            return this;
        }
        int i10 = iArr[0];
        int[] iArr3 = zb.i.f37459b;
        int i11 = iArr3[i10] - iArr3[iArr2[0]];
        int[] iArrCopyOf = Arrays.copyOf(iArr, iArr.length);
        int length2 = iArr2.length;
        int i12 = 0;
        int i13 = 0;
        while (i12 < length2) {
            int i14 = iArr2[i12];
            iArrCopyOf[i13] = zb.i.a(zb.i.f37459b[i14] + i11) ^ iArrCopyOf[i13];
            i12++;
            i13++;
        }
        return new c(0, iArrCopyOf).o(cVar);
    }
}
