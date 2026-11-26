package b1;

import java.io.IOException;
import pc.l;

/* JADX INFO: loaded from: classes.dex */
public final class b implements a1.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final l<a1.a, T> f4402a;

    /* JADX WARN: Multi-variable type inference failed */
    public b(l<? super a1.a, ? extends T> lVar) {
        this.f4402a = lVar;
    }

    @Override // a1.b
    public final Object a(a1.a aVar) throws IOException {
        return this.f4402a.invoke(aVar);
    }
}
