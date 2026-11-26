package okhttp3.internal.ws;

import java.io.Closeable;
import java.io.IOException;
import java.util.zip.Deflater;
import jd.a;
import vd.b;
import vd.e;
import vd.h;
import vd.i;

/* JADX INFO: loaded from: classes3.dex */
public final class MessageDeflater implements Closeable {
    private final e deflatedBytes;
    private final Deflater deflater;
    private final i deflaterSink;
    private final boolean noContextTakeover;

    public MessageDeflater(boolean z10) {
        this.noContextTakeover = z10;
        e eVar = new e();
        this.deflatedBytes = eVar;
        Deflater deflater = new Deflater(-1, true);
        this.deflater = deflater;
        this.deflaterSink = new i(eVar, deflater);
    }

    private final boolean endsWith(e eVar, h hVar) {
        return eVar.M(eVar.f35400b - ((long) hVar.p()), hVar);
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws Throwable {
        this.deflaterSink.close();
    }

    public final void deflate(e eVar) throws IOException {
        if (this.deflatedBytes.f35400b != 0) {
            throw new IllegalArgumentException("Failed requirement.");
        }
        if (this.noContextTakeover) {
            this.deflater.reset();
        }
        this.deflaterSink.write(eVar, eVar.f35400b);
        this.deflaterSink.flush();
        if (endsWith(this.deflatedBytes, MessageDeflaterKt.EMPTY_DEFLATE_BLOCK)) {
            e eVar2 = this.deflatedBytes;
            long j = eVar2.f35400b - ((long) 4);
            e.a aVarL = eVar2.l(b.f35379a);
            try {
                aVarL.a(j);
                aVarL.close();
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    a.c(aVarL, th2);
                    throw th3;
                }
            }
        } else {
            this.deflatedBytes.r(0);
        }
        e eVar3 = this.deflatedBytes;
        eVar.write(eVar3, eVar3.f35400b);
    }
}
