package t0;

import android.view.View;
import android.view.ViewGroup;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class m0 implements Iterator, qc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f33936a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ViewGroup f33937b;

    public m0(ViewGroup viewGroup) {
        this.f33937b = viewGroup;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.f33936a < this.f33937b.getChildCount();
    }

    @Override // java.util.Iterator
    public final Object next() {
        int i10 = this.f33936a;
        this.f33936a = i10 + 1;
        View childAt = this.f33937b.getChildAt(i10);
        if (childAt != null) {
            return childAt;
        }
        throw new IndexOutOfBoundsException();
    }

    @Override // java.util.Iterator
    public final void remove() {
        int i10 = this.f33936a - 1;
        this.f33936a = i10;
        this.f33937b.removeViewAt(i10);
    }
}
