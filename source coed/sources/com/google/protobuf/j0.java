package com.google.protobuf;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.ref.SoftReference;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.InvalidMarkException;
import java.nio.channels.WritableByteChannel;
import java.nio.charset.Charset;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class j0 extends ByteString.h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ByteBuffer f12520a;

    public class a extends InputStream {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ByteBuffer f12521a;

        public a(j0 j0Var) {
            this.f12521a = j0Var.f12520a.slice();
        }

        @Override // java.io.InputStream
        public final int available() throws IOException {
            return this.f12521a.remaining();
        }

        @Override // java.io.InputStream
        public final void mark(int i10) {
            this.f12521a.mark();
        }

        @Override // java.io.InputStream
        public final boolean markSupported() {
            return true;
        }

        @Override // java.io.InputStream
        public final int read() throws IOException {
            ByteBuffer byteBuffer = this.f12521a;
            if (byteBuffer.hasRemaining()) {
                return byteBuffer.get() & 255;
            }
            return -1;
        }

        @Override // java.io.InputStream
        public final int read(byte[] bArr, int i10, int i11) throws IOException {
            ByteBuffer byteBuffer = this.f12521a;
            if (!byteBuffer.hasRemaining()) {
                return -1;
            }
            int iMin = Math.min(i11, byteBuffer.remaining());
            byteBuffer.get(bArr, i10, iMin);
            return iMin;
        }

        @Override // java.io.InputStream
        public final void reset() throws IOException {
            try {
                this.f12521a.reset();
            } catch (InvalidMarkException e10) {
                throw new IOException(e10);
            }
        }
    }

    public j0(ByteBuffer byteBuffer) {
        Internal.checkNotNull(byteBuffer, "buffer");
        this.f12520a = byteBuffer.slice().order(ByteOrder.nativeOrder());
    }

    @Override // com.google.protobuf.ByteString.h
    public final boolean a(ByteString.h hVar, int i10, int i11) {
        return substring(0, i11).equals(hVar.substring(i10, i11 + i10));
    }

    @Override // com.google.protobuf.ByteString
    public final ByteBuffer asReadOnlyByteBuffer() {
        return this.f12520a.asReadOnlyBuffer();
    }

    @Override // com.google.protobuf.ByteString
    public final List<ByteBuffer> asReadOnlyByteBufferList() {
        return Collections.singletonList(this.f12520a.asReadOnlyBuffer());
    }

    public final ByteBuffer b(int i10, int i11) {
        ByteBuffer byteBuffer = this.f12520a;
        if (i10 < byteBuffer.position() || i11 > byteBuffer.limit() || i10 > i11) {
            throw new IllegalArgumentException(String.format("Invalid indices [%d, %d]", Integer.valueOf(i10), Integer.valueOf(i11)));
        }
        ByteBuffer byteBufferSlice = byteBuffer.slice();
        byteBufferSlice.position(i10 - byteBuffer.position());
        byteBufferSlice.limit(i11 - byteBuffer.position());
        return byteBufferSlice;
    }

    @Override // com.google.protobuf.ByteString
    public final byte byteAt(int i10) {
        try {
            return this.f12520a.get(i10);
        } catch (ArrayIndexOutOfBoundsException e10) {
            throw e10;
        } catch (IndexOutOfBoundsException e11) {
            throw new ArrayIndexOutOfBoundsException(e11.getMessage());
        }
    }

    @Override // com.google.protobuf.ByteString
    public final void copyTo(ByteBuffer byteBuffer) {
        byteBuffer.put(this.f12520a.slice());
    }

    @Override // com.google.protobuf.ByteString
    public final void copyToInternal(byte[] bArr, int i10, int i11, int i12) {
        ByteBuffer byteBufferSlice = this.f12520a.slice();
        byteBufferSlice.position(i10);
        byteBufferSlice.get(bArr, i11, i12);
    }

    @Override // com.google.protobuf.ByteString
    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof ByteString)) {
            return false;
        }
        ByteString byteString = (ByteString) obj;
        ByteBuffer byteBuffer = this.f12520a;
        if (byteBuffer.remaining() != byteString.size()) {
            return false;
        }
        if (byteBuffer.remaining() == 0) {
            return true;
        }
        if (obj instanceof j0) {
            return byteBuffer.equals(((j0) obj).f12520a);
        }
        return obj instanceof q0 ? obj.equals(this) : byteBuffer.equals(byteString.asReadOnlyByteBuffer());
    }

    @Override // com.google.protobuf.ByteString
    public final boolean isValidUtf8() {
        y0.b bVar = y0.f12613a;
        ByteBuffer byteBuffer = this.f12520a;
        return bVar.i(byteBuffer, 0, byteBuffer.position(), byteBuffer.remaining()) == 0;
    }

    @Override // com.google.protobuf.ByteString
    public final CodedInputStream newCodedInput() {
        return CodedInputStream.newInstance(this.f12520a, true);
    }

    @Override // com.google.protobuf.ByteString
    public final InputStream newInput() {
        return new a(this);
    }

    @Override // com.google.protobuf.ByteString
    public final int partialHash(int i10, int i11, int i12) {
        for (int i13 = i11; i13 < i11 + i12; i13++) {
            i10 = (i10 * 31) + this.f12520a.get(i13);
        }
        return i10;
    }

    @Override // com.google.protobuf.ByteString
    public final int partialIsValidUtf8(int i10, int i11, int i12) {
        return y0.f12613a.i(this.f12520a, i10, i11, i12 + i11);
    }

    @Override // com.google.protobuf.ByteString
    public final int size() {
        return this.f12520a.remaining();
    }

    @Override // com.google.protobuf.ByteString
    public final ByteString substring(int i10, int i11) {
        try {
            return new j0(b(i10, i11));
        } catch (ArrayIndexOutOfBoundsException e10) {
            throw e10;
        } catch (IndexOutOfBoundsException e11) {
            throw new ArrayIndexOutOfBoundsException(e11.getMessage());
        }
    }

    @Override // com.google.protobuf.ByteString
    public final String toStringInternal(Charset charset) {
        byte[] byteArray;
        int length;
        int iPosition;
        ByteBuffer byteBuffer = this.f12520a;
        if (byteBuffer.hasArray()) {
            byteArray = byteBuffer.array();
            iPosition = byteBuffer.position() + byteBuffer.arrayOffset();
            length = byteBuffer.remaining();
        } else {
            byteArray = toByteArray();
            length = byteArray.length;
            iPosition = 0;
        }
        return new String(byteArray, iPosition, length, charset);
    }

    @Override // com.google.protobuf.ByteString
    public final void writeTo(ByteOutput byteOutput) throws IOException {
        byteOutput.writeLazy(this.f12520a.slice());
    }

    @Override // com.google.protobuf.ByteString
    public final void writeTo(OutputStream outputStream) throws IOException {
        outputStream.write(toByteArray());
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0066 A[Catch: all -> 0x0041, TryCatch #0 {all -> 0x0041, blocks: (B:7:0x0025, B:9:0x002b, B:12:0x0044, B:14:0x004d, B:16:0x0055, B:20:0x0062, B:21:0x0066, B:26:0x0084, B:28:0x0087, B:33:0x009f, B:35:0x00a5, B:30:0x0091, B:32:0x0097, B:24:0x007b), top: B:41:0x0025 }] */
    /* JADX WARN: Code duplicated, block: B:23:0x007a  */
    /* JADX WARN: Code duplicated, block: B:24:0x007b A[Catch: all -> 0x0041, TryCatch #0 {all -> 0x0041, blocks: (B:7:0x0025, B:9:0x002b, B:12:0x0044, B:14:0x004d, B:16:0x0055, B:20:0x0062, B:21:0x0066, B:26:0x0084, B:28:0x0087, B:33:0x009f, B:35:0x00a5, B:30:0x0091, B:32:0x0097, B:24:0x007b), top: B:41:0x0025 }] */
    /* JADX WARN: Code duplicated, block: B:30:0x0091 A[Catch: all -> 0x0041, TryCatch #0 {all -> 0x0041, blocks: (B:7:0x0025, B:9:0x002b, B:12:0x0044, B:14:0x004d, B:16:0x0055, B:20:0x0062, B:21:0x0066, B:26:0x0084, B:28:0x0087, B:33:0x009f, B:35:0x00a5, B:30:0x0091, B:32:0x0097, B:24:0x007b), top: B:41:0x0025 }] */
    /* JADX WARN: Code duplicated, block: B:32:0x0097 A[Catch: all -> 0x0041, TryCatch #0 {all -> 0x0041, blocks: (B:7:0x0025, B:9:0x002b, B:12:0x0044, B:14:0x004d, B:16:0x0055, B:20:0x0062, B:21:0x0066, B:26:0x0084, B:28:0x0087, B:33:0x009f, B:35:0x00a5, B:30:0x0091, B:32:0x0097, B:24:0x007b), top: B:41:0x0025 }] */
    /* JADX WARN: Code duplicated, block: B:35:0x00a5 A[Catch: all -> 0x0041, LOOP:0: B:33:0x009f->B:35:0x00a5, LOOP_END, TRY_LEAVE, TryCatch #0 {all -> 0x0041, blocks: (B:7:0x0025, B:9:0x002b, B:12:0x0044, B:14:0x004d, B:16:0x0055, B:20:0x0062, B:21:0x0066, B:26:0x0084, B:28:0x0087, B:33:0x009f, B:35:0x00a5, B:30:0x0091, B:32:0x0097, B:24:0x007b), top: B:41:0x0025 }] */
    @Override // com.google.protobuf.ByteString
    public final void writeToInternal(OutputStream outputStream, int i10, int i11) throws IOException {
        int iMax;
        ThreadLocal<SoftReference<byte[]>> threadLocal;
        SoftReference<byte[]> softReference;
        int length;
        WritableByteChannel writableByteChannel;
        ByteBuffer byteBuffer = this.f12520a;
        if (byteBuffer.hasArray()) {
            outputStream.write(byteBuffer.array(), byteBuffer.position() + byteBuffer.arrayOffset() + i10, i11);
            return;
        }
        ByteBuffer byteBufferB = b(i10, i11 + i10);
        ThreadLocal<SoftReference<byte[]>> threadLocal2 = e.f12482a;
        int iPosition = byteBufferB.position();
        try {
            if (byteBufferB.hasArray()) {
                outputStream.write(byteBufferB.array(), byteBufferB.arrayOffset() + byteBufferB.position(), byteBufferB.remaining());
            } else {
                long j = e.f12484c;
                byte[] bArr = null;
                if (j < 0 || !e.f12483b.isInstance(outputStream)) {
                    iMax = Math.max(byteBufferB.remaining(), 1024);
                    threadLocal = e.f12482a;
                    softReference = threadLocal.get();
                    if (softReference == null) {
                        bArr = softReference.get();
                    }
                    if (bArr != null || ((length = bArr.length) < iMax && length < iMax * 0.5f)) {
                        bArr = new byte[iMax];
                        if (iMax <= 16384) {
                            threadLocal.set(new SoftReference<>(bArr));
                        }
                    }
                    while (byteBufferB.hasRemaining()) {
                        int iMin = Math.min(byteBufferB.remaining(), bArr.length);
                        byteBufferB.get(bArr, 0, iMin);
                        outputStream.write(bArr, 0, iMin);
                    }
                } else {
                    try {
                        writableByteChannel = (WritableByteChannel) x0.f12606c.m(outputStream, j);
                    } catch (ClassCastException unused) {
                        writableByteChannel = null;
                    }
                    if (writableByteChannel != null) {
                        writableByteChannel.write(byteBufferB);
                    } else {
                        iMax = Math.max(byteBufferB.remaining(), 1024);
                        threadLocal = e.f12482a;
                        softReference = threadLocal.get();
                        if (softReference == null) {
                            bArr = softReference.get();
                        }
                        if (bArr != null) {
                            bArr = new byte[iMax];
                            if (iMax <= 16384) {
                                threadLocal.set(new SoftReference<>(bArr));
                            }
                        } else {
                            bArr = new byte[iMax];
                            if (iMax <= 16384) {
                                threadLocal.set(new SoftReference<>(bArr));
                            }
                        }
                        while (byteBufferB.hasRemaining()) {
                            int iMin2 = Math.min(byteBufferB.remaining(), bArr.length);
                            byteBufferB.get(bArr, 0, iMin2);
                            outputStream.write(bArr, 0, iMin2);
                        }
                    }
                }
            }
        } finally {
            byteBufferB.position(iPosition);
        }
    }
}
