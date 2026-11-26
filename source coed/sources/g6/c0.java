package g6;

import java.util.Arrays;
import java.util.Random;

/* JADX INFO: loaded from: classes.dex */
public interface c0 {

    public static class a implements c0 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Random f23177a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int[] f23178b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int[] f23179c;

        public a() {
            this(new Random());
        }

        public a(Random random) {
            this(new int[0], random);
        }

        public a(int[] iArr, Random random) {
            this.f23178b = iArr;
            this.f23177a = random;
            this.f23179c = new int[iArr.length];
            for (int i10 = 0; i10 < iArr.length; i10++) {
                this.f23179c[iArr[i10]] = i10;
            }
        }

        @Override // g6.c0
        public final a a(int i10) {
            int[] iArr = this.f23178b;
            int[] iArr2 = new int[iArr.length - i10];
            int i11 = 0;
            for (int i12 = 0; i12 < iArr.length; i12++) {
                int i13 = iArr[i12];
                if (i13 < 0 || i13 >= i10) {
                    int i14 = i12 - i11;
                    if (i13 >= 0) {
                        i13 -= i10;
                    }
                    iArr2[i14] = i13;
                } else {
                    i11++;
                }
            }
            return new a(iArr2, new Random(this.f23177a.nextLong()));
        }

        @Override // g6.c0
        public final int b(int i10) {
            int i11 = this.f23179c[i10] - 1;
            if (i11 >= 0) {
                return this.f23178b[i11];
            }
            return -1;
        }

        @Override // g6.c0
        public final int c(int i10) {
            int i11 = this.f23179c[i10] + 1;
            int[] iArr = this.f23178b;
            if (i11 < iArr.length) {
                return iArr[i11];
            }
            return -1;
        }

        @Override // g6.c0
        public final int d() {
            int[] iArr = this.f23178b;
            if (iArr.length > 0) {
                return iArr[iArr.length - 1];
            }
            return -1;
        }

        @Override // g6.c0
        public final a e() {
            return new a(new Random(this.f23177a.nextLong()));
        }

        @Override // g6.c0
        public final int f() {
            int[] iArr = this.f23178b;
            if (iArr.length > 0) {
                return iArr[0];
            }
            return -1;
        }

        @Override // g6.c0
        public final a g(int i10) {
            int[] iArr;
            Random random;
            int[] iArr2 = new int[i10];
            int[] iArr3 = new int[i10];
            int i11 = 0;
            while (true) {
                iArr = this.f23178b;
                random = this.f23177a;
                if (i11 >= i10) {
                    break;
                }
                iArr2[i11] = random.nextInt(iArr.length + 1);
                int i12 = i11 + 1;
                int iNextInt = random.nextInt(i12);
                iArr3[i11] = iArr3[iNextInt];
                iArr3[iNextInt] = i11;
                i11 = i12;
            }
            Arrays.sort(iArr2);
            int[] iArr4 = new int[iArr.length + i10];
            int i13 = 0;
            int i14 = 0;
            for (int i15 = 0; i15 < iArr.length + i10; i15++) {
                if (i13 >= i10 || i14 != iArr2[i13]) {
                    int i16 = i14 + 1;
                    int i17 = iArr[i14];
                    iArr4[i15] = i17;
                    if (i17 >= 0) {
                        iArr4[i15] = i17 + i10;
                    }
                    i14 = i16;
                } else {
                    iArr4[i15] = iArr3[i13];
                    i13++;
                }
            }
            return new a(iArr4, new Random(random.nextLong()));
        }

        @Override // g6.c0
        public final int getLength() {
            return this.f23178b.length;
        }
    }

    a a(int i10);

    int b(int i10);

    int c(int i10);

    int d();

    a e();

    int f();

    a g(int i10);

    int getLength();
}
