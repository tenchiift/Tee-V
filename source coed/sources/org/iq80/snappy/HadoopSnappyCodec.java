package org.iq80.snappy;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import org.apache.hadoop.io.compress.CompressionCodec;
import org.apache.hadoop.io.compress.CompressionInputStream;
import org.apache.hadoop.io.compress.CompressionOutputStream;
import org.apache.hadoop.io.compress.Compressor;
import org.apache.hadoop.io.compress.Decompressor;

/* JADX INFO: loaded from: classes.dex */
public class HadoopSnappyCodec implements CompressionCodec {

    public static class SnappyCompressionInputStream extends CompressionInputStream {
        public SnappyCompressionInputStream(InputStream inputStream) throws IOException {
            super(new SnappyInputStream(inputStream));
        }

        public int read() throws IOException {
            return this.in.read();
        }

        public int read(byte[] bArr, int i10, int i11) throws IOException {
            return this.in.read(bArr, i10, i11);
        }

        public void resetState() throws IOException {
            throw new UnsupportedOperationException("resetState not supported for Snappy");
        }
    }

    public static class SnappyCompressionOutputStream extends CompressionOutputStream {
        public SnappyCompressionOutputStream(OutputStream outputStream) throws IOException {
            super(new SnappyOutputStream(outputStream));
        }

        public void finish() throws IOException {
            this.out.flush();
        }

        public void resetState() throws IOException {
            this.out.flush();
        }

        public void write(int i10) throws IOException {
            this.out.write(i10);
        }

        public void write(byte[] bArr, int i10, int i11) throws IOException {
            this.out.write(bArr, i10, i11);
        }
    }

    public Compressor createCompressor() {
        throw new UnsupportedOperationException("Snappy Compressor is not supported");
    }

    public Decompressor createDecompressor() {
        throw new UnsupportedOperationException("Snappy Decompressor is not supported");
    }

    public CompressionInputStream createInputStream(InputStream inputStream) throws IOException {
        return new SnappyCompressionInputStream(inputStream);
    }

    public CompressionInputStream createInputStream(InputStream inputStream, Decompressor decompressor) throws IOException {
        throw new UnsupportedOperationException("Snappy Decompressor is not supported");
    }

    public CompressionOutputStream createOutputStream(OutputStream outputStream) throws IOException {
        return new SnappyCompressionOutputStream(outputStream);
    }

    public CompressionOutputStream createOutputStream(OutputStream outputStream, Compressor compressor) throws IOException {
        throw new UnsupportedOperationException("Snappy Compressor is not supported");
    }

    public Class<? extends Compressor> getCompressorType() {
        throw new UnsupportedOperationException("Snappy Compressor is not supported");
    }

    public Class<? extends Decompressor> getDecompressorType() {
        throw new UnsupportedOperationException("Snappy Decompressor is not supported");
    }

    public String getDefaultExtension() {
        return ".snappy";
    }
}
