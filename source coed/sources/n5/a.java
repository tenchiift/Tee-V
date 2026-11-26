package n5;

import d7.x;
import java.io.IOException;
import l5.i;
import l5.m;
import l5.p;

/* JADX INFO: loaded from: classes.dex */
public final class a extends l5.a {

    /* JADX INFO: renamed from: n5.a$a, reason: collision with other inner class name */
    public static final class C0285a implements l5.a.f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final p f28797a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f28798b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final m.a f28799c = new m.a();

        public C0285a(p pVar, int i10) {
            this.f28797a = pVar;
            this.f28798b = i10;
        }

        @Override // l5.a.f
        public final l5.a.e a(i iVar, long j) throws IOException {
            long position = iVar.getPosition();
            long jC = c(iVar);
            long jI = iVar.i();
            iVar.k(Math.max(6, this.f28797a.f27344c));
            long jC2 = c(iVar);
            long jI2 = iVar.i();
            if (jC > j || jC2 <= j) {
                return jC2 <= j ? new l5.a.e(-2, jC2, jI2) : new l5.a.e(-1, jC, position);
            }
            return new l5.a.e(0, -9223372036854775807L, jI);
        }

        @Override // l5.a.f
        public final /* synthetic */ void b() {
        }

        public final long c(i iVar) throws IOException {
            m.a aVar;
            p pVar;
            int iL;
            while (true) {
                long jI = iVar.i();
                long length = iVar.getLength() - 6;
                aVar = this.f28799c;
                pVar = this.f28797a;
                if (jI >= length) {
                    break;
                }
                long jI2 = iVar.i();
                byte[] bArr = new byte[2];
                int i10 = 0;
                boolean zA = false;
                iVar.f(0, bArr, 2);
                int i11 = ((bArr[0] & 255) << 8) | (bArr[1] & 255);
                int i12 = this.f28798b;
                if (i11 != i12) {
                    iVar.d();
                    iVar.k((int) (jI2 - iVar.getPosition()));
                } else {
                    x xVar = new x(16);
                    System.arraycopy(bArr, 0, xVar.f21581a, 0, 2);
                    byte[] bArr2 = xVar.f21581a;
                    while (i10 < 14 && (iL = iVar.l(2 + i10, bArr2, 14 - i10)) != -1) {
                        i10 += iL;
                    }
                    xVar.z(i10);
                    iVar.d();
                    iVar.k((int) (jI2 - iVar.getPosition()));
                    zA = m.a(xVar, pVar, i12, aVar);
                }
                if (zA) {
                    break;
                }
                iVar.k(1);
            }
            if (iVar.i() < iVar.getLength() - 6) {
                return aVar.f27339a;
            }
            iVar.k((int) (iVar.getLength() - iVar.i()));
            return pVar.j;
        }
    }
}
