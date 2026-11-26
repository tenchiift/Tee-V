package com.applovin.shadow.okio;

import a1.h;
import java.io.Closeable;
import pc.l;

/* JADX INFO: loaded from: classes.dex */
final /* synthetic */ class Okio__OkioKt {
    public static final Sink blackhole() {
        return new BlackholeSink();
    }

    public static final BufferedSink buffer(Sink sink) {
        return new RealBufferedSink(sink);
    }

    public static final BufferedSource buffer(Source source) {
        return new RealBufferedSource(source);
    }

    public static final <T extends Closeable, R> R use(T t10, l<? super T, ? extends R> lVar) throws Throwable {
        R r10;
        Throwable th2 = null;
        try {
            r10 = (R) lVar.invoke(t10);
            if (t10 != null) {
                try {
                    t10.close();
                } catch (Throwable th3) {
                    th2 = th3;
                }
            }
        } catch (Throwable th4) {
            if (t10 != null) {
                try {
                    t10.close();
                } catch (Throwable th5) {
                    h.b(th4, th5);
                }
            }
            th2 = th4;
            r10 = null;
        }
        if (th2 == null) {
            return r10;
        }
        throw th2;
    }
}
