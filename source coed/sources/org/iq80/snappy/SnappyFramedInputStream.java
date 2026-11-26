package org.iq80.snappy;

import androidx.appcompat.view.menu.r;
import androidx.appcompat.widget.p;
import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
public class SnappyFramedInputStream extends AbstractSnappyInputStream {
    public SnappyFramedInputStream(InputStream inputStream, boolean z10) throws IOException {
        super(inputStream, 65536, 4, z10, SnappyFramed.HEADER_BYTES);
    }

    @Override // org.iq80.snappy.AbstractSnappyInputStream, java.io.InputStream
    public /* bridge */ /* synthetic */ int available() throws IOException {
        return super.available();
    }

    @Override // org.iq80.snappy.AbstractSnappyInputStream, java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
    public /* bridge */ /* synthetic */ void close() throws IOException {
        super.close();
    }

    @Override // org.iq80.snappy.AbstractSnappyInputStream
    public AbstractSnappyInputStream.FrameData getFrameData(byte[] bArr, byte[] bArr2, int i10) {
        return new AbstractSnappyInputStream.FrameData(((bArr2[3] & 255) << 24) | ((bArr2[2] & 255) << 16) | ((bArr2[1] & 255) << 8) | (bArr2[0] & 255), 4);
    }

    /* JADX WARN: Code duplicated, block: B:20:0x0059  */
    /* JADX WARN: Code duplicated, block: B:22:0x005f  */
    @Override // org.iq80.snappy.AbstractSnappyInputStream
    public AbstractSnappyInputStream.FrameMetaData getFrameMetaData(byte[] bArr) throws IOException {
        AbstractSnappyInputStream.FrameAction frameAction;
        int i10 = (bArr[1] & 255) | ((bArr[2] & 255) << 8) | ((bArr[3] & 255) << 16);
        int i11 = 0;
        int i12 = bArr[0] & 255;
        if (i12 != 0) {
            if (i12 == 1) {
                frameAction = AbstractSnappyInputStream.FrameAction.RAW;
            } else if (i12 == 255) {
                i11 = 6;
                if (i10 != 6) {
                    throw new IOException(r.f(i10, "stream identifier chunk with invalid length: "));
                }
                frameAction = AbstractSnappyInputStream.FrameAction.SKIP;
            } else {
                if (i12 <= 127) {
                    throw new IOException("unsupported unskippable chunk: " + Integer.toHexString(i12));
                }
                frameAction = AbstractSnappyInputStream.FrameAction.SKIP;
            }
            if (i10 >= i11) {
                return new AbstractSnappyInputStream.FrameMetaData(frameAction, i10);
            }
            StringBuilder sbB = p.b(i10, "invalid length: ", " for chunk flag: ");
            sbB.append(Integer.toHexString(i12));
            throw new IOException(sbB.toString());
        }
        frameAction = AbstractSnappyInputStream.FrameAction.UNCOMPRESS;
        i11 = 5;
        if (i10 >= i11) {
            return new AbstractSnappyInputStream.FrameMetaData(frameAction, i10);
        }
        StringBuilder sbB2 = p.b(i10, "invalid length: ", " for chunk flag: ");
        sbB2.append(Integer.toHexString(i12));
        throw new IOException(sbB2.toString());
    }

    @Override // org.iq80.snappy.AbstractSnappyInputStream, java.io.InputStream
    public /* bridge */ /* synthetic */ int read() throws IOException {
        return super.read();
    }

    @Override // org.iq80.snappy.AbstractSnappyInputStream, java.io.InputStream
    public /* bridge */ /* synthetic */ int read(byte[] bArr, int i10, int i11) throws IOException {
        return super.read(bArr, i10, i11);
    }
}
