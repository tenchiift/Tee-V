package vd;

import java.io.IOException;
import java.io.InputStream;
import java.nio.channels.ReadableByteChannel;
import java.nio.charset.Charset;

/* JADX INFO: loaded from: classes3.dex */
public interface g extends i0, ReadableByteChannel {
    long C(b0 b0Var) throws IOException;

    boolean M(long j, h hVar) throws IOException;

    boolean exhausted() throws IOException;

    e getBuffer();

    long indexOf(byte b10, long j, long j10) throws IOException;

    InputStream inputStream();

    void j(e eVar, long j) throws IOException;

    c0 peek();

    byte readByte() throws IOException;

    byte[] readByteArray() throws IOException;

    h readByteString() throws IOException;

    h readByteString(long j) throws IOException;

    long readDecimalLong() throws IOException;

    void readFully(byte[] bArr) throws IOException;

    long readHexadecimalUnsignedLong() throws IOException;

    int readInt() throws IOException;

    int readIntLe() throws IOException;

    long readLong() throws IOException;

    short readShort() throws IOException;

    short readShortLe() throws IOException;

    String readString(Charset charset) throws IOException;

    String readUtf8LineStrict() throws IOException;

    String readUtf8LineStrict(long j) throws IOException;

    boolean request(long j) throws IOException;

    void require(long j) throws IOException;

    void skip(long j) throws IOException;

    int z(x xVar) throws IOException;
}
