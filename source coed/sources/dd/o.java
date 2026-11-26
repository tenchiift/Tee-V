package dd;

import cc.r;
import kotlin.jvm.internal.d0;

/* JADX INFO: loaded from: classes3.dex */
public final class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final pc.q<cd.e<Object>, Object, gc.d<? super r>, Object> f21805a;

    public /* synthetic */ class a extends kotlin.jvm.internal.k implements pc.q<cd.e<? super Object>, Object, gc.d<? super r>, Object> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final a f21806a = new a(3, cd.e.class, "emit", "emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", 0);

        @Override // pc.q
        public final Object invoke(Object obj, Object obj2, Object obj3) {
            return ((cd.e) obj).emit(obj2, (gc.d) obj3);
        }
    }

    static {
        a aVar = a.f21806a;
        d0.b(3, aVar);
        f21805a = aVar;
    }
}
