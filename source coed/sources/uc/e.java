package uc;

import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes3.dex */
public final class e implements Iterator, qc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f34759a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f34760b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f34761c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f34762d;

    public e(int i10, int i11, int i12) {
        this.f34759a = i12;
        this.f34760b = i11;
        boolean z10 = false;
        if (i12 <= 0 ? i10 >= i11 : i10 <= i11) {
            z10 = true;
        }
        this.f34761c = z10;
        this.f34762d = z10 ? i10 : i11;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.f34761c;
    }

    @Override // java.util.Iterator
    public final /* bridge */ /* synthetic */ Object next() {
        return Integer.valueOf(nextInt());
    }

    public final int nextInt() {
        int i10 = this.f34762d;
        if (i10 != this.f34760b) {
            this.f34762d = this.f34759a + i10;
            return i10;
        }
        if (!this.f34761c) {
            throw new NoSuchElementException();
        }
        this.f34761c = false;
        return i10;
    }

    @Override // java.util.Iterator
    public final void remove() {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }
}
