package se;

import a8.d;
import java.io.EOFException;
import java.io.IOException;
import java.io.InputStream;
import java.util.zip.CRC32;
import qe.f;
import qe.y;

/* JADX INFO: loaded from: classes.dex */
public final class a extends d {
    public static c s(int i10, byte[] bArr) throws y {
        if (bArr[i10] == 0) {
            byte b10 = bArr[i10 + 1];
            if ((b10 & 255) < 16) {
                c cVar = new c();
                cVar.f32669a = b10;
                return cVar;
            }
        }
        throw new y();
    }

    public static long t(InputStream inputStream) throws IOException {
        int i10 = inputStream.read();
        if (i10 == -1) {
            throw new EOFException();
        }
        long j = i10 & 127;
        int i11 = 0;
        while ((i10 & 128) != 0) {
            i11++;
            if (i11 >= 9) {
                throw new f();
            }
            i10 = inputStream.read();
            if (i10 == -1) {
                throw new EOFException();
            }
            if (i10 == 0) {
                throw new f();
            }
            j |= ((long) (i10 & 127)) << (i11 * 7);
        }
        return j;
    }

    public static boolean u(int i10, int i11, byte[] bArr, int i12) {
        CRC32 crc32 = new CRC32();
        crc32.update(bArr, i10, i11);
        long value = crc32.getValue();
        for (int i13 = 0; i13 < 4; i13++) {
            if (((byte) (value >>> (i13 * 8))) != bArr[i12 + i13]) {
                return false;
            }
        }
        return true;
    }
}
