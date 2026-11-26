package gc;

import ah.g0;
import kotlin.jvm.internal.l;
import pc.p;

/* JADX INFO: loaded from: classes3.dex */
public interface f {

    public static final class a {
        public static f a(f fVar, f fVar2) {
            return fVar2 == g.f23466a ? fVar : (f) fVar2.fold(fVar, new g0(2));
        }
    }

    public interface b extends f {

        public static final class a {
            /* JADX WARN: Multi-variable type inference failed */
            public static <E extends b> E a(b bVar, c<E> cVar) {
                if (l.a(bVar.getKey(), cVar)) {
                    return bVar;
                }
                return null;
            }

            public static f b(b bVar, c<?> cVar) {
                return l.a(bVar.getKey(), cVar) ? g.f23466a : bVar;
            }
        }

        c<?> getKey();
    }

    public interface c<E extends b> {
    }

    <R> R fold(R r10, p<? super R, ? super b, ? extends R> pVar);

    <E extends b> E get(c<E> cVar);

    f minusKey(c<?> cVar);

    f plus(f fVar);
}
