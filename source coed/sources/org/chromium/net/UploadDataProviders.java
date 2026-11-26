package org.chromium.net;

import android.os.ParcelFileDescriptor;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.FileChannel;

/* JADX INFO: loaded from: classes.dex */
public final class UploadDataProviders {

    public static class a implements d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ File f30734a;

        public a(File file) {
            this.f30734a = file;
        }

        @Override // org.chromium.net.UploadDataProviders.d
        public final FileChannel a() throws IOException {
            return new FileInputStream(this.f30734a).getChannel();
        }
    }

    public static class b implements d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ ParcelFileDescriptor f30735a;

        public b(ParcelFileDescriptor parcelFileDescriptor) {
            this.f30735a = parcelFileDescriptor;
        }

        @Override // org.chromium.net.UploadDataProviders.d
        public final FileChannel a() throws IOException {
            ParcelFileDescriptor parcelFileDescriptor = this.f30735a;
            if (parcelFileDescriptor.getStatSize() != -1) {
                return new ParcelFileDescriptor.AutoCloseInputStream(parcelFileDescriptor).getChannel();
            }
            parcelFileDescriptor.close();
            throw new IllegalArgumentException("Not a file: " + parcelFileDescriptor);
        }
    }

    public static final class c extends UploadDataProvider {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ByteBuffer f30736a;

        public c(ByteBuffer byteBuffer) {
            this.f30736a = byteBuffer;
        }

        @Override // org.chromium.net.UploadDataProvider
        public final long getLength() {
            return this.f30736a.limit();
        }

        @Override // org.chromium.net.UploadDataProvider
        public final void read(UploadDataSink uploadDataSink, ByteBuffer byteBuffer) {
            if (!byteBuffer.hasRemaining()) {
                throw new IllegalStateException("Cronet passed a buffer with no bytes remaining");
            }
            int iRemaining = byteBuffer.remaining();
            ByteBuffer byteBuffer2 = this.f30736a;
            if (iRemaining >= byteBuffer2.remaining()) {
                byteBuffer.put(byteBuffer2);
            } else {
                int iLimit = byteBuffer2.limit();
                byteBuffer2.limit(byteBuffer.remaining() + byteBuffer2.position());
                byteBuffer.put(byteBuffer2);
                byteBuffer2.limit(iLimit);
            }
            uploadDataSink.onReadSucceeded(false);
        }

        @Override // org.chromium.net.UploadDataProvider
        public final void rewind(UploadDataSink uploadDataSink) {
            this.f30736a.position(0);
            uploadDataSink.onRewindSucceeded();
        }
    }

    public interface d {
        FileChannel a() throws IOException;
    }

    public static final class e extends UploadDataProvider {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public volatile FileChannel f30737a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final d f30738b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Object f30739c = new Object();

        public e(d dVar) {
            this.f30738b = dVar;
        }

        public final FileChannel a() throws IOException {
            if (this.f30737a == null) {
                synchronized (this.f30739c) {
                    try {
                        if (this.f30737a == null) {
                            this.f30737a = this.f30738b.a();
                        }
                    } catch (Throwable th2) {
                        throw th2;
                    }
                }
            }
            return this.f30737a;
        }

        @Override // org.chromium.net.UploadDataProvider, java.io.Closeable, java.lang.AutoCloseable
        public final void close() throws IOException {
            FileChannel fileChannel = this.f30737a;
            if (fileChannel != null) {
                fileChannel.close();
            }
        }

        @Override // org.chromium.net.UploadDataProvider
        public final long getLength() throws IOException {
            return a().size();
        }

        @Override // org.chromium.net.UploadDataProvider
        public final void read(UploadDataSink uploadDataSink, ByteBuffer byteBuffer) throws IOException {
            if (!byteBuffer.hasRemaining()) {
                throw new IllegalStateException("Cronet passed a buffer with no bytes remaining");
            }
            FileChannel fileChannelA = a();
            int i10 = 0;
            while (i10 == 0) {
                int i11 = fileChannelA.read(byteBuffer);
                if (i11 == -1) {
                    break;
                } else {
                    i10 += i11;
                }
            }
            uploadDataSink.onReadSucceeded(false);
        }

        @Override // org.chromium.net.UploadDataProvider
        public final void rewind(UploadDataSink uploadDataSink) throws IOException {
            a().position(0L);
            uploadDataSink.onRewindSucceeded();
        }
    }

    private UploadDataProviders() {
    }

    public static UploadDataProvider create(ParcelFileDescriptor parcelFileDescriptor) {
        return new e(new b(parcelFileDescriptor));
    }

    public static UploadDataProvider create(File file) {
        return new e(new a(file));
    }

    public static UploadDataProvider create(ByteBuffer byteBuffer) {
        return new c(byteBuffer.slice());
    }

    public static UploadDataProvider create(byte[] bArr) {
        return create(bArr, 0, bArr.length);
    }

    public static UploadDataProvider create(byte[] bArr, int i10, int i11) {
        return new c(ByteBuffer.wrap(bArr, i10, i11).slice());
    }
}
