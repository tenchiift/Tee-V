package ec;

import ag.h0;
import java.io.Serializable;
import java.util.AbstractList;
import java.util.Arrays;
import java.util.Collection;
import java.util.ConcurrentModificationException;
import java.util.Iterator;
import java.util.List;
import java.util.ListIterator;
import java.util.NoSuchElementException;
import java.util.RandomAccess;
import kotlin.jvm.internal.l;

/* JADX INFO: loaded from: classes3.dex */
public final class b<E> extends dc.f<E> implements RandomAccess, Serializable {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final b f22479d;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public E[] f22480a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f22481b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f22482c;

    public static final class a<E> extends dc.f<E> implements RandomAccess, Serializable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public E[] f22483a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f22484b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f22485c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final a<E> f22486d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final b<E> f22487e;

        /* JADX INFO: renamed from: ec.b$a$a, reason: collision with other inner class name */
        public static final class C0218a<E> implements ListIterator<E>, qc.a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final a<E> f22488a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public int f22489b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public int f22490c = -1;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public int f22491d;

            public C0218a(a<E> aVar, int i10) {
                this.f22488a = aVar;
                this.f22489b = i10;
                this.f22491d = ((AbstractList) aVar).modCount;
            }

            public final void a() {
                if (((AbstractList) this.f22488a.f22487e).modCount != this.f22491d) {
                    throw new ConcurrentModificationException();
                }
            }

            @Override // java.util.ListIterator
            public final void add(E e10) {
                a();
                int i10 = this.f22489b;
                this.f22489b = i10 + 1;
                a<E> aVar = this.f22488a;
                aVar.add(i10, e10);
                this.f22490c = -1;
                this.f22491d = ((AbstractList) aVar).modCount;
            }

            @Override // java.util.ListIterator, java.util.Iterator
            public final boolean hasNext() {
                return this.f22489b < this.f22488a.f22485c;
            }

            @Override // java.util.ListIterator
            public final boolean hasPrevious() {
                return this.f22489b > 0;
            }

            @Override // java.util.ListIterator, java.util.Iterator
            public final E next() {
                a();
                int i10 = this.f22489b;
                a<E> aVar = this.f22488a;
                if (i10 >= aVar.f22485c) {
                    throw new NoSuchElementException();
                }
                this.f22489b = i10 + 1;
                this.f22490c = i10;
                return aVar.f22483a[aVar.f22484b + i10];
            }

            @Override // java.util.ListIterator
            public final int nextIndex() {
                return this.f22489b;
            }

            @Override // java.util.ListIterator
            public final E previous() {
                a();
                int i10 = this.f22489b;
                if (i10 <= 0) {
                    throw new NoSuchElementException();
                }
                int i11 = i10 - 1;
                this.f22489b = i11;
                this.f22490c = i11;
                a<E> aVar = this.f22488a;
                return aVar.f22483a[aVar.f22484b + i11];
            }

            @Override // java.util.ListIterator
            public final int previousIndex() {
                return this.f22489b - 1;
            }

            @Override // java.util.ListIterator, java.util.Iterator
            public final void remove() {
                a();
                int i10 = this.f22490c;
                if (i10 == -1) {
                    throw new IllegalStateException("Call next() or previous() before removing element from the iterator.");
                }
                a<E> aVar = this.f22488a;
                aVar.w(i10);
                this.f22489b = this.f22490c;
                this.f22490c = -1;
                this.f22491d = ((AbstractList) aVar).modCount;
            }

