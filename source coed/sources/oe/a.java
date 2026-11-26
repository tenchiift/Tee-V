package oe;

import java.io.IOException;
import org.msgpack.core.buffer.ArrayBufferOutput;

/* JADX INFO: loaded from: classes.dex */
public final class a extends i {
    public final byte[] F() {
        try {
            flush();
            return ((ArrayBufferOutput) this.f29851d).toByteArray();
        } catch (IOException e10) {
            throw new RuntimeException(e10);
        }
    }
}
