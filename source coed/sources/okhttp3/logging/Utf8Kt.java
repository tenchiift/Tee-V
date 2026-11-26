package okhttp3.logging;

import java.io.EOFException;
import vd.e;

/* JADX INFO: loaded from: classes3.dex */
public final class Utf8Kt {
    public static final boolean isProbablyUtf8(e eVar) {
        try {
            e eVar2 = new e();
            long j = eVar.f35400b;
            long j10 = 64;
            if (j <= 64) {
                j10 = j;
            }
            eVar.h(0L, eVar2, j10);
            for (int i10 = 0; i10 < 16 && !eVar2.exhausted(); i10++) {
                int utf8CodePoint = eVar2.readUtf8CodePoint();
                if (Character.isISOControl(utf8CodePoint) && !Character.isWhitespace(utf8CodePoint)) {
                    return false;
                }
            }
            return true;
        } catch (EOFException unused) {
        }
    }
}
