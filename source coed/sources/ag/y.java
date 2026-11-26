package ag;

import j$.lang.Iterable$CC;
import j$.util.List;
import j$.util.Spliterator;
import j$.util.stream.Stream;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.ListIterator;
import java.util.function.Consumer;
import java.util.function.IntFunction;
import java.util.function.Predicate;
import java.util.function.UnaryOperator;

/* JADX INFO: loaded from: classes.dex */
public final class y extends dc.f implements List {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList<T> f623a = new ArrayList<>();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public volatile int f624b;

    /* JADX INFO: Add missing generic type declarations: [T] */
    public static final class a<T> implements Iterator<T>, qc.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f625a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ Object[] f626b;

        public a(Object[] objArr) {
            this.f626b = objArr;
        }

        @Override // java.util.Iterator
        public final boolean hasNext() {
            return this.f625a < this.f626b.length;
        }

        @Override // java.util.Iterator
        public final T next() {
            int i10 = this.f625a;
            this.f625a = i10 + 1;
            return (T) this.f626b[i10];
        }

        @Override // java.util.Iterator
        public final void remove() {
            throw new UnsupportedOperationException();
        }
    }

    /* JADX WARN: Type inference incomplete: some casts might be missing */
    @Override // java.util.AbstractList, java.util.List
    public final void add(int i10, T t10) {
        synchronized (this) {
            this.f623a.add(i10, t10);
            this.f624b = this.f623a.size();
            cc.r rVar = cc.r.f5602a;
        }
    }

    /* JADX WARN: Type inference incomplete: some casts might be missing */
    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean add(T t10) {
        synchronized (this) {
            this.f623a.add(t10);
            this.f624b = this.f623a.size();
        }
        return true;
    }

    /* JADX WARN: Type inference incomplete: some casts might be missing */
    @Override // java.util.AbstractList, java.util.List
    public final boolean addAll(int i10, Collection<? extends T> collection) {
        boolean zAddAll;
        if (collection.isEmpty()) {
            return false;
        }
        synchronized (this) {
            zAddAll = this.f623a.addAll(i10, collection);
            this.f624b = this.f623a.size();
        }
        return zAddAll;
    }

    /* JADX WARN: Type inference incomplete: some casts might be missing */
    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean addAll(Collection<? extends T> collection) {
        boolean zAddAll;
        if (collection.isEmpty()) {
            return false;
        }
        synchronized (this) {
            zAddAll = this.f623a.addAll(collection);
            this.f624b = this.f623a.size();
        }
        return zAddAll;
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final void clear() {
        synchronized (this) {
            this.f623a.clear();
            this.f624b = 0;
            cc.r rVar = cc.r.f5602a;
        }
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean contains(Object obj) {
        boolean zContains;
        if (v() == 0) {
            return false;
        }
        synchronized (this) {
            zContains = this.f623a.contains(obj);
        }
        return zContains;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean containsAll(Collection<?> collection) {
        boolean zContainsAll;
        if (v() == 0) {
            return collection.isEmpty();
        }
        synchronized (this) {
            zContainsAll = this.f623a.containsAll(collection);
        }
        return zContainsAll;
    }

    @Override // java.lang.Iterable, j$.util.Collection
    public /* synthetic */ void forEach(Consumer consumer) {
        Iterable$CC.$default$forEach(this, consumer);
    }

    /* JADX WARN: Type inference failed for: r2v2, types: [T, java.lang.Object] */
    @Override // java.util.AbstractList, java.util.List
    public final T get(int i10) {
        ?? r10;
        synchronized (this) {
            r10 = this.f623a.get(i10);
        }
        return r10;
    }

    @Override // java.util.AbstractList, java.util.List
    public final int indexOf(Object obj) {
        int iIndexOf;
        if (v() == 0) {
            return -1;
        }
        synchronized (this) {
            iIndexOf = this.f623a.indexOf(obj);
        }
        return iIndexOf;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean isEmpty() {
        return v() == 0;
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.List
    public final Iterator<T> iterator() {
        Object[] array;
        synchronized (this) {
            array = this.f623a.toArray();
        }
        return new a(array);
    }

    @Override // java.util.AbstractList, java.util.List
    public final int lastIndexOf(Object obj) {
        int iLastIndexOf;
        if (v() == 0) {
            return -1;
        }
        synchronized (this) {
            iLastIndexOf = this.f623a.lastIndexOf(obj);
        }
        return iLastIndexOf;
    }

    @Override // java.util.AbstractList, java.util.List
    public final ListIterator<T> listIterator(int i10) {
        ArrayList arrayList;
        synchronized (this) {
            arrayList = new ArrayList(this.f623a);
        }
        return arrayList.listIterator(i10);
    }

    @Override // java.util.Collection, j$.util.Collection
    public /* synthetic */ Stream parallelStream() {
        return j$.util.Collection.CC.$default$parallelStream(this);
    }

    @Override // java.util.Collection
    public /* synthetic */ java.util.stream.Stream parallelStream() {
        return Stream.Wrapper.convert(parallelStream());
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean remove(Object obj) {
        boolean zRemove;
        synchronized (this) {
            zRemove = this.f623a.remove(obj);
            this.f624b = this.f623a.size();
        }
        return zRemove;
    }

    /* JADX WARN: Type inference incomplete: some casts might be missing */
    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean removeAll(Collection<?> collection) {
        boolean zRemoveAll;
        synchronized (this) {
            zRemoveAll = this.f623a.removeAll(dc.s.A0(collection));
            this.f624b = this.f623a.size();
        }
        return zRemoveAll;
    }

    @Override // java.util.Collection, j$.util.Collection
    public /* synthetic */ boolean removeIf(Predicate predicate) {
        return j$.util.Collection.CC.$default$removeIf(this, predicate);
    }

    @Override // java.util.List, j$.util.List
    public /* synthetic */ void replaceAll(UnaryOperator unaryOperator) {
        List.CC.$default$replaceAll(this, unaryOperator);
    }

    /* JADX WARN: Type inference incomplete: some casts might be missing */
    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean retainAll(Collection<?> collection) {
        boolean zRetainAll;
        synchronized (this) {
            zRetainAll = this.f623a.retainAll(dc.s.A0(collection));
            this.f624b = this.f623a.size();
        }
        return zRetainAll;
    }

    /* JADX WARN: Type inference incomplete: some casts might be missing */
    @Override // java.util.AbstractList, java.util.List
    public final T set(int i10, T t10) {
        T t11;
        synchronized (this) {
            t11 = this.f623a.set(i10, t10);
        }
        return t11;
    }

    @Override // java.util.List, j$.util.List
    public final void sort(Comparator<? super T> comparator) {
        if (comparator == 0) {
            return;
        }
        synchronized (this) {
            dc.p.S(this.f623a, comparator);
            cc.r rVar = cc.r.f5602a;
        }
    }

    @Override // java.util.Collection, java.lang.Iterable, java.util.List, j$.util.List, j$.util.Collection
    public /* synthetic */ Spliterator spliterator() {
        return List.CC.$default$spliterator(this);
    }

    @Override // java.util.Collection, java.lang.Iterable, java.util.List
    public /* synthetic */ java.util.Spliterator spliterator() {
        return Spliterator.Wrapper.convert(spliterator());
    }

    @Override // java.util.Collection, j$.util.Collection
    public /* synthetic */ Stream stream() {
        return j$.util.Collection.CC.$default$stream(this);
    }

    @Override // java.util.Collection
    public /* synthetic */ java.util.stream.Stream stream() {
        return Stream.Wrapper.convert(stream());
    }

    @Override // java.util.AbstractList, java.util.List
    public final java.util.List<T> subList(int i10, int i11) {
        ArrayList arrayList;
        synchronized (this) {
            arrayList = new ArrayList(this.f623a.subList(i10, i11));
        }
        return arrayList;
    }

    @Override // java.util.Collection, j$.util.Collection
    public /* synthetic */ Object[] toArray(IntFunction intFunction) {
        return toArray((Object[]) intFunction.apply(0));
    }

    @Override // java.util.AbstractCollection
    public final String toString() {
        String string;
        synchronized (this) {
            string = this.f623a.toString();
        }
        return string;
    }

    @Override // dc.f
    public final int v() {
        return this.f624b;
    }

    /* JADX WARN: Type inference failed for: r2v2, types: [T, java.lang.Object] */
    @Override // dc.f
    public final T w(int i10) {
        ?? Remove;
        synchronized (this) {
            Remove = this.f623a.remove(i10);
            this.f624b = this.f623a.size();
        }
        return Remove;
    }
}
