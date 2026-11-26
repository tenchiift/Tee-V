package vd;

import java.io.EOFException;
import java.io.IOException;
import java.util.zip.DataFormatException;
import java.util.zip.Inflater;

/* JADX INFO: loaded from: classes3.dex */
public final class q implements i0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final c0 f35447a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Inflater f35448b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f35449c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f35450d;

    public q(c0 c0Var, Inflater inflater) {
        this.f35447a = c0Var;
        this.f35448b = inflater;
    }

    public q(i0 i0Var, Inflater inflater) {
        this(new c0(i0Var), inflater);
    }

    public final long a(e eVar, long j) throws IOException {
        Inflater inflater = this.f35448b;
        if (j < 0) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.g(j, "byteCount < 0: ").toString());
        }
        if (this.f35450d) {
            throw new IllegalStateException("closed");
        }
        if (j != 0) {
            try {
                d0 d0VarP = eVar.p(1);
                int iMin = (int) Math.min(j, 8192 - d0VarP.f35394c);
                boolean zNeedsInput = inflater.needsInput();
                c0 c0Var = this.f35447a;
                if (zNeedsInput && !c0Var.exhausted()) {
                    d0 d0Var = c0Var.f35389b.f35399a;
                    int i10 = d0Var.f35394c;
                    int i11 = d0Var.f35393b;
                    int i12 = i10 - i11;
                    this.f35449c = i12;
                    inflater.setInput(d0Var.f35392a, i11, i12);
                }
                int iInflate = inflater.inflate(d0VarP.f35392a, d0VarP.f35394c, iMin);
                int i13 = this.f35449c;
                if (i13 != 0) {
                    int remaining = i13 - inflater.getRemaining();
                    this.f35449c -= remaining;
                    c0Var.skip(remaining);
                }
                if (iInflate > 0) {
                    d0VarP.f35394c += iInflate;
                    long j10 = iInflate;
                    eVar.f35400b += j10;
                    return j10;
                }
                if (d0VarP.f35393b == d0VarP.f35394c) {
                    eVar.f35399a = d0VarP.a();
                    e0.a(d0VarP);
                }
            } catch (DataFormatException e10) {
                throw new IOException(e10);
            }
        }
        return 0L;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        if (this.f35450d) {
            return;
        }
        this.f35448b.end();
        this.f35450d = true;
        this.f35447a.close();
    }

    @Override // vd.i0
    public final long read(e eVar, long j) throws IOException {
        do {
            long jA = a(eVar, j);
            if (jA > 0) {
                return jA;
            }
            Inflater inflater = this.f35448b;
            if (inflater.finished() || inflater.needsDictionary()) {
                return -1L;
            }
        } while (!this.f35447a.exhausted());
        throw new EOFException("source exhausted prematurely");
    }

    @Override // vd.i0
    public final j0 timeout() {
        return this.f35447a.f35388a.timeout();
    }
}
