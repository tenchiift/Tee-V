package vd;

import java.io.IOException;

/* JADX INFO: loaded from: classes3.dex */
public abstract class m implements g0 {
    private final g0 delegate;

    public m(g0 g0Var) {
        this.delegate = g0Var;
    }

    /* JADX INFO: renamed from: -deprecated_delegate, reason: not valid java name */
    public final g0 m472deprecated_delegate() {
        return this.delegate;
    }

    @Override // vd.g0, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.delegate.close();
    }

    public final g0 delegate() {
        return this.delegate;
    }

    @Override // vd.g0, java.io.Flushable
    public void flush() throws IOException {
        this.delegate.flush();
    }

    @Override // vd.g0
    public j0 timeout() {
        return this.delegate.timeout();
    }

    public String toString() {
        return getClass().getSimpleName() + '(' + this.delegate + ')';
    }

    @Override // vd.g0
    public void write(e eVar, long j) throws IOException {
        this.delegate.write(eVar, j);
    }
}
