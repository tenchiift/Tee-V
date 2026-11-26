package q9;

import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes.dex */
public final class x extends v0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f31600a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f31601b;

    public x(Object obj) {
        this.f31601b = obj;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return !this.f31600a;
    }

    @Override // java.util.Iterator
    public final Object next() {
        if (this.f31600a) {
            throw new NoSuchElementException();
        }
        this.f31600a = true;
        return this.f31601b;
    }
}
