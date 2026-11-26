package nc;

import cc.r;
import d7.x;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.Reader;
import java.io.StringWriter;
import java.util.Iterator;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class f {
    public static final void a(Reader reader, l lVar) throws IOException {
        BufferedReader bufferedReader = reader instanceof BufferedReader ? (BufferedReader) reader : new BufferedReader(reader, 8192);
        try {
            Iterator it = new wc.a(new e(bufferedReader)).iterator();
            while (it.hasNext()) {
                lVar.invoke(it.next());
            }
            r rVar = r.f5602a;
            bufferedReader.close();
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                jd.a.c(bufferedReader, th2);
                throw th3;
            }
        }
    }

    public static long b(x xVar, int i10, int i11) {
        xVar.A(i10);
        if (xVar.a() < 5) {
            return -9223372036854775807L;
        }
        int iD = xVar.d();
        if ((8388608 & iD) != 0 || ((2096896 & iD) >> 8) != i11 || (iD & 32) == 0 || xVar.q() < 7 || xVar.a() < 7 || (xVar.q() & 16) != 16) {
            return -9223372036854775807L;
        }
        byte[] bArr = new byte[6];
        xVar.c(0, bArr, 6);
        return ((((long) bArr[0]) & 255) << 25) | ((((long) bArr[1]) & 255) << 17) | ((((long) bArr[2]) & 255) << 9) | ((((long) bArr[3]) & 255) << 1) | ((255 & ((long) bArr[4])) >> 7);
    }

    public static final String c(Reader reader) throws IOException {
        StringWriter stringWriter = new StringWriter();
        char[] cArr = new char[8192];
        int i10 = reader.read(cArr);
        while (i10 >= 0) {
            stringWriter.write(cArr, 0, i10);
            i10 = reader.read(cArr);
        }
        return stringWriter.toString();
    }
}
