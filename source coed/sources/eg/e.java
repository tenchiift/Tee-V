package eg;

import androidx.appcompat.view.menu.r;
import androidx.appcompat.widget.q;
import java.io.BufferedInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    public static abstract class a {

        /* JADX INFO: renamed from: eg.e$a$a, reason: collision with other inner class name */
        public static final class C0224a extends a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final String f22625a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final d.a f22626b;

            public C0224a(String str, d.a aVar) {
                this.f22625a = str;
                this.f22626b = aVar;
            }
        }

        public static final class b extends a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final String f22627a;

            public b(String str) {
                this.f22627a = str;
            }
        }
    }

    public static byte[] a(String str) {
        byte[] bytes = str.getBytes(xc.a.f36811b);
        byte[] bArr = new byte[bytes.length];
        int length = bytes.length;
        for (int i10 = 0; i10 < length; i10++) {
            bArr[(bytes.length - 1) - i10] = (byte) (bytes[i10] ^ 255);
        }
        return bArr;
    }

    public static Integer b(BufferedInputStream bufferedInputStream) throws IOException {
        int i10 = bufferedInputStream.read();
        int i11 = bufferedInputStream.read();
        int i12 = bufferedInputStream.read();
        int i13 = bufferedInputStream.read();
        if (i10 < 0 || i11 < 0 || i12 < 0 || i13 < 0) {
            return null;
        }
        return Integer.valueOf(i13 | (i10 << 24) | (i11 << 16) | (i12 << 8));
    }

    public static a c(BufferedInputStream bufferedInputStream) throws IOException {
        int i10 = bufferedInputStream.read();
        if (i10 >= 0) {
            boolean z10 = (i10 & 128) != 0;
            int i11 = i10 & 127;
            if (i11 != 0) {
                byte[] bArr = new byte[i11];
                if (bufferedInputStream.read(bArr) >= i11) {
                    byte[] bArr2 = new byte[i11];
                    for (int i12 = 0; i12 < i11; i12++) {
                        bArr2[(i11 - 1) - i12] = (byte) (bArr[i12] ^ 255);
                    }
                    String str = new String(bArr2, xc.a.f36811b);
                    if (!z10) {
                        return new a.b(str);
                    }
                    int i13 = bufferedInputStream.read();
                    int i14 = bufferedInputStream.read();
                    Short shValueOf = (i13 < 0 || i14 < 0) ? null : Short.valueOf((short) ((i13 << 8) | i14));
                    if (shValueOf != null) {
                        short sShortValue = shValueOf.shortValue();
                        Integer numValueOf = Integer.valueOf(((sShortValue & 65535) >> 7) & 511);
                        Integer numValueOf2 = Integer.valueOf(sShortValue & 127);
                        int iIntValue = numValueOf.intValue();
                        int iIntValue2 = numValueOf2.intValue();
                        Integer numB = b(bufferedInputStream);
                        if (numB != null) {
                            int iIntValue3 = numB.intValue();
                            Integer numB2 = b(bufferedInputStream);
                            if (numB2 != null) {
                                int iIntValue4 = numB2.intValue();
                                int i15 = bufferedInputStream.read();
                                int i16 = bufferedInputStream.read();
                                Short shValueOf2 = (i15 < 0 || i16 < 0) ? null : Short.valueOf((short) ((i15 << 8) | i16));
                                if (shValueOf2 != null) {
                                    int iShortValue = 65535 & shValueOf2.shortValue();
                                    int i17 = iShortValue == 0 ? 0 : (int) ((((long) iShortValue) * ((long) 600)) + 1767225600);
                                    Integer numB3 = b(bufferedInputStream);
                                    if (numB3 != null) {
                                        return new a.C0224a(str, new d.a((short) iIntValue, iIntValue3, iIntValue4, i17, numB3.intValue(), (byte) iIntValue2));
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        return null;
    }

    public static void d(ByteArrayOutputStream byteArrayOutputStream, String str, d.a aVar) throws IOException {
        short s10;
        byte[] bArrA = a(str);
        if (bArrA.length > 127) {
            throw new IllegalArgumentException(q.d(bArrA.length, "Key too long: ", " bytes (max 127)").toString());
        }
        byteArrayOutputStream.write((bArrA.length & 127) | 128);
        byteArrayOutputStream.write(bArrA);
        short s11 = aVar.f22616a;
        int i10 = aVar.f22621f & 127;
        if (s11 < 0 || s11 >= 512) {
            throw new IllegalArgumentException(r.f(s11, "Shard ID must be 0-511, got ").toString());
        }
        if (i10 < 0 || i10 >= 128) {
            throw new IllegalArgumentException(r.f(i10, "Version must be 0-127, got ").toString());
        }
        short s12 = (short) ((s11 << 7) | i10);
        byteArrayOutputStream.write((s12 >> 8) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
        byteArrayOutputStream.write(s12 & 255);
        f(byteArrayOutputStream, aVar.f22617b);
        f(byteArrayOutputStream, aVar.f22618c);
        int i11 = aVar.f22619d;
        if (i11 == 0) {
            s10 = 0;
        } else {
            long j = 600;
            int i12 = (int) ((((((long) i11) - 1767225600) + j) - 1) / j);
            s10 = (i12 < 0 || i12 >= 65536) ? (short) 432 : (short) i12;
        }
        byteArrayOutputStream.write((s10 >> 8) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
        byteArrayOutputStream.write(s10 & 255);
        f(byteArrayOutputStream, aVar.f22620e);
    }

    public static void e(ByteArrayOutputStream byteArrayOutputStream, String str) throws IOException {
        byte[] bArrA = a(str);
        if (bArrA.length > 127) {
            throw new IllegalArgumentException(q.d(bArrA.length, "Key too long: ", " bytes (max 127)").toString());
        }
        byteArrayOutputStream.write(bArrA.length & 127);
        byteArrayOutputStream.write(bArrA);
    }

    public static void f(ByteArrayOutputStream byteArrayOutputStream, int i10) {
        byteArrayOutputStream.write((i10 >> 24) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
        byteArrayOutputStream.write((i10 >> 16) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
        byteArrayOutputStream.write((i10 >> 8) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
        byteArrayOutputStream.write(i10 & SnappyFramed.STREAM_IDENTIFIER_FLAG);
    }
}
