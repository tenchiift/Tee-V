package ed;

import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;

/* JADX INFO: loaded from: classes3.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final z f22531a = new z("CLOSED", 0);

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r5v0, types: [S extends ed.x<S>] */
    /* JADX WARN: Type inference failed for: r5v1, types: [ed.d, ed.x, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r5v2 */
    /* JADX WARN: Type inference failed for: r5v3 */
    public static final <S extends x<S>> Object a(S s10, long j, pc.p<? super Long, ? super S, ? extends S> pVar) {
        while (true) {
            if (s10.f22577c >= j && !s10.d()) {
                return s10;
            }
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = d.f22534a;
            Object obj = atomicReferenceFieldUpdater.get(s10);
            z zVar = f22531a;
            if (obj == zVar) {
                return zVar;
            }
            x xVar = (x) ((d) obj);
            if (xVar == null) {
                xVar = (x) pVar.invoke(Long.valueOf(s10.f22577c + 1), s10);
                do {
                    if (atomicReferenceFieldUpdater.compareAndSet(s10, null, xVar)) {
                        if (s10.d()) {
                            s10.e();
                        }
                    }
                } while (atomicReferenceFieldUpdater.get(s10) == null);
            }
            s10 = xVar;
        }
    }
}
