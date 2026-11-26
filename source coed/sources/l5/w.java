package l5;

import com.google.android.exoplayer2.Format;
import java.io.IOException;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public interface w {

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f27371a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final byte[] f27372b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f27373c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f27374d;

        public a(int i10, int i11, byte[] bArr, int i12) {
            this.f27371a = i10;
            this.f27372b = bArr;
            this.f27373c = i11;
            this.f27374d = i12;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj != null && a.class == obj.getClass()) {
                a aVar = (a) obj;
                if (this.f27371a == aVar.f27371a && this.f27373c == aVar.f27373c && this.f27374d == aVar.f27374d && Arrays.equals(this.f27372b, aVar.f27372b)) {
                    return true;
                }
            }
            return false;
        }

        public final int hashCode() {
            return ((((Arrays.hashCode(this.f27372b) + (this.f27371a * 31)) * 31) + this.f27373c) * 31) + this.f27374d;
        }
    }

    void a(int i10, d7.x xVar);

    void b(Format format);

    void c(int i10, d7.x xVar);

    void d(long j, int i10, int i11, int i12, a aVar);

    int e(c7.g gVar, int i10, boolean z10) throws IOException;
}
