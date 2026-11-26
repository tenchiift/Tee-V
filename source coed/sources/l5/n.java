package l5;

import androidx.appcompat.widget.z;
import com.google.android.exoplayer2.metadata.Metadata;
import java.io.EOFException;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class n {
    public static Metadata a(i iVar, boolean z10) throws Throwable {
        z zVar = z10 ? null : c6.a.f5356b;
        d7.x xVar = new d7.x(10);
        Metadata metadataS = null;
        int i10 = 0;
        while (true) {
            try {
                iVar.f(0, xVar.f21581a, 10);
                xVar.A(0);
                if (xVar.s() != 4801587) {
                    break;
                }
                xVar.B(3);
                int iP = xVar.p();
                int i11 = iP + 10;
                if (metadataS == null) {
                    byte[] bArr = new byte[i11];
                    System.arraycopy(xVar.f21581a, 0, bArr, 0, 10);
                    iVar.f(10, bArr, iP);
                    metadataS = new c6.a(zVar).s(i11, bArr);
                } else {
                    iVar.k(iP);
                }
                i10 += i11;
            } catch (EOFException unused) {
            }
        }
        iVar.d();
        iVar.k(i10);
        if (metadataS == null || metadataS.f9548a.length == 0) {
            return null;
        }
        return metadataS;
    }

    public static p.a b(d7.x xVar) {
        xVar.B(1);
        int iS = xVar.s();
        long j = ((long) xVar.f21582b) + ((long) iS);
        int i10 = iS / 18;
        long[] jArrCopyOf = new long[i10];
        long[] jArrCopyOf2 = new long[i10];
        for (int i11 = 0; i11 < i10; i11++) {
            long jK = xVar.k();
            if (jK == -1) {
                jArrCopyOf = Arrays.copyOf(jArrCopyOf, i11);
                jArrCopyOf2 = Arrays.copyOf(jArrCopyOf2, i11);
                break;
            }
            jArrCopyOf[i11] = jK;
            jArrCopyOf2[i11] = xVar.k();
            xVar.B(2);
        }
        xVar.B((int) (j - ((long) xVar.f21582b)));
        return new p.a(jArrCopyOf, jArrCopyOf2);
    }
}
