package zc;

/* JADX INFO: loaded from: classes3.dex */
public final class a0 {
    public static final void a(gc.f fVar, Throwable th2) {
        try {
            z zVar = (z) fVar.get(z.a.f37582a);
            if (zVar != null) {
                zVar.handleException(fVar, th2);
            } else {
                androidx.lifecycle.s.k(fVar, th2);
            }
        } catch (Throwable th3) {
            if (th2 != th3) {
                RuntimeException runtimeException = new RuntimeException("Exception while trying to handle coroutine exception", th3);
                a1.h.b(runtimeException, th2);
                th2 = runtimeException;
            }
            androidx.lifecycle.s.k(fVar, th2);
        }
    }
}
