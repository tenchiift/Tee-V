package wc;

import java.util.Iterator;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: loaded from: classes3.dex */
public final class a implements h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final AtomicReference<h<T>> f36231a;

    public a(h<? extends T> hVar) {
        this.f36231a = new AtomicReference<>(hVar);
    }

    @Override // wc.h
    public final Iterator<T> iterator() {
        h hVar = (h) this.f36231a.getAndSet(null);
        if (hVar != null) {
            return hVar.iterator();
        }
        throw new IllegalStateException("This sequence can be consumed only once.");
    }
}
