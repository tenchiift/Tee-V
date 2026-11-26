package dc;

import com.huawei.hms.framework.common.NetworkUtil;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.ListIterator;
import java.util.NoSuchElementException;
import java.util.RandomAccess;

/* JADX INFO: loaded from: classes3.dex */
public abstract class d<E> extends dc.b<E> implements List<E> {
    public static final a Companion = new a();
    private static final int maxArraySize = 2147483639;

    public static final class a {
        public static void a(int i10, int i11) {
            if (i10 < 0 || i10 >= i11) {
                throw new IndexOutOfBoundsException(androidx.appcompat.widget.p.a(i10, "index: ", i11, ", size: "));
            }
        }

        public static void b(int i10, int i11) {
            if (i10 < 0 || i10 > i11) {
                throw new IndexOutOfBoundsException(androidx.appcompat.widget.p.a(i10, "index: ", i11, ", size: "));
            }
        }

        public static void c(int i10, int i11, int i12) {
            if (i10 < 0 || i11 > i12) {
                StringBuilder sbF = androidx.appcompat.widget.z.f("fromIndex: ", i10, ", toIndex: ", i11, ", size: ");
                sbF.append(i12);
                throw new IndexOutOfBoundsException(sbF.toString());
            }
            if (i10 > i11) {
                throw new IllegalArgumentException(androidx.appcompat.widget.p.a(i10, "fromIndex: ", i11, " > toIndex: "));
            }
        }

        public static int d(int i10, int i11) {
            int i12 = i10 + (i10 >> 1);
            if (i12 - i11 < 0) {
                i12 = i11;
            }
            if (i12 - d.maxArraySize > 0) {
                return i11 > d.maxArraySize ? NetworkUtil.UNAVAILABLE : d.maxArraySize;
            }
            return i12;
        }
    }

    public class b implements Iterator<E>, qc.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f21720a;

        public b() {
        }

        @Override // java.util.Iterator
        public final boolean hasNext() {
            return this.f21720a < d.this.size();
        }

        @Override // java.util.Iterator
        public final E next() {
            if (!hasNext()) {
                throw new NoSuchElementException();
            }
            int i10 = this.f21720a;
            this.f21720a = i10 + 1;
            return d.this.get(i10);
        }

        @Override // java.util.Iterator
        public final void remove() {
            throw new UnsupportedOperationException("Operation is not supported for read-only collection");
        }
    }

    public class c extends d<E>.b implements ListIterator<E> {
        public c(int i10) {
            super();
            a aVar = d.Companion;
            int size = d.this.size();
            aVar.getClass();
            a.b(i10, size);
            this.f21720a = i10;
        }

        @Override // java.util.ListIterator
        public final void add(E e10) {
            throw new UnsupportedOperationException("Operation is not supported for read-only collection");
        }

        @Override // java.util.ListIterator
        public final boolean hasPrevious() {
            return this.f21720a > 0;
        }

        @Override // java.util.ListIterator
        public final int nextIndex() {
            return this.f21720a;
        }

        @Override // java.util.ListIterator
        public final E previous() {
            if (!hasPrevious()) {
                throw new NoSuchElementException();
            }
            int i10 = this.f21720a - 1;
            this.f21720a = i10;
            return d.this.get(i10);
        }

        @Override // java.util.ListIterator
        public final int previousIndex() {
            return this.f21720a - 1;
        }

        @Override // java.util.ListIterator
        public final void set(E e10) {
            throw new UnsupportedOperationException("Operation is not supported for read-only collection");
        }
    }

    /* JADX INFO: renamed from: dc.d$d, reason: collision with other inner class name */
    public static final class C0213d<E> extends d<E> implements RandomAccess {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final d<E> f21723a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f21724b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f21725c;

        /* JADX WARN: Multi-variable type inference failed */
        public C0213d(d<? extends E> dVar, int i10, int i11) {
            this.f21723a = dVar;
            this.f21724b = i10;
            a aVar = d.Companion;
            int size = dVar.size();
            aVar.getClass();
            a.c(i10, i11, size);
            this.f21725c = i11 - i10;
        }

        @Override // dc.d, java.util.List
        public final E get(int i10) {
            d.Companion.getClass();
            a.a(i10, this.f21725c);
            return this.f21723a.get(this.f21724b + i10);
        }

        @Override // dc.d, dc.b
        public final int getSize() {
            return this.f21725c;
        }

        @Override // dc.d, java.util.List
        public final List<E> subList(int i10, int i11) {
            d.Companion.getClass();
            a.c(i10, i11, this.f21725c);
            int i12 = this.f21724b;
            return new C0213d(this.f21723a, i10 + i12, i12 + i11);
        }
    }

    @Override // java.util.List
    public void add(int i10, E e10) {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }

    @Override // java.util.List
    public boolean addAll(int i10, Collection<? extends E> collection) {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }

    @Override // java.util.Collection, java.util.List
    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof List)) {
            return false;
        }
        Collection collection = (Collection) obj;
        Companion.getClass();
        if (size() == collection.size()) {
            Iterator<E> it = collection.iterator();
            Iterator<E> it2 = iterator();
            while (it2.hasNext()) {
                if (!kotlin.jvm.internal.l.a(it2.next(), it.next())) {
                }
            }
            return true;
        }
        return false;
    }

    public abstract E get(int i10);

    @Override // dc.b
    public abstract int getSize();

    @Override // java.util.Collection, java.util.List
    public int hashCode() {
        Companion.getClass();
        Iterator<E> it = iterator();
        int iHashCode = 1;
        while (it.hasNext()) {
            E next = it.next();
            iHashCode = (iHashCode * 31) + (next != null ? next.hashCode() : 0);
        }
        return iHashCode;
    }

    public int indexOf(Object obj) {
        Iterator<E> it = iterator();
        int i10 = 0;
        while (it.hasNext()) {
            if (kotlin.jvm.internal.l.a(it.next(), obj)) {
                return i10;
            }
            i10++;
        }
        return -1;
    }

    @Override // dc.b, java.util.Collection, java.lang.Iterable
    public Iterator<E> iterator() {
        return new b();
    }

    public int lastIndexOf(Object obj) {
        ListIterator<E> listIterator = listIterator(size());
        while (listIterator.hasPrevious()) {
            if (kotlin.jvm.internal.l.a(listIterator.previous(), obj)) {
                return listIterator.nextIndex();
            }
        }
        return -1;
    }

    @Override // java.util.List
    public ListIterator<E> listIterator() {
        return new c(0);
    }

    @Override // java.util.List
    public ListIterator<E> listIterator(int i10) {
        return new c(i10);
    }

    @Override // java.util.List
    public E remove(int i10) {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }

    @Override // java.util.List
    public E set(int i10, E e10) {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }

    @Override // java.util.List
    public List<E> subList(int i10, int i11) {
        return new C0213d(this, i10, i11);
    }
}
