package gc;

import java.io.Serializable;
import pc.p;

/* JADX INFO: loaded from: classes3.dex */
public final class g implements f, Serializable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final g f23466a = new g();

    @Override // gc.f
    public final <R> R fold(R r10, p<? super R, ? super f.b, ? extends R> pVar) {
        return r10;
    }

    @Override // gc.f
    public final <E extends f.b> E get(f.c<E> cVar) {
        return null;
    }

    public final int hashCode() {
        return 0;
    }

    @Override // gc.f
    public final f minusKey(f.c<?> cVar) {
        return this;
    }

    @Override // gc.f
    public final f plus(f fVar) {
        return fVar;
    }

    public final String toString() {
        return "EmptyCoroutineContext";
    }
}
