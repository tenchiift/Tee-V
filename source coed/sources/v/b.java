package v;

import ag.w;
import com.applovin.impl.sdk.utils.JsonUtils;
import dc.s;
import java.lang.reflect.Array;
import java.util.Collection;
import java.util.ConcurrentModificationException;
import java.util.Iterator;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class b<E> implements Collection<E>, Set<E>, qc.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int[] f34863a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Object[] f34864b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f34865c;

    public final class a extends c<E> {
        public a() {
            super(b.this.f34865c);
        }

        @Override // v.c
        public final E a(int i10) {
            return (E) b.this.f34864b[i10];
        }

        @Override // v.c
        public final void b(int i10) {
            b.this.a(i10);
        }
    }

    public b(int i10) {
        this.f34863a = w.a.f36036a;
        this.f34864b = w.a.f36037b;
        if (i10 > 0) {
            this.f34863a = new int[i10];
            this.f34864b = new Object[i10];
        }
    }

    public final E a(int i10) {
        int i11 = this.f34865c;
        Object[] objArr = this.f34864b;
        E e10 = (E) objArr[i10];
        if (i11 <= 1) {
            clear();
            return e10;
        }
        int i12 = i11 - 1;
        int[] iArr = this.f34863a;
        if (iArr.length <= 8 || i11 >= iArr.length / 3) {
            if (i10 < i12) {
                int i13 = i10 + 1;
                a8.d.a(i10, i13, i11, iArr, iArr);
                Object[] objArr2 = this.f34864b;
                a8.d.b(i10, i13, i11, objArr2, objArr2);
            }
            this.f34864b[i12] = null;
        } else {
            int i14 = i11 > 8 ? i11 + (i11 >> 1) : 8;
            int[] iArr2 = new int[i14];
            this.f34863a = iArr2;
            this.f34864b = new Object[i14];
            if (i10 > 0) {
                System.arraycopy(iArr, 0, iArr2, 0, i10);
                a8.d.d(0, i10, 6, objArr, this.f34864b);
            }
            if (i10 < i12) {
                int i15 = i10 + 1;
                a8.d.a(i10, i15, i11, iArr, this.f34863a);
                a8.d.b(i10, i15, i11, objArr, this.f34864b);
            }
        }
        if (i11 != this.f34865c) {
            throw new ConcurrentModificationException();
        }
        this.f34865c = i12;
        return e10;
    }

    @Override // java.util.Collection, java.util.Set
    public final boolean add(E e10) {
        int i10;
        int iE;
        int i11 = this.f34865c;
        if (e10 == null) {
            iE = w.e(this, null, 0);
            i10 = 0;
        } else {
            int iHashCode = e10.hashCode();
            i10 = iHashCode;
            iE = w.e(this, e10, iHashCode);
        }
        if (iE >= 0) {
            return false;
        }
        int i12 = ~iE;
        int[] iArr = this.f34863a;
        if (i11 >= iArr.length) {
            int i13 = 8;
            if (i11 >= 8) {
                i13 = (i11 >> 1) + i11;
            } else if (i11 < 4) {
                i13 = 4;
            }
            Object[] objArr = this.f34864b;
            int[] iArr2 = new int[i13];
            this.f34863a = iArr2;
            this.f34864b = new Object[i13];
            if (i11 != this.f34865c) {
                throw new ConcurrentModificationException();
            }
            if (iArr2.length != 0) {
                System.arraycopy(iArr, 0, iArr2, 0, iArr.length);
                a8.d.d(0, objArr.length, 6, objArr, this.f34864b);
            }
        }
        if (i12 < i11) {
            int[] iArr3 = this.f34863a;
            int i14 = i12 + 1;
            a8.d.a(i14, i12, i11, iArr3, iArr3);
            Object[] objArr2 = this.f34864b;
            a8.d.b(i14, i12, i11, objArr2, objArr2);
        }
        int i15 = this.f34865c;
        if (i11 == i15) {
            int[] iArr4 = this.f34863a;
            if (i12 < iArr4.length) {
                iArr4[i12] = i10;
                this.f34864b[i12] = e10;
                this.f34865c = i15 + 1;
                return true;
            }
        }
        throw new ConcurrentModificationException();
    }

    @Override // java.util.Collection, java.util.Set
    public final boolean addAll(Collection<? extends E> collection) {
        int size = collection.size() + this.f34865c;
        int i10 = this.f34865c;
        int[] iArr = this.f34863a;
        boolean zAdd = false;
        if (iArr.length < size) {
            Object[] objArr = this.f34864b;
            int[] iArr2 = new int[size];
            this.f34863a = iArr2;
            this.f34864b = new Object[size];
            if (i10 > 0) {
                System.arraycopy(iArr, 0, iArr2, 0, i10);
                a8.d.d(0, this.f34865c, 6, objArr, this.f34864b);
            }
        }
        if (this.f34865c != i10) {
            throw new ConcurrentModificationException();
        }
        Iterator<? extends E> it = collection.iterator();
        while (it.hasNext()) {
            zAdd |= add(it.next());
        }
        return zAdd;
    }

    @Override // java.util.Collection, java.util.Set
    public final void clear() {
        if (this.f34865c != 0) {
            this.f34863a = w.a.f36036a;
            this.f34864b = w.a.f36037b;
            this.f34865c = 0;
        }
        if (this.f34865c != 0) {
            throw new ConcurrentModificationException();
        }
    }

    @Override // java.util.Collection, java.util.Set
    public final boolean contains(Object obj) {
        return (obj == null ? w.e(this, null, 0) : w.e(this, obj, obj.hashCode())) >= 0;
    }

    @Override // java.util.Collection, java.util.Set
    public final boolean containsAll(Collection<? extends Object> collection) {
        Iterator<? extends Object> it = collection.iterator();
        while (it.hasNext()) {
            if (!contains(it.next())) {
                return false;
            }
        }
        return true;
    }

    @Override // java.util.Collection, java.util.Set
    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof Set) || this.f34865c != ((Set) obj).size()) {
            return false;
        }
        try {
            int i10 = this.f34865c;
            for (int i11 = 0; i11 < i10; i11++) {
                if (!((Set) obj).contains(this.f34864b[i11])) {
                    return false;
                }
            }
            return true;
        } catch (ClassCastException | NullPointerException unused) {
            return false;
        }
    }

    @Override // java.util.Collection, java.util.Set
    public final int hashCode() {
        int[] iArr = this.f34863a;
        int i10 = this.f34865c;
        int i11 = 0;
        for (int i12 = 0; i12 < i10; i12++) {
            i11 += iArr[i12];
        }
        return i11;
    }

    @Override // java.util.Collection, java.util.Set
    public final boolean isEmpty() {
        return this.f34865c <= 0;
    }

    @Override // java.util.Collection, java.lang.Iterable, java.util.Set
    public final Iterator<E> iterator() {
        return new a();
    }

    @Override // java.util.Collection, java.util.Set
    public final boolean remove(Object obj) {
        int iE = obj == null ? w.e(this, null, 0) : w.e(this, obj, obj.hashCode());
        if (iE < 0) {
            return false;
        }
        a(iE);
        return true;
    }

    @Override // java.util.Collection, java.util.Set
    public final boolean removeAll(Collection<? extends Object> collection) {
        Iterator<? extends Object> it = collection.iterator();
        boolean zRemove = false;
        while (it.hasNext()) {
            zRemove |= remove(it.next());
        }
        return zRemove;
    }

    @Override // java.util.Collection, java.util.Set
    public final boolean retainAll(Collection<? extends Object> collection) {
        boolean z10 = false;
        for (int i10 = this.f34865c - 1; -1 < i10; i10--) {
            if (!s.U(collection, this.f34864b[i10])) {
                a(i10);
                z10 = true;
            }
        }
        return z10;
    }

    @Override // java.util.Collection, java.util.Set
    public final int size() {
        return this.f34865c;
    }

    @Override // java.util.Collection, java.util.Set
    public final Object[] toArray() {
        return a8.d.g(this.f34864b, 0, this.f34865c);
    }

    @Override // java.util.Collection, java.util.Set
    public final <T> T[] toArray(T[] tArr) {
        int i10 = this.f34865c;
        if (tArr.length < i10) {
            tArr = (T[]) ((Object[]) Array.newInstance(tArr.getClass().getComponentType(), i10));
        } else if (tArr.length > i10) {
            tArr[i10] = null;
        }
        a8.d.b(0, 0, this.f34865c, this.f34864b, tArr);
        return tArr;
    }

    public final String toString() {
        if (isEmpty()) {
            return JsonUtils.EMPTY_JSON;
        }
        StringBuilder sb2 = new StringBuilder(this.f34865c * 14);
        sb2.append('{');
        int i10 = this.f34865c;
        for (int i11 = 0; i11 < i10; i11++) {
            if (i11 > 0) {
                sb2.append(", ");
            }
            Object obj = this.f34864b[i11];
            if (obj != this) {
                sb2.append(obj);
            } else {
                sb2.append("(this Set)");
            }
        }
        sb2.append('}');
        return sb2.toString();
    }
}
