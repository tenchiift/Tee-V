package dc;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.ListIterator;

/* JADX INFO: loaded from: classes3.dex */
public final class e0 extends d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f21726a;

    /* JADX INFO: Add missing generic type declarations: [T] */
    public static final class a<T> implements ListIterator<T>, qc.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ListIterator<T> f21727a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ e0<T> f21728b;

        /* JADX WARN: Multi-variable type inference failed */
        public a(e0<? extends T> e0Var, int i10) {
            this.f21728b = e0Var;
            ArrayList arrayList = e0Var.f21726a;
            if (i10 >= 0 && i10 <= e0Var.size()) {
                this.f21727a = arrayList.listIterator(e0Var.size() - i10);
                return;
            }
            StringBuilder sbB = androidx.appcompat.widget.p.b(i10, "Position index ", " must be in range [");
            sbB.append(new uc.f(0, e0Var.size(), 1));
            sbB.append("].");
            throw new IndexOutOfBoundsException(sbB.toString());
        }

        @Override // java.util.ListIterator
        public final void add(T t10) {
            throw new UnsupportedOperationException("Operation is not supported for read-only collection");
        }

        @Override // java.util.ListIterator, java.util.Iterator
        public final boolean hasNext() {
            return this.f21727a.hasPrevious();
        }

        @Override // java.util.ListIterator
        public final boolean hasPrevious() {
            return this.f21727a.hasNext();
        }

        @Override // java.util.ListIterator, java.util.Iterator
        public final T next() {
            return this.f21727a.previous();
        }

        @Override // java.util.ListIterator
        public final int nextIndex() {
            return l.H(this.f21728b) - this.f21727a.previousIndex();
        }

        @Override // java.util.ListIterator
        public final T previous() {
            return this.f21727a.next();
        }

        @Override // java.util.ListIterator
        public final int previousIndex() {
            return l.H(this.f21728b) - this.f21727a.nextIndex();
        }

        @Override // java.util.ListIterator, java.util.Iterator
        public final void remove() {
            throw new UnsupportedOperationException("Operation is not supported for read-only collection");
        }

        @Override // java.util.ListIterator
        public final void set(T t10) {
            throw new UnsupportedOperationException("Operation is not supported for read-only collection");
        }
    }

    public e0(ArrayList arrayList) {
        this.f21726a = arrayList;
    }

    /* JADX WARN: Type inference failed for: r6v4, types: [T, java.lang.Object] */
    @Override // dc.d, java.util.List
    public final T get(int i10) {
        if (i10 >= 0 && i10 <= size() - 1) {
            return this.f21726a.get((size() - 1) - i10);
        }
        StringBuilder sbB = androidx.appcompat.widget.p.b(i10, "Element index ", " must be in range [");
        sbB.append(new uc.f(0, size() - 1, 1));
        sbB.append("].");
        throw new IndexOutOfBoundsException(sbB.toString());
    }

    @Override // dc.d, dc.b
    public final int getSize() {
        return this.f21726a.size();
    }

    @Override // dc.d, dc.b, java.util.Collection, java.lang.Iterable
    public final Iterator<T> iterator() {
        return new a(this, 0);
    }

    @Override // dc.d, java.util.List
    public final ListIterator<T> listIterator() {
        return new a(this, 0);
    }

    @Override // dc.d, java.util.List
    public final ListIterator<T> listIterator(int i10) {
        return new a(this, i10);
    }
}
