package j$.util.concurrent;

import j$.util.Objects;
import java.util.concurrent.ConcurrentMap;
import java.util.function.BiFunction;

/* JADX INFO: renamed from: j$.util.concurrent.ConcurrentMap$-EL, reason: invalid class name */
/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class ConcurrentMap$EL {
    public static void replaceAll(ConcurrentMap concurrentMap, BiFunction biFunction) {
        boolean z10 = concurrentMap instanceof u;
        if (z10) {
            ((u) concurrentMap).replaceAll(biFunction);
            return;
        }
        Objects.requireNonNull(biFunction);
        t tVar = new t(0, concurrentMap, biFunction);
        if (z10) {
            ((u) concurrentMap).forEach(tVar);
        } else {
            j$.com.android.tools.r8.a.i(concurrentMap, tVar);
        }
    }
}
