package v5;

import d7.g0;
import d7.j0;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class u extends l5.a {

    public static final class a implements l5.a.f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final g0 f35311a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final d7.x f35312b = new d7.x();

        public a(g0 g0Var) {
            this.f35311a = g0Var;
        }

        /* JADX WARN: Code duplicated, block: B:40:0x00e5  */
        @Override // l5.a.f
        public final l5.a.e a(l5.i iVar, long j) throws IOException {
            int iD;
            long position = iVar.getPosition();
            int iMin = (int) Math.min(20000L, iVar.getLength() - position);
            d7.x xVar = this.f35312b;
            xVar.x(iMin);
            iVar.f(0, xVar.f21581a, iMin);
            int i10 = -1;
            long j10 = -9223372036854775807L;
            int i11 = -1;
            while (xVar.a() >= 4) {
                if (u.d(xVar.f21582b, xVar.f21581a) != 442) {
                    xVar.B(1);
                } else {
                    xVar.B(4);
                    long jC = v.c(xVar);
                    if (jC != -9223372036854775807L) {
                        long jB = this.f35311a.b(jC);
                        if (jB > j) {
                            return j10 == -9223372036854775807L ? new l5.a.e(-1, jB, position) : new l5.a.e(0, -9223372036854775807L, position + ((long) i11));
                        }
                        if (jB + 100000 > j) {
                            return new l5.a.e(0, -9223372036854775807L, position + ((long) xVar.f21582b));
                        }
                        j10 = jB;
                        i11 = xVar.f21582b;
                    }
                    int i12 = xVar.f21583c;
                    if (xVar.a() >= 10) {
                        xVar.B(9);
                        int iQ = xVar.q() & 7;
                        if (xVar.a() >= iQ) {
                            xVar.B(iQ);
                            if (xVar.a() >= 4) {
                                if (u.d(xVar.f21582b, xVar.f21581a) != 443) {
                                    while (xVar.a() >= 4) {
                                        iD = u.d(xVar.f21582b, xVar.f21581a);
                                        if (iD == 442) {
                                            break;
                                        }
                                        break;
                                    }
                                }
                                xVar.B(4);
                                int iV = xVar.v();
                                if (xVar.a() < iV) {
                                    xVar.A(i12);
                                } else {
                                    xVar.B(iV);
                                    while (xVar.a() >= 4) {
                                        iD = u.d(xVar.f21582b, xVar.f21581a);
                                        if (iD == 442 || iD == 441 || (iD >>> 8) != 1) {
                                            break;
                                        }
                                        xVar.B(4);
                                        if (xVar.a() < 2) {
                                            xVar.A(i12);
                                            break;
                                        }
                                        xVar.A(Math.min(xVar.f21583c, xVar.f21582b + xVar.v()));
                                    }
                                }
                            } else {
                                xVar.A(i12);
                            }
                        } else {
                            xVar.A(i12);
                        }
                    } else {
                        xVar.A(i12);
                    }
                    i10 = xVar.f21582b;
                }
            }
            return j10 != -9223372036854775807L ? new l5.a.e(-2, j10, position + ((long) i10)) : l5.a.e.f27311d;
        }

        @Override // l5.a.f
        public final void b() {
            byte[] bArr = j0.f21518f;
            d7.x xVar = this.f35312b;
            xVar.getClass();
            xVar.y(bArr.length, bArr);
        }
    }

    public static int d(int i10, byte[] bArr) {
        return (bArr[i10 + 3] & 255) | ((bArr[i10] & 255) << 24) | ((bArr[i10 + 1] & 255) << 16) | ((bArr[i10 + 2] & 255) << 8);
    }
}
