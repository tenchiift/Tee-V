package v5;

import d7.g0;
import d7.j0;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class a0 extends l5.a {

    public static final class a implements l5.a.f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final g0 f35018a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final d7.x f35019b = new d7.x();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f35020c;

        public a(int i10, g0 g0Var) {
            this.f35020c = i10;
            this.f35018a = g0Var;
        }

        @Override // l5.a.f
        public final l5.a.e a(l5.i iVar, long j) throws IOException {
            long j10;
            long position = iVar.getPosition();
            int iMin = (int) Math.min(112800, iVar.getLength() - position);
            d7.x xVar = this.f35019b;
            xVar.x(iMin);
            iVar.f(0, xVar.f21581a, iMin);
            int i10 = xVar.f21583c;
            long j11 = -1;
            long j12 = -1;
            long j13 = -9223372036854775807L;
            while (true) {
                if (xVar.a() < 188) {
                    j10 = -9223372036854775807L;
                    break;
                }
                byte[] bArr = xVar.f21581a;
                int i11 = xVar.f21582b;
                while (true) {
                    if (i11 >= i10) {
                        j10 = -9223372036854775807L;
                        break;
                    }
                    j10 = -9223372036854775807L;
                    if (bArr[i11] == 71) {
                        break;
                    }
                    i11++;
                }
                int i12 = i11 + 188;
                if (i12 > i10) {
                    break;
                }
                long jB = nc.f.b(xVar, i11, this.f35020c);
                if (jB != j10) {
                    long jB2 = this.f35018a.b(jB);
                    if (jB2 > j) {
                        return j13 == j10 ? new l5.a.e(-1, jB2, position) : new l5.a.e(0, -9223372036854775807L, position + j12);
                    }
                    if (100000 + jB2 > j) {
                        return new l5.a.e(0, -9223372036854775807L, position + ((long) i11));
                    }
                    j13 = jB2;
                    j12 = i11;
                }
                xVar.A(i12);
                j11 = i12;
            }
            return j13 != j10 ? new l5.a.e(-2, j13, position + j11) : l5.a.e.f27311d;
        }

        @Override // l5.a.f
        public final void b() {
            byte[] bArr = j0.f21518f;
            d7.x xVar = this.f35019b;
            xVar.getClass();
            xVar.y(bArr.length, bArr);
        }
    }
}
