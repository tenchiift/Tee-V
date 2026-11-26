package t0;

import android.view.View;
import android.view.ViewGroup;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes.dex */
public final class a0 implements Iterator, qc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f33865a = new ArrayList();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Iterator<? extends T> f33866b;

    public a0(m0 m0Var) {
        this.f33866b = m0Var;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.f33866b.hasNext();
    }

    /* JADX WARN: Type inference failed for: r0v1, types: [T, java.lang.Object] */
    @Override // java.util.Iterator
    public final T next() {
        ?? next = this.f33866b.next();
        View view = (View) next;
        ViewGroup viewGroup = view instanceof ViewGroup ? (ViewGroup) view : null;
        m0 m0Var = viewGroup != null ? new m0(viewGroup) : null;
        ArrayList arrayList = this.f33865a;
        if (m0Var != null && m0Var.hasNext()) {
            arrayList.add(this.f33866b);
            this.f33866b = m0Var;
            return next;
        }
        while (!this.f33866b.hasNext() && !arrayList.isEmpty()) {
            this.f33866b = (Iterator) dc.s.i0(arrayList);
            if (arrayList.isEmpty()) {
                throw new NoSuchElementException("List is empty.");
            }
            arrayList.remove(arrayList.size() - 1);
        }
        return next;
    }

    @Override // java.util.Iterator
    public final void remove() {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }
}
