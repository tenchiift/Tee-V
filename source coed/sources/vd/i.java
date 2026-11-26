package vd;

import java.io.IOException;
import java.util.zip.Deflater;

/* JADX INFO: loaded from: classes3.dex */
public final class i implements g0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b0 f35419a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Deflater f35420b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f35421c;

    public i(e eVar, Deflater deflater) {
        this.f35419a = new b0(eVar);
        this.f35420b = deflater;
    }

    public final void a(boolean z10) throws IOException {
        d0 d0VarP;
        int iDeflate;
        b0 b0Var = this.f35419a;
        e eVar = b0Var.f35382b;
        while (true) {
            d0VarP = eVar.p(1);
            byte[] bArr = d0VarP.f35392a;
            Deflater deflater = this.f35420b;
            if (z10) {
                try {
                    int i10 = d0VarP.f35394c;
                    iDeflate = deflater.deflate(bArr, i10, 8192 - i10, 2);
                } catch (NullPointerException e10) {
                    throw new IOException("Deflater already closed", e10);
                }
            } else {
                int i11 = d0VarP.f35394c;
                iDeflate = deflater.deflate(bArr, i11, 8192 - i11);
            }
            if (iDeflate > 0) {
                d0VarP.f35394c += iDeflate;
                eVar.f35400b += (long) iDeflate;
                b0Var.emitCompleteSegments();
            } else if (deflater.needsInput()) {
                break;
            }
        }
        if (d0VarP.f35393b == d0VarP.f35394c) {
            eVar.f35399a = d0VarP.a();
            e0.a(d0VarP);
        }
    }

    @Override // vd.g0, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws Throwable {
        Deflater deflater = this.f35420b;
        if (this.f35421c) {
            return;
        }
        deflater.finish();
        a(false);
        th = null;
        try {
            deflater.end();
        } catch (Throwable th2) {
            if (th == null) {
                th = th2;
            }
        }
        try {
            this.f35419a.close();
        } catch (Throwable th3) {
            if (th == null) {
                th = th3;
            }
        }
        this.f35421c = true;
        if (th != null) {
            throw th;
        }
    }

    @Override // vd.g0, java.io.Flushable
    public final void flush() throws IOException {
        a(true);
        this.f35419a.flush();
    }

    @Override // vd.g0
    public final j0 timeout() {
        return this.f35419a.f35381a.timeout();
    }

    public final String toString() {
        return "DeflaterSink(" + this.f35419a + ')';
    }

    @Override // vd.g0
    public final void write(e eVar, long j) throws IOException {
        b.b(eVar.f35400b, 0L, j);
        while (j > 0) {
            d0 d0Var = eVar.f35399a;
            int iMin = (int) Math.min(j, d0Var.f35394c - d0Var.f35393b);
            this.f35420b.setInput(d0Var.f35392a, d0Var.f35393b, iMin);
            a(false);
            long j10 = iMin;
            eVar.f35400b -= j10;
            int i10 = d0Var.f35393b + iMin;
            d0Var.f35393b = i10;
            if (i10 == d0Var.f35394c) {
                eVar.f35399a = d0Var.a();
                e0.a(d0Var);
            }
            j -= j10;
        }
    }
}
