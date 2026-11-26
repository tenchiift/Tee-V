package ch;

import cc.r;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.util.zip.GZIPOutputStream;

/* JADX INFO: loaded from: classes4.dex */
public final class c {
    public static String a(byte[] bArr) throws IOException {
        int i10;
        dc.k.A(bArr);
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(bArr.length);
        GZIPOutputStream gZIPOutputStream = new GZIPOutputStream(byteArrayOutputStream);
        try {
            gZIPOutputStream.write(bArr);
            r rVar = r.f5602a;
            gZIPOutputStream.close();
            byte[] byteArray = byteArrayOutputStream.toByteArray();
            byte[] bArr2 = new byte[byteArray.length];
            int length = byteArray.length;
            int i11 = 0;
            int i12 = 0;
            while (i11 < length) {
                int i13 = i12 + 1;
                int i14 = byteArray[i11] & 255;
                switch (i12 % 8) {
                    case 0:
                        i10 = -54;
                        break;
                    case 1:
                        i10 = -2;
                        break;
                    case 2:
                        i10 = -66;
                        break;
                    case 3:
                        i10 = -17;
                        break;
                    case 4:
                        i10 = 105;
                        break;
                    case 5:
                        i10 = 72;
                        break;
                    case 6:
                        i10 = 20;
                        break;
                    default:
                        i10 = 54;
                        break;
                }
                bArr2[i12] = (byte) (i14 ^ i10);
                i11++;
                i12 = i13;
            }
            dc.k.A(bArr2);
            a4.c.e(32);
            return a9.a.d(Integer.toString(1, 32), dc.k.z(bArr2, "", new a(0)));
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                jd.a.c(gZIPOutputStream, th2);
                throw th3;
            }
        }
    }
}
