package m4;

import b5.m;
import c4.b0;

/* JADX INFO: loaded from: classes.dex */
public final class i {

    public static final class a {
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final boolean f28107a;

        public b(boolean z10) {
            this.f28107a = z10;
        }
    }

    public static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f28108a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f28109b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f28110c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f28111d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int f28112e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final byte[] f28113f;

        public c(int i10, long j, int i11, int i12, int i13, byte[] bArr) {
            this.f28108a = i10;
            this.f28109b = j;
            this.f28110c = i11;
            this.f28111d = i12;
            this.f28112e = i13;
            this.f28113f = bArr;
        }
    }

    public static boolean a(int i10, m mVar, boolean z10) throws b0 {
        if (mVar.n() != i10) {
            if (z10) {
                return false;
            }
            throw new b0("expected header type " + Integer.toHexString(i10));
        }
        if (mVar.n() == 118 && mVar.n() == 111 && mVar.n() == 114 && mVar.n() == 98 && mVar.n() == 105 && mVar.n() == 115) {
            return true;
        }
        if (z10) {
            return false;
        }
        throw new b0("expected characters 'vorbis'");
    }
}