            @Override // java.util.ListIterator
            public final void set(E e10) {
                a();
                int i10 = this.f22490c;
                if (i10 == -1) {
                    throw new IllegalStateException("Call next() or previous() before replacing element from the iterator.");
                }
                this.f22488a.set(i10, e10);
            }
        }

        public a(E[] eArr, int i10, int i11, a<E> aVar, b<E> bVar) {
            this.f22483a = eArr;
            this.f22484b = i10;
            this.f22485c = i11;
            this.f22486d = aVar;
            this.f22487e = bVar;
            ((AbstractList) this).modCount = ((AbstractList) bVar).modCount;
        }

        public final void A() {
            if (((AbstractList) this.f22487e).modCount != ((AbstractList) this).modCount) {
                throw new ConcurrentModificationException();
            }
        }

        public final void C() {
            if (this.f22487e.f22482c) {
                throw new UnsupportedOperationException();
            }
        }

        public final E D(int i10) {
            E eC;
            ((AbstractList) this).modCount++;
            a<E> aVar = this.f22486d;
            if (aVar != null) {
                eC = aVar.D(i10);
            } else {
                b bVar = b.f22479d;
                eC = this.f22487e.C(i10);
            }
            this.f22485c--;
            return eC;
        }

        public final void E(int i10, int i11) {
            if (i11 > 0) {
                ((AbstractList) this).modCount++;
            }
            a<E> aVar = this.f22486d;
            if (aVar != null) {
                aVar.E(i10, i11);
            } else {
                b bVar = b.f22479d;
                this.f22487e.D(i10, i11);
            }
            this.f22485c -= i11;
        }

        public final int F(int i10, int i11, Collection<? extends E> collection, boolean z10) {
            int iE;
            a<E> aVar = this.f22486d;
            if (aVar != null) {
                iE = aVar.F(i10, i11, collection, z10);
            } else {
                b bVar = b.f22479d;
                iE = this.f22487e.E(i10, i11, collection, z10);
            }
            if (iE > 0) {
                ((AbstractList) this).modCount++;
            }
            this.f22485c -= iE;
            return iE;
        }

        @Override // java.util.AbstractList, java.util.List
        public final void add(int i10, E e10) {
            C();
            A();
            dc.d.a aVar = dc.d.Companion;
            int i11 = this.f22485c;
            aVar.getClass();
            dc.d.a.b(i10, i11);
            z(this.f22484b + i10, e10);
        }

        @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
        public final boolean add(E e10) {
            C();
            A();
            z(this.f22484b + this.f22485c, e10);
            return true;
        }

        @Override // java.util.AbstractList, java.util.List
        public final boolean addAll(int i10, Collection<? extends E> collection) {
            C();
            A();
            dc.d.a aVar = dc.d.Companion;
            int i11 = this.f22485c;
            aVar.getClass();
            dc.d.a.b(i10, i11);
            int size = collection.size();
            y(this.f22484b + i10, collection, size);
            return size > 0;
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
        public final boolean addAll(Collection<? extends E> collection) {
            C();
            A();
            int size = collection.size();
            y(this.f22484b + this.f22485c, collection, size);
            return size > 0;
        }

        @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
        public final void clear() {
            C();
            A();
            E(this.f22484b, this.f22485c);
        }

        @Override // java.util.AbstractList, java.util.Collection, java.util.List
        public final boolean equals(Object obj) {
            A();
            if (obj == this) {
                return true;
            }
            if (obj instanceof List) {
                List list = (List) obj;
                E[] eArr = this.f22483a;
                int i10 = this.f22485c;
                if (i10 == list.size()) {
                    for (int i11 = 0; i11 < i10; i11++) {
                        if (l.a(eArr[this.f22484b + i11], list.get(i11))) {
                        }
                    }
                    return true;
                }
            }
            return false;
        }

        @Override // java.util.AbstractList, java.util.List
        public final E get(int i10) {
            A();
            dc.d.a aVar = dc.d.Companion;
            int i11 = this.f22485c;
            aVar.getClass();
            dc.d.a.a(i10, i11);
            return this.f22483a[this.f22484b + i10];
        }

        @Override // java.util.AbstractList, java.util.Collection, java.util.List
        public final int hashCode() {
            A();
            E[] eArr = this.f22483a;
            int i10 = this.f22485c;
            int iHashCode = 1;
            for (int i11 = 0; i11 < i10; i11++) {
                E e10 = eArr[this.f22484b + i11];
                iHashCode = (iHashCode * 31) + (e10 != null ? e10.hashCode() : 0);
            }
            return iHashCode;
        }

        @Override // java.util.AbstractList, java.util.List
        public final int indexOf(Object obj) {
            A();
            for (int i10 = 0; i10 < this.f22485c; i10++) {
                if (l.a(this.f22483a[this.f22484b + i10], obj)) {
                    return i10;
                }
            }
            return -1;
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
        public final boolean isEmpty() {
            A();
            return this.f22485c == 0;
        }

        @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.List
        public final Iterator<E> iterator() {
            return listIterator(0);
        }

        @Override // java.util.AbstractList, java.util.List
        public final int lastIndexOf(Object obj) {
            A();
            for (int i10 = this.f22485c - 1; i10 >= 0; i10--) {
                if (l.a(this.f22483a[this.f22484b + i10], obj)) {
                    return i10;
                }
            }
            return -1;
        }

        @Override // java.util.AbstractList, java.util.List
        public final ListIterator<E> listIterator() {
            return listIterator(0);
        }

        @Override // java.util.AbstractList, java.util.List
        public final ListIterator<E> listIterator(int i10) {
            A();
            dc.d.a aVar = dc.d.Companion;
            int i11 = this.f22485c;
            aVar.getClass();
            dc.d.a.b(i10, i11);
            return new C0218a(this, i10);
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
        public final boolean remove(Object obj) {
            C();
            A();
            int iIndexOf = indexOf(obj);
            if (iIndexOf >= 0) {
                w(iIndexOf);
            }
            return iIndexOf >= 0;
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
        public final boolean removeAll(Collection<?> collection) {
            C();
            A();
            return F(this.f22484b, this.f22485c, collection, false) > 0;
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
        public final boolean retainAll(Collection<?> collection) {
            C();
            A();
            return F(this.f22484b, this.f22485c, collection, true) > 0;
        }

        @Override // java.util.AbstractList, java.util.List
        public final E set(int i10, E e10) {
            C();
            A();
            dc.d.a aVar = dc.d.Companion;
            int i11 = this.f22485c;
            aVar.getClass();
            dc.d.a.a(i10, i11);
            E[] eArr = this.f22483a;
            int i12 = this.f22484b + i10;
            E e11 = eArr[i12];
            eArr[i12] = e10;
            return e11;
        }

        @Override // java.util.AbstractList, java.util.List
        public final List<E> subList(int i10, int i11) {
            dc.d.a aVar = dc.d.Companion;
            int i12 = this.f22485c;
            aVar.getClass();
            dc.d.a.c(i10, i11, i12);
            return new a(this.f22483a, this.f22484b + i10, i11 - i10, this, this.f22487e);
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
        public final Object[] toArray() {
            A();
            E[] eArr = this.f22483a;
            int i10 = this.f22485c;
            int i11 = this.f22484b;
            return a8.d.g(eArr, i11, i10 + i11);
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
        public final <T> T[] toArray(T[] tArr) {
            A();
            int length = tArr.length;
            int i10 = this.f22485c;
            int i11 = this.f22484b;
            if (length < i10) {
                return (T[]) Arrays.copyOfRange(this.f22483a, i11, i10 + i11, tArr.getClass());
            }
            a8.d.b(0, i11, i10 + i11, this.f22483a, tArr);
            int i12 = this.f22485c;
            if (i12 < tArr.length) {
                tArr[i12] = null;
            }
            return tArr;
        }

        @Override // java.util.AbstractCollection
        public final String toString() {
            A();
            return h0.g(this.f22483a, this.f22484b, this.f22485c, this);
        }

        @Override // dc.f
        public final int v() {
            A();
            return this.f22485c;
        }

        @Override // dc.f
        public final E w(int i10) {
            C();
            A();
            dc.d.a aVar = dc.d.Companion;
            int i11 = this.f22485c;
            aVar.getClass();
            dc.d.a.a(i10, i11);
            return D(this.f22484b + i10);
        }

        public final void y(int i10, Collection<? extends E> collection, int i11) {
            ((AbstractList) this).modCount++;
            b<E> bVar = this.f22487e;
            a<E> aVar = this.f22486d;
            if (aVar != null) {
                aVar.y(i10, collection, i11);
            } else {
                b bVar2 = b.f22479d;
                bVar.y(i10, collection, i11);
            }
            this.f22483a = bVar.f22480a;
            this.f22485c += i11;
        }

        public final void z(int i10, E e10) {
            ((AbstractList) this).modCount++;
            b<E> bVar = this.f22487e;
            a<E> aVar = this.f22486d;
            if (aVar != null) {
                aVar.z(i10, e10);
            } else {
                b bVar2 = b.f22479d;
                bVar.z(i10, e10);
            }
            this.f22483a = bVar.f22480a;
            this.f22485c++;
        }
    }

    /* JADX INFO: renamed from: ec.b$b, reason: collision with other inner class name */
    public static final class C0219b<E> implements ListIterator<E>, qc.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final b<E> f22492a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f22493b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f22494c = -1;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f22495d;

        public C0219b(b<E> bVar, int i10) {
            this.f22492a = bVar;
            this.f22493b = i10;
            this.f22495d = ((AbstractList) bVar).modCount;
        }

        public final void a() {
            if (((AbstractList) this.f22492a).modCount != this.f22495d) {
                throw new ConcurrentModificationException();
            }
        }

        @Override // java.util.ListIterator
        public final void add(E e10) {
            a();
            int i10 = this.f22493b;
            this.f22493b = i10 + 1;
            b<E> bVar = this.f22492a;
            bVar.add(i10, e10);
            this.f22494c = -1;
            this.f22495d = ((AbstractList) bVar).modCount;
        }

        @Override // java.util.ListIterator, java.util.Iterator
        public final boolean hasNext() {
            return this.f22493b < this.f22492a.f22481b;
        }

        @Override // java.util.ListIterator
        public final boolean hasPrevious() {
            return this.f22493b > 0;
        }

        @Override // java.util.ListIterator, java.util.Iterator
        public final E next() {
            a();
            int i10 = this.f22493b;
            b<E> bVar = this.f22492a;
            if (i10 >= bVar.f22481b) {
                throw new NoSuchElementException();
            }
            this.f22493b = i10 + 1;
            this.f22494c = i10;
            return bVar.f22480a[i10];
        }

        @Override // java.util.ListIterator
        public final int nextIndex() {
            return this.f22493b;
        }

        @Override // java.util.ListIterator
        public final E previous() {
            a();
            int i10 = this.f22493b;
            if (i10 <= 0) {
                throw new NoSuchElementException();
            }
            int i11 = i10 - 1;
            this.f22493b = i11;
            this.f22494c = i11;
            return this.f22492a.f22480a[i11];
        }

        @Override // java.util.ListIterator
        public final int previousIndex() {
            return this.f22493b - 1;
        }

        @Override // java.util.ListIterator, java.util.Iterator
        public final void remove() {
            a();
            int i10 = this.f22494c;
            if (i10 == -1) {
                throw new IllegalStateException("Call next() or previous() before removing element from the iterator.");
            }
            b<E> bVar = this.f22492a;
            bVar.w(i10);
            this.f22493b = this.f22494c;
            this.f22494c = -1;
            this.f22495d = ((AbstractList) bVar).modCount;
        }

        @Override // java.util.ListIterator
        public final void set(E e10) {
            a();
            int i10 = this.f22494c;
            if (i10 == -1) {
                throw new IllegalStateException("Call next() or previous() before replacing element from the iterator.");
            }
            this.f22492a.set(i10, e10);
        }
    }

    static {
        b bVar = new b(0);
        bVar.f22482c = true;
        f22479d = bVar;
    }

    public b(int i10) {
        if (i10 < 0) {
            throw new IllegalArgumentException("capacity must be non-negative.");
        }
        this.f22480a = (E[]) new Object[i10];
    }

    public final void A() {
        if (this.f22482c) {
            throw new UnsupportedOperationException();
        }
    }

    public final void B(int i10, int i11) {
        int i12 = this.f22481b + i11;
        if (i12 < 0) {
            throw new OutOfMemoryError();
        }
        E[] eArr = this.f22480a;
        if (i12 > eArr.length) {
            dc.d.a aVar = dc.d.Companion;
            int length = eArr.length;
            aVar.getClass();
            this.f22480a = (E[]) Arrays.copyOf(this.f22480a, dc.d.a.d(length, i12));
        }
        E[] eArr2 = this.f22480a;
        a8.d.b(i10 + i11, i10, this.f22481b, eArr2, eArr2);
        this.f22481b += i11;
    }

    public final E C(int i10) {
        ((AbstractList) this).modCount++;
        E[] eArr = this.f22480a;
        E e10 = eArr[i10];
        a8.d.b(i10, i10 + 1, this.f22481b, eArr, eArr);
        E[] eArr2 = this.f22480a;
        int i11 = this.f22481b;
        eArr2[i11 - 1] = null;
        this.f22481b = i11 - 1;
        return e10;
    }

    public final void D(int i10, int i11) {
        if (i11 > 0) {
            ((AbstractList) this).modCount++;
        }
        E[] eArr = this.f22480a;
        a8.d.b(i10, i10 + i11, this.f22481b, eArr, eArr);
        E[] eArr2 = this.f22480a;
        int i12 = this.f22481b;
        h0.y(eArr2, i12 - i11, i12);
        this.f22481b -= i11;
    }

    public final int E(int i10, int i11, Collection<? extends E> collection, boolean z10) {
        int i12 = 0;
        int i13 = 0;
        while (i12 < i11) {
            int i14 = i10 + i12;
            if (collection.contains(this.f22480a[i14]) == z10) {
                E[] eArr = this.f22480a;
                i12++;
                eArr[i13 + i10] = eArr[i14];
                i13++;
            } else {
                i12++;
            }
        }
        int i15 = i11 - i13;
        E[] eArr2 = this.f22480a;
        a8.d.b(i10 + i13, i11 + i10, this.f22481b, eArr2, eArr2);
        E[] eArr3 = this.f22480a;
        int i16 = this.f22481b;
        h0.y(eArr3, i16 - i15, i16);
        if (i15 > 0) {
            ((AbstractList) this).modCount++;
        }
        this.f22481b -= i15;
        return i15;
    }

    @Override // java.util.AbstractList, java.util.List
    public final void add(int i10, E e10) {
        A();
        dc.d.a aVar = dc.d.Companion;
        int i11 = this.f22481b;
        aVar.getClass();
        dc.d.a.b(i10, i11);
        ((AbstractList) this).modCount++;
        B(i10, 1);
        this.f22480a[i10] = e10;
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean add(E e10) {
        A();
        int i10 = this.f22481b;
        ((AbstractList) this).modCount++;
        B(i10, 1);
        this.f22480a[i10] = e10;
        return true;
    }

    @Override // java.util.AbstractList, java.util.List
    public final boolean addAll(int i10, Collection<? extends E> collection) {
        A();
        dc.d.a aVar = dc.d.Companion;
        int i11 = this.f22481b;
        aVar.getClass();
        dc.d.a.b(i10, i11);
        int size = collection.size();
        y(i10, collection, size);
        return size > 0;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean addAll(Collection<? extends E> collection) {
        A();
        int size = collection.size();
        y(this.f22481b, collection, size);
        return size > 0;
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final void clear() {
        A();
        D(0, this.f22481b);
    }

    @Override // java.util.AbstractList, java.util.Collection, java.util.List
    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof List) {
            List list = (List) obj;
            E[] eArr = this.f22480a;
            int i10 = this.f22481b;
            if (i10 == list.size()) {
                for (int i11 = 0; i11 < i10; i11++) {
                    if (l.a(eArr[i11], list.get(i11))) {
                    }
                }
                return true;
            }
        }
        return false;
    }

    @Override // java.util.AbstractList, java.util.List
    public final E get(int i10) {
        dc.d.a aVar = dc.d.Companion;
        int i11 = this.f22481b;
        aVar.getClass();
        dc.d.a.a(i10, i11);
        return this.f22480a[i10];
    }

    @Override // java.util.AbstractList, java.util.Collection, java.util.List
    public final int hashCode() {
        E[] eArr = this.f22480a;
        int i10 = this.f22481b;
        int iHashCode = 1;
        for (int i11 = 0; i11 < i10; i11++) {
            E e10 = eArr[i11];
            iHashCode = (iHashCode * 31) + (e10 != null ? e10.hashCode() : 0);
        }
        return iHashCode;
    }

    @Override // java.util.AbstractList, java.util.List
    public final int indexOf(Object obj) {
        for (int i10 = 0; i10 < this.f22481b; i10++) {
            if (l.a(this.f22480a[i10], obj)) {
                return i10;
            }
        }
        return -1;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean isEmpty() {
        return this.f22481b == 0;
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.List
    public final Iterator<E> iterator() {
        return listIterator(0);
    }

    @Override // java.util.AbstractList, java.util.List
    public final int lastIndexOf(Object obj) {
        for (int i10 = this.f22481b - 1; i10 >= 0; i10--) {
            if (l.a(this.f22480a[i10], obj)) {
                return i10;
            }
        }
        return -1;
    }

    @Override // java.util.AbstractList, java.util.List
    public final ListIterator<E> listIterator() {
        return listIterator(0);
    }

    @Override // java.util.AbstractList, java.util.List
    public final ListIterator<E> listIterator(int i10) {
        dc.d.a aVar = dc.d.Companion;
        int i11 = this.f22481b;
        aVar.getClass();
        dc.d.a.b(i10, i11);
        return new C0219b(this, i10);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean remove(Object obj) {
        A();
        int iIndexOf = indexOf(obj);
        if (iIndexOf >= 0) {
            w(iIndexOf);
        }
        return iIndexOf >= 0;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean removeAll(Collection<?> collection) {
        A();
        return E(0, this.f22481b, collection, false) > 0;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean retainAll(Collection<?> collection) {
        A();
        return E(0, this.f22481b, collection, true) > 0;
    }

    @Override // java.util.AbstractList, java.util.List
    public final E set(int i10, E e10) {
        A();
        dc.d.a aVar = dc.d.Companion;
        int i11 = this.f22481b;
        aVar.getClass();
        dc.d.a.a(i10, i11);
        E[] eArr = this.f22480a;
        E e11 = eArr[i10];
        eArr[i10] = e10;
        return e11;
    }

    @Override // java.util.AbstractList, java.util.List
    public final List<E> subList(int i10, int i11) {
        dc.d.a aVar = dc.d.Companion;
        int i12 = this.f22481b;
        aVar.getClass();
        dc.d.a.c(i10, i11, i12);
        return new a(this.f22480a, i10, i11 - i10, null, this);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final Object[] toArray() {
        return a8.d.g(this.f22480a, 0, this.f22481b);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final <T> T[] toArray(T[] tArr) {
        int length = tArr.length;
        int i10 = this.f22481b;
        if (length < i10) {
            return (T[]) Arrays.copyOfRange(this.f22480a, 0, i10, tArr.getClass());
        }
        a8.d.b(0, 0, i10, this.f22480a, tArr);
        int i11 = this.f22481b;
        if (i11 < tArr.length) {
            tArr[i11] = null;
        }
        return tArr;
    }

    @Override // java.util.AbstractCollection
    public final String toString() {
        return h0.g(this.f22480a, 0, this.f22481b, this);
    }

    @Override // dc.f
    public final int v() {
        return this.f22481b;
    }

    @Override // dc.f
    public final E w(int i10) {
        A();
        dc.d.a aVar = dc.d.Companion;
        int i11 = this.f22481b;
        aVar.getClass();
        dc.d.a.a(i10, i11);
        return C(i10);
    }

    public final void y(int i10, Collection<? extends E> collection, int i11) {
        ((AbstractList) this).modCount++;
        B(i10, i11);
        Iterator<? extends E> it = collection.iterator();
        for (int i12 = 0; i12 < i11; i12++) {
            this.f22480a[i10 + i12] = it.next();
        }
    }

    public final void z(int i10, E e10) {
        ((AbstractList) this).modCount++;
        B(i10, 1);
        this.f22480a[i10] = e10;
    }
}
