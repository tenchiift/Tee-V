package vd;

import java.io.IOException;
import java.nio.channels.WritableByteChannel;

/* JADX INFO: loaded from: classes3.dex */
public interface f extends g0, WritableByteChannel {
    long O(i0 i0Var) throws IOException;

    f c(h hVar) throws IOException;

    f emit() throws IOException;

    f emitCompleteSegments() throws IOException;

    @Override // vd.g0, java.io.Flushable
    void flush() throws IOException;

    e getBuffer();

    f o(int i10, byte[] bArr, int i11) throws IOException;

    f write(byte[] bArr) throws IOException;

    f writeByte(int i10) throws IOException;

    f writeDecimalLong(long j) throws IOException;

    f writeHexadecimalUnsignedLong(long j) throws IOException;

    f writeInt(int i10) throws IOException;

    f writeShort(int i10) throws IOException;

    f writeUtf8(String str) throws IOException;
}
