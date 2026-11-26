package uc;

import java.util.Iterator;
import java.util.NoSuchElementException;
import kotlin.jvm.internal.l;

/* JADX INFO: loaded from: classes3.dex */
public final class b implements Iterator, qc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f34752a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f34753b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f34754c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f34755d;

    public b(char c10, char c11, int i10) {
        this.f34752a = i10;
        this.f34753b = c11;
        boolean z10 = false;
        if (i10 <= 0 ? l.b(c10, c11) >= 0 : l.b(c10, c11) <= 0) {
            z10 = true;
        }
        this.f34754c = z10;
        this.f34755d = z10 ? c10 : c11;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.f34754c;
    }

    @Override // java.util.Iterator
    public final Object next() {
        int i10 = this.f34755d;
        if (i10 != this.f34753b) {
            this.f34755d = this.f34752a + i10;
        } else {
            if (!this.f34754c) {
                throw new NoSuchElementException();
            }
            this.f34754c = false;
        }
        return Character.valueOf((char) i10);
    }

    @Override // java.util.Iterator
    public final void remove() {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }
}
