package w5;

import d7.j0;
import d7.p;
import d7.x;
import java.io.IOException;
import l5.i;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f36134a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f36135b;

        public a(int i10, long j) {
            this.f36134a = i10;
            this.f36135b = j;
        }

        public static a a(i iVar, x xVar) throws IOException {
            iVar.f(0, xVar.f21581a, 8);
            xVar.A(0);
            return new a(xVar.d(), xVar.h());
        }
    }

    public static b a(i iVar) throws IOException {
        long j;
        byte[] bArr;
        iVar.getClass();
        x xVar = new x(16);
        if (a.a(iVar, xVar).f36134a != 1380533830) {
            return null;
        }
        iVar.f(0, xVar.f21581a, 4);
        xVar.A(0);
        int iD = xVar.d();
        if (iD != 1463899717) {
            p.b("WavHeaderReader", "Unsupported RIFF format: " + iD);
            return null;
        }
        a aVarA = a.a(iVar, xVar);
        while (true) {
            j = aVarA.f36135b;
            if (aVarA.f36134a == 1718449184) {
                break;
            }
            iVar.k((int) j);
            aVarA = a.a(iVar, xVar);
        }
        d7.a.d(j >= 16);
        iVar.f(0, xVar.f21581a, 16);
        xVar.A(0);
        int iJ = xVar.j();
        int iJ2 = xVar.j();
        int i10 = xVar.i();
        xVar.i();
        int iJ3 = xVar.j();
        int iJ4 = xVar.j();
        int i11 = ((int) j) - 16;
        if (i11 > 0) {
            bArr = new byte[i11];
            iVar.f(0, bArr, i11);
        } else {
            bArr = j0.f21518f;
        }
        return new b(iJ, iJ2, i10, iJ3, iJ4, bArr);
    }
}
