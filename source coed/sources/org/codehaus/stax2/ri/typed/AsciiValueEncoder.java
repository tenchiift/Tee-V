package org.codehaus.stax2.ri.typed;

/* JADX INFO: loaded from: classes.dex */
public abstract class AsciiValueEncoder {
    protected static final int MIN_CHARS_WITHOUT_FLUSH = 64;

    public final boolean bufferNeedsFlush(int i10) {
        return i10 < 64;
    }

    public abstract int encodeMore(byte[] bArr, int i10, int i11);

    public abstract int encodeMore(char[] cArr, int i10, int i11);

    public abstract boolean isCompleted();
}
