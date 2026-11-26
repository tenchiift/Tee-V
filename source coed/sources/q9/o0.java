package q9;

import java.io.Serializable;

/* JADX INFO: loaded from: classes.dex */
public final class o0 extends k0 implements Serializable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final o0 f31571a = new o0();

    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        Comparable comparable = (Comparable) obj;
        Comparable comparable2 = (Comparable) obj2;
        comparable.getClass();
        if (comparable == comparable2) {
            return 0;
        }
        return comparable2.compareTo(comparable);
    }

    @Override // q9.k0
    public final <S extends Comparable> k0<S> k() {
        return j0.f31520a;
    }

    public final String toString() {
        return "Ordering.natural().reverse()";
    }
}
