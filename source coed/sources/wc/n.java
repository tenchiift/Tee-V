package wc;

import java.util.Iterator;
import xc.b.a;

/* JADX INFO: loaded from: classes3.dex */
public final class n implements Iterable, qc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ xc.b f36257a;

    public n(xc.b bVar) {
        this.f36257a = bVar;
    }

    @Override // java.lang.Iterable
    public final Iterator<Object> iterator() {
        return this.f36257a.new a();
    }
}
