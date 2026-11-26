package q9;

import org.checkerframework.checker.nullness.compatqual.NullableDecl;

/* JADX INFO: loaded from: classes.dex */
public final class n0 extends v {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final n0<Object> f31564i = new n0(0, 0, 0, new Object[0], null);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final transient Object[] f31565d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final transient Object[] f31566e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final transient int f31567f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final transient int f31568g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final transient int f31569h;

    public n0(int i10, int i11, int i12, Object[] objArr, Object[] objArr2) {
        this.f31565d = objArr;
        this.f31566e = objArr2;
        this.f31567f = i11;
        this.f31568g = i10;
        this.f31569h = i12;
    }

    @Override // q9.p
    public final int A() {
        return this.f31569h;
    }

    @Override // q9.p
    public final int C() {
        return 0;
    }

    @Override // q9.p
    public final boolean E() {
        return false;
    }

    @Override // q9.p
    /* JADX INFO: renamed from: F */
    public final v0<E> iterator() {
        return u().listIterator(0);
    }

    @Override // q9.v
    public final r<E> K() {
        return r.G(this.f31569h, this.f31565d);
    }

    @Override // q9.p, java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final boolean contains(@NullableDecl Object obj) {
        Object[] objArr;
        if (obj == null || (objArr = this.f31566e) == null) {
            return false;
        }
        int iP = a4.c.p(obj.hashCode());
        while (true) {
            int i10 = iP & this.f31567f;
            Object obj2 = objArr[i10];
            if (obj2 == null) {
                return false;
            }
            if (obj2.equals(obj)) {
                return true;
            }
            iP = i10 + 1;
        }
    }

    @Override // q9.v, java.util.Collection, java.util.Set
    public final int hashCode() {
        return this.f31568g;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final int size() {
        return this.f31569h;
    }

    @Override // q9.p
    public final int v(int i10, Object[] objArr) {
        Object[] objArr2 = this.f31565d;
        int i11 = this.f31569h;
        System.arraycopy(objArr2, 0, objArr, i10, i11);
        return i10 + i11;
    }

    @Override // q9.p
    public final Object[] x() {
        return this.f31565d;
    }
}
