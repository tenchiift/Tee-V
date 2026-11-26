package j$.util;

import java.util.Iterator;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
public final class m implements Iterator, z {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24989a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Iterator f24990b;

    public m(n nVar) {
        this.f24990b = nVar.f24991a.iterator();
    }

    public m(t tVar) {
        this.f24990b = tVar.f24991a.iterator();
    }

    @Override // java.util.Iterator, j$.util.z
    public final void forEachRemaining(Consumer consumer) {
        switch (this.f24989a) {
            case 0:
                e.q(this.f24990b, consumer);
                break;
            default:
                e.q(this.f24990b, new q(0, consumer));
                break;
        }
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        switch (this.f24989a) {
            case 0:
                break;
        }
        return this.f24990b.hasNext();
    }

    @Override // java.util.Iterator
    public final Object next() {
        switch (this.f24989a) {
            case 0:
                return this.f24990b.next();
            default:
                return new r((java.util.Map.Entry) this.f24990b.next());
        }
    }

    @Override // java.util.Iterator
    public final void remove() {
        switch (this.f24989a) {
            case 0:
                throw new UnsupportedOperationException();
            default:
                throw new UnsupportedOperationException();
        }
    }
}
