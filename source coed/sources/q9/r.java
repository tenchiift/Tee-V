package q9;

import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.ListIterator;
import java.util.RandomAccess;
import org.checkerframework.checker.nullness.compatqual.NullableDecl;

/* JADX INFO: loaded from: classes.dex */
public abstract class r<E> extends p<E> implements List<E>, RandomAccess {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final b f31581b = new b(l0.f31543e, 0);

    public static final class a<E> extends p.a<E> {
        public a() {
            a4.b.g(4, "initialCapacity");
            this.f31573a = new Object[4];
            this.f31574b = 0;
        }

        public final void b(Object obj) {
            obj.getClass();
            int i10 = this.f31574b + 1;
            Object[] objArr = this.f31573a;
            if (objArr.length < i10) {
                this.f31573a = Arrays.copyOf(objArr, p.b.a(objArr.length, i10));
                this.f31575c = false;
            } else if (this.f31575c) {
                this.f31573a = (Object[]) objArr.clone();
                this.f31575c = false;
            }
            Object[] objArr2 = this.f31573a;
            int i11 = this.f31574b;
            this.f31574b = i11 + 1;
            objArr2[i11] = obj;
        }

        public final l0 c() {
            this.f31575c = true;
            return r.G(this.f31574b, this.f31573a);
        }
    }

    public static class b<E> extends q9.a<E> {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final r<E> f31582c;

        public b(r<E> rVar, int i10) {
            super(rVar.size(), i10);
            this.f31582c = rVar;
        }

        @Override // q9.a
        public final E a(int i10) {
            return this.f31582c.get(i10);
        }
    }

    public class c extends r<E> {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final transient int f31583c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final transient int f31584d;

        public c(int i10, int i11) {
            this.f31583c = i10;
            this.f31584d = i11;
        }

        @Override // q9.p
        public final int A() {
            return r.this.C() + this.f31583c + this.f31584d;
        }

        @Override // q9.p
        public final int C() {
            return r.this.C() + this.f31583c;
        }

        @Override // q9.p
        public final boolean E() {
            return true;
        }

        @Override // q9.r, java.util.List
        /* JADX INFO: renamed from: L, reason: merged with bridge method [inline-methods] */
        public final r<E> subList(int i10, int i11) {
            p9.g.d(i10, i11, this.f31584d);
            int i12 = this.f31583c;
            return r.this.subList(i10 + i12, i11 + i12);
        }

        @Override // java.util.List
        public final E get(int i10) {
            p9.g.b(i10, this.f31584d);
            return r.this.get(i10 + this.f31583c);
        }

        @Override // q9.r, q9.p, java.util.AbstractCollection, java.util.Collection, java.lang.Iterable
        public final Iterator iterator() {
            return listIterator(0);
        }

        @Override // q9.r, java.util.List
        public final ListIterator listIterator() {
            return listIterator(0);
        }

        @Override // q9.r, java.util.List
        public final /* bridge */ /* synthetic */ ListIterator listIterator(int i10) {
            return listIterator(i10);
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
        public final int size() {
            return this.f31584d;
        }

        @Override // q9.p
        public final Object[] x() {
            return r.this.x();
        }
    }

    public static l0 G(int i10, Object[] objArr) {
        return i10 == 0 ? l0.f31543e : new l0(i10, objArr);
    }

    public static <E> r<E> H(Collection<? extends E> collection) {
        if (!(collection instanceof p)) {
            Object[] array = collection.toArray();
            a1.h.e(array);
            return G(array.length, array);
        }
        r<E> rVarU = ((p) collection).u();
        if (!rVarU.E()) {
            return rVarU;
        }
        Object[] array2 = rVarU.toArray(p.f31572a);
        return G(array2.length, array2);
    }

    public static l0 J(Long l10, Long l11, Long l12, Long l13, Long l14) {
        Object[] objArr = {l10, l11, l12, l13, l14};
        a1.h.e(objArr);
        return G(5, objArr);
    }

    public static l0 K(Object obj) {
        Object[] objArr = {obj};
        a1.h.e(objArr);
        return G(1, objArr);
    }

    @Override // q9.p
    /* JADX INFO: renamed from: F */
    public final v0<E> iterator() {
        return listIterator(0);
    }

    @Override // java.util.List
    /* JADX INFO: renamed from: I, reason: merged with bridge method [inline-methods] */
    public final b listIterator(int i10) {
        p9.g.c(i10, size());
        return isEmpty() ? f31581b : new b(this, i10);
    }

    @Override // java.util.List
    /* JADX INFO: renamed from: L */
    public r<E> subList(int i10, int i11) {
        p9.g.d(i10, i11, size());
        int i12 = i11 - i10;
        if (i12 == size()) {
            return this;
        }
        return i12 == 0 ? l0.f31543e : new c(i10, i12);
    }

    @Override // java.util.List
    @Deprecated
    public final void add(int i10, E e10) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.List
    @Deprecated
    public final boolean addAll(int i10, Collection<? extends E> collection) {
        throw new UnsupportedOperationException();
    }

    @Override // q9.p, java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final boolean contains(@NullableDecl Object obj) {
        return indexOf(obj) >= 0;
    }

    @Override // java.util.Collection, java.util.List
    public final boolean equals(@NullableDecl Object obj) {
        if (obj != this) {
            if (obj instanceof List) {
                List list = (List) obj;
                int size = size();
                if (size == list.size()) {
                    if (!(list instanceof RandomAccess)) {
                        Iterator<E> it = iterator();
                        Iterator<E> it2 = list.iterator();
                        while (it.hasNext()) {
                            if (it2.hasNext() && p9.e.a(it.next(), it2.next())) {
                            }
                        }
                        return !it2.hasNext();
                    }
                    for (int i10 = 0; i10 < size; i10++) {
                        if (p9.e.a(get(i10), list.get(i10))) {
                        }
                    }
                }
            }
            return false;
        }
        return true;
    }

    @Override // java.util.Collection, java.util.List
    public final int hashCode() {
        int size = size();
        int i10 = 1;
        for (int i11 = 0; i11 < size; i11++) {
            i10 = ~(~(get(i11).hashCode() + (i10 * 31)));
        }
        return i10;
    }

    @Override // java.util.List
    public final int indexOf(@NullableDecl Object obj) {
        if (obj == null) {
            return -1;
        }
        int size = size();
        for (int i10 = 0; i10 < size; i10++) {
            if (obj.equals(get(i10))) {
                return i10;
            }
        }
        return -1;
    }

    @Override // q9.p, java.util.AbstractCollection, java.util.Collection, java.lang.Iterable
    public Iterator iterator() {
        return listIterator(0);
    }

    @Override // java.util.List
    public final int lastIndexOf(@NullableDecl Object obj) {
        if (obj == null) {
            return -1;
        }
        for (int size = size() - 1; size >= 0; size--) {
            if (obj.equals(get(size))) {
                return size;
            }
        }
        return -1;
    }

    @Override // java.util.List
    public ListIterator listIterator() {
        return listIterator(0);
    }

    @Override // java.util.List
    @Deprecated
    public final E remove(int i10) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.List
    @Deprecated
    public final E set(int i10, E e10) {
        throw new UnsupportedOperationException();
    }

    @Override // q9.p
    public final r<E> u() {
        return this;
    }

    @Override // q9.p
    public int v(int i10, Object[] objArr) {
        int size = size();
        for (int i11 = 0; i11 < size; i11++) {
            objArr[i10 + i11] = get(i11);
        }
        return i10 + size;
    }
}
