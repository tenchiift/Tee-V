package vd;

import java.io.Closeable;
import java.io.IOException;

/* JADX INFO: loaded from: classes3.dex */
public interface i0 extends Closeable {
    long read(e eVar, long j) throws IOException;

    j0 timeout();
}
