package androidx.mediarouter.media;

import j$.util.function.Function$CC;
import java.util.function.Function;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class i implements Function {
    public /* synthetic */ Function andThen(Function function) {
        return Function$CC.$default$andThen(this, function);
    }

    @Override // java.util.function.Function
    public final Object apply(Object obj) {
        n nVar = (n) obj;
        boolean z10 = MediaRoute2ProviderServiceAdapter.f3343f;
        return nVar;
    }

    public /* synthetic */ Function compose(Function function) {
        return Function$CC.$default$compose(this, function);
    }
}
