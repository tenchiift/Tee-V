package okhttp3.internal.cache;

import cc.r;
import java.io.EOFException;
import java.io.IOException;
import pc.l;
import vd.e;
import vd.g0;
import vd.m;

/* JADX INFO: loaded from: classes3.dex */
public class FaultHidingSink extends m {
    private boolean hasErrors;
    private final l<IOException, r> onException;

    /* JADX WARN: Multi-variable type inference failed */
    public FaultHidingSink(g0 g0Var, l<? super IOException, r> lVar) {
        super(g0Var);
        this.onException = lVar;
    }

    @Override // vd.m, vd.g0, java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        if (this.hasErrors) {
            return;
        }
        try {
            super.close();
        } catch (IOException e10) {
            this.hasErrors = true;
            this.onException.invoke(e10);
        }
    }

    @Override // vd.m, vd.g0, java.io.Flushable
    public void flush() {
        if (this.hasErrors) {
            return;
        }
        try {
            super.flush();
        } catch (IOException e10) {
            this.hasErrors = true;
            this.onException.invoke(e10);
        }
    }

    public final l<IOException, r> getOnException() {
        return this.onException;
    }

    @Override // vd.m, vd.g0
    public void write(e eVar, long j) throws EOFException {
        if (this.hasErrors) {
            eVar.skip(j);
            return;
        }
        try {
            super.write(eVar, j);
        } catch (IOException e10) {
            this.hasErrors = true;
            this.onException.invoke(e10);
        }
    }
}
