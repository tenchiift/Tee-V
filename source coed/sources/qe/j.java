package qe;

import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
public final class j extends InputStream {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public InputStream f31698a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final te.a f31699b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public IOException f31700c = null;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final byte[] f31701d = new byte[1];

    public j(InputStream inputStream, int i10) {
        inputStream.getClass();
        this.f31698a = inputStream;
        this.f31699b = new te.a(i10);
    }

    @Override // java.io.InputStream
    public final int available() throws IOException {
        InputStream inputStream = this.f31698a;
        if (inputStream == null) {
            throw new b0("Stream closed");
        }
        IOException iOException = this.f31700c;
        if (iOException == null) {
            return inputStream.available();
        }
        throw iOException;
    }

    @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        InputStream inputStream = this.f31698a;
        if (inputStream != null) {
            try {
                inputStream.close();
            } finally {
                this.f31698a = null;
            }
        }
    }

    @Override // java.io.InputStream
    public final int read() throws IOException {
        byte[] bArr = this.f31701d;
        if (read(bArr, 0, 1) == -1) {
            return -1;
        }
        return bArr[0] & 255;
    }

    @Override // java.io.InputStream
    public final int read(byte[] bArr, int i10, int i11) throws IOException {
        if (i11 == 0) {
            return 0;
        }
        InputStream inputStream = this.f31698a;
        if (inputStream == null) {
            throw new b0("Stream closed");
        }
        IOException iOException = this.f31700c;
        if (iOException != null) {
            throw iOException;
        }
        try {
            int i12 = inputStream.read(bArr, i10, i11);
            if (i12 == -1) {
                return -1;
            }
            te.a aVar = this.f31699b;
            byte[] bArr2 = aVar.f34431b;
            int i13 = aVar.f34430a;
            int iMin = Math.min(i12, i13);
            int i14 = 0;
            while (i14 < iMin) {
                int i15 = i10 + i14;
                bArr[i15] = (byte) (bArr[i15] + bArr2[i14]);
                i14++;
            }
            while (i14 < i12) {
                int i16 = i10 + i14;
                bArr[i16] = (byte) (bArr[i16] + bArr[i16 - i13]);
                i14++;
            }
            if (i12 >= i13) {
                System.arraycopy(bArr, (i10 + i12) - i13, bArr2, 0, i13);
                return i12;
            }
            int i17 = i13 - i14;
            System.arraycopy(bArr2, i14, bArr2, 0, i17);
            System.arraycopy(bArr, i10, bArr2, i17, i12);
            return i12;
        } catch (IOException e10) {
            this.f31700c = e10;
            throw e10;
        }
    }
}
