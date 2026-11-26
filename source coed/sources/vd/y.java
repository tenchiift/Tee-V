package vd;

import java.io.IOException;
import java.io.OutputStream;

/* JADX INFO: loaded from: classes3.dex */
public final class y implements g0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final OutputStream f35457a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final j0 f35458b;

    public y(OutputStream outputStream, j0 j0Var) {
        this.f35457a = outputStream;
        this.f35458b = j0Var;
    }

    @Override // vd.g0, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        this.f35457a.close();
    }

    @Override // vd.g0, java.io.Flushable
    public final void flush() throws IOException {
        this.f35457a.flush();
    }

    @Override // vd.g0
    public final j0 timeout() {
        return this.f35458b;
    }

    public final String toString() {
        return "sink(" + this.f35457a + ')';
    }

    @Override // vd.g0
    public final void write(e eVar, long j) throws IOException {
        b.b(eVar.f35400b, 0L, j);
        while (j > 0) {
            this.f35458b.throwIfReached();
            d0 d0Var = eVar.f35399a;
            int iMin = (int) Math.min(j, d0Var.f35394c - d0Var.f35393b);
            this.f35457a.write(d0Var.f35392a, d0Var.f35393b, iMin);
            int i10 = d0Var.f35393b + iMin;
            d0Var.f35393b = i10;
            long j10 = iMin;
            j -= j10;
            eVar.f35400b -= j10;
            if (i10 == d0Var.f35394c) {
                eVar.f35399a = d0Var.a();
                e0.a(d0Var);
            }
        }
    }
}
