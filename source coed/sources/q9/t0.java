package q9;

/* JADX INFO: loaded from: classes.dex */
public final class t0 extends v {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final transient E f31593d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public transient int f31594e;

    public t0(E e10) {
        e10.getClass();
        this.f31593d = e10;
    }

    public t0(E e10, int i10) {
        this.f31593d = e10;
        this.f31594e = i10;
    }

    @Override // q9.p
    public final boolean E() {
        return false;
    }

    @Override // q9.p
    /* JADX INFO: renamed from: F */
    public final v0<E> iterator() {
        return new x(this.f31593d);
    }

    @Override // q9.v
    public final r<E> K() {
        return r.K(this.f31593d);
    }

    @Override // q9.v
    public final boolean O() {
        return this.f31594e != 0;
    }

    @Override // q9.p, java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final boolean contains(Object obj) {
        return this.f31593d.equals(obj);
    }

    @Override // q9.v, java.util.Collection, java.util.Set
    public final int hashCode() {
        int i10 = this.f31594e;
        if (i10 != 0) {
            return i10;
        }
        int iHashCode = this.f31593d.hashCode();
        this.f31594e = iHashCode;
        return iHashCode;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final int size() {
        return 1;
    }

    @Override // java.util.AbstractCollection
    public final String toString() {
        return "[" + this.f31593d.toString() + ']';
    }

    @Override // q9.p
    public final int v(int i10, Object[] objArr) {
        objArr[i10] = this.f31593d;
        return i10 + 1;
    }
}
