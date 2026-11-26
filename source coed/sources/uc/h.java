package uc;

import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes3.dex */
public final class h implements Iterator, qc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f34767a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f34768b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f34769c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public long f34770d;

    public h(long j, long j10, long j11) {
        this.f34767a = j11;
        this.f34768b = j10;
        boolean z10 = false;
        if (j11 <= 0 ? j >= j10 : j <= j10) {
            z10 = true;
        }
        this.f34769c = z10;
        this.f34770d = z10 ? j : j10;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.f34769c;
    }

    @Override // java.util.Iterator
    public final /* bridge */ /* synthetic */ Object next() {
        return Long.valueOf(nextLong());
    }

    public final long nextLong() {
        long j = this.f34770d;
        if (j != this.f34768b) {
            this.f34770d = this.f34767a + j;
            return j;
        }
        if (!this.f34769c) {
            throw new NoSuchElementException();
        }
        this.f34769c = false;
        return j;
    }

    @Override // java.util.Iterator
    public final void remove() {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }
}
