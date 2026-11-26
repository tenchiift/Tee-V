package androidx.mediarouter.media;

import j$.util.function.Predicate$CC;
import java.util.function.Predicate;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class m implements Predicate {
    public /* synthetic */ Predicate and(Predicate predicate) {
        return Predicate$CC.$default$and(this, predicate);
    }

    public /* synthetic */ Predicate negate() {
        return Predicate$CC.$default$negate(this);
    }

    public /* synthetic */ Predicate or(Predicate predicate) {
        return Predicate$CC.$default$or(this, predicate);
    }

    @Override // java.util.function.Predicate
    public final boolean test(Object obj) {
        boolean z10 = MediaRoute2ProviderServiceAdapter.f3343f;
        return (((MediaRoute2ProviderServiceAdapter.d) obj).f3359d & 4) == 0;
    }
}
