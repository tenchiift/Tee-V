package vd;

import java.io.EOFException;

/* JADX INFO: loaded from: classes3.dex */
public final class d implements g0 {
    @Override // vd.g0, java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
    }

    @Override // vd.g0, java.io.Flushable
    public final void flush() {
    }

    @Override // vd.g0
    public final j0 timeout() {
        return j0.NONE;
    }

    @Override // vd.g0
    public final void write(e eVar, long j) throws EOFException {
        eVar.skip(j);
    }
}
