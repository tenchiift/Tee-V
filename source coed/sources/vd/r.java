package vd;

import java.io.IOException;
import java.io.InputStream;
import java.util.logging.Logger;

/* JADX INFO: loaded from: classes3.dex */
public final class r implements i0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final InputStream f35451a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final j0 f35452b;

    public r(InputStream inputStream, j0 j0Var) {
        this.f35451a = inputStream;
        this.f35452b = j0Var;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
        this.f35451a.close();
    }

    /* JADX WARN: Code duplicated, block: B:26:0x0065  */
    @Override // vd.i0
    public final long read(e eVar, long j) throws IOException {
        boolean z10;
        if (j == 0) {
            return 0L;
        }
        if (j < 0) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.g(j, "byteCount < 0: ").toString());
        }
        try {
            this.f35452b.throwIfReached();
            d0 d0VarP = eVar.p(1);
            int i10 = this.f35451a.read(d0VarP.f35392a, d0VarP.f35394c, (int) Math.min(j, 8192 - d0VarP.f35394c));
            if (i10 != -1) {
                d0VarP.f35394c += i10;
                long j10 = i10;
                eVar.f35400b += j10;
                return j10;
            }
            if (d0VarP.f35393b != d0VarP.f35394c) {
                return -1L;
            }
            eVar.f35399a = d0VarP.a();
            e0.a(d0VarP);
            return -1L;
        } catch (AssertionError e10) {
            Logger logger = w.f35454a;
            if (e10.getCause() != null) {
                String message = e10.getMessage();
                z10 = message != null ? xc.n.y(message, "getsockname failed", false) : false;
            }
            if (z10) {
                throw new IOException(e10);
            }
            throw e10;
        }
    }

    @Override // vd.i0
    public final j0 timeout() {
        return this.f35452b;
    }

    public final String toString() {
        return "source(" + this.f35451a + ')';
    }
}
