package wc;

import java.util.Iterator;

/* JADX INFO: loaded from: classes3.dex */
public final class t implements h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final h<T> f36277a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final pc.l<T, R> f36278b;

    /* JADX INFO: Add missing generic type declarations: [R] */
    public static final class a<R> implements Iterator<R>, qc.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Iterator<T> f36279a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ t<T, R> f36280b;

        public a(t<T, R> tVar) {
            this.f36280b = tVar;
            this.f36279a = tVar.f36277a.iterator();
        }

        @Override // java.util.Iterator
        public final boolean hasNext() {
            return this.f36279a.hasNext();
        }

        @Override // java.util.Iterator
        public final R next() {
            return (R) this.f36280b.f36278b.invoke(this.f36279a.next());
        }

        @Override // java.util.Iterator
        public final void remove() {
            throw new UnsupportedOperationException("Operation is not supported for read-only collection");
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public t(h<? extends T> hVar, pc.l<? super T, ? extends R> lVar) {
        this.f36277a = hVar;
        this.f36278b = lVar;
    }

    @Override // wc.h
    public final Iterator<R> iterator() {
        return new a(this);
    }
}
