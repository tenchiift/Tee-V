package c7;

import c5.c1;
import java.io.FileNotFoundException;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class s implements w {
    public final w.b a(w.a aVar, w.c cVar) {
        IOException iOException = cVar.f5508a;
        if (!(iOException instanceof u.c)) {
            return null;
        }
        int i10 = ((u.c) iOException).f5496b;
        if (i10 != 403 && i10 != 404 && i10 != 410 && i10 != 416 && i10 != 500 && i10 != 503) {
            return null;
        }
        if (aVar.a(1)) {
            return new w.b(1, 300000L);
        }
        if (aVar.a(2)) {
            return new w.b(2, 60000L);
        }
        return null;
    }

    public final int b(int i10) {
        return i10 == 7 ? 6 : 3;
    }

    public final long c(w.c cVar) {
        IOException iOException = cVar.f5508a;
        if ((iOException instanceof c1) || (iOException instanceof FileNotFoundException) || (iOException instanceof u.a) || (iOException instanceof x.g)) {
            return -9223372036854775807L;
        }
        return Math.min((cVar.f5509b - 1) * 1000, 5000);
    }
}
