package a3;

import java.io.IOException;
import vd.g0;
import vd.m;

/* JADX INFO: loaded from: classes.dex */
public final class f extends m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b f321a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f322b;

    public f(g0 g0Var, b bVar) {
        super(g0Var);
        this.f321a = bVar;
    }

    @Override // vd.m, vd.g0, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        try {
            super.close();
        } catch (IOException e10) {
            this.f322b = true;
            this.f321a.invoke(e10);
        }
    }

    @Override // vd.m, vd.g0, java.io.Flushable
    public final void flush() throws IOException {
        try {
            super.flush();
        } catch (IOException e10) {
            this.f322b = true;
            this.f321a.invoke(e10);
        }
    }

    @Override // vd.m, vd.g0
    public final void write(vd.e eVar, long j) throws IOException {
        if (this.f322b) {
            eVar.skip(j);
            return;
        }
        try {
            super.write(eVar, j);
        } catch (IOException e10) {
            this.f322b = true;
            this.f321a.invoke(e10);
        }
    }
}
