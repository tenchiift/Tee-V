package vd;

import java.io.IOException;

/* JADX INFO: loaded from: classes3.dex */
public abstract class n implements i0 {
    private final i0 delegate;

    public n(i0 i0Var) {
        this.delegate = i0Var;
    }

    /* JADX INFO: renamed from: -deprecated_delegate, reason: not valid java name */
    public final i0 m473deprecated_delegate() {
        return this.delegate;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.delegate.close();
    }

    public final i0 delegate() {
        return this.delegate;
    }

    @Override // vd.i0
    public long read(e eVar, long j) throws IOException {
        return this.delegate.read(eVar, j);
    }

    @Override // vd.i0
    public j0 timeout() {
        return this.delegate.timeout();
    }

    public String toString() {
        return getClass().getSimpleName() + '(' + this.delegate + ')';
    }
}
