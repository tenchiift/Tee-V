package l5;

import c5.c1;

/* JADX INFO: loaded from: classes.dex */
public final class x {

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String[] f27375a;

        public a(String[] strArr) {
            this.f27375a = strArr;
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final boolean f27376a;

        public b(boolean z10) {
            this.f27376a = z10;
        }
    }

    public static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f27377a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f27378b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f27379c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f27380d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int f27381e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final int f27382f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final byte[] f27383g;

        public c(int i10, int i11, int i12, int i13, int i14, int i15, byte[] bArr) {
            this.f27377a = i10;
            this.f27378b = i11;
            this.f27379c = i12;
            this.f27380d = i13;
            this.f27381e = i14;
            this.f27382f = i15;
            this.f27383g = bArr;
        }
    }

    public static a a(d7.x xVar, boolean z10, boolean z11) throws c1 {
        if (z10) {
            b(3, xVar, false);
        }
        xVar.o((int) xVar.h(), p9.c.f30913c);
        long jH = xVar.h();
        String[] strArr = new String[(int) jH];
        for (int i10 = 0; i10 < jH; i10++) {
            strArr[i10] = xVar.o((int) xVar.h(), p9.c.f30913c);
        }
        if (z11 && (xVar.q() & 1) == 0) {
            throw c1.a(null, "framing bit expected to be set");
        }
        return new a(strArr);
    }

    public static boolean b(int i10, d7.x xVar, boolean z10) throws c1 {
        if (xVar.a() < 7) {
            if (z10) {
                return false;
            }
            throw c1.a(null, "too short header: " + xVar.a());
        }
        if (xVar.q() != i10) {
            if (z10) {
                return false;
            }
            throw c1.a(null, "expected header type " + Integer.toHexString(i10));
        }
        if (xVar.q() == 118 && xVar.q() == 111 && xVar.q() == 114 && xVar.q() == 98 && xVar.q() == 105 && xVar.q() == 115) {
            return true;
        }
        if (z10) {
            return false;
        }
        throw c1.a(null, "expected characters 'vorbis'");
    }
}
