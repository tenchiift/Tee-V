package nc;

import androidx.appcompat.widget.i;
import androidx.lifecycle.s;
import cc.r;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.ByteBuffer;
import java.nio.CharBuffer;
import java.nio.charset.Charset;
import java.nio.charset.CharsetEncoder;
import java.nio.charset.CodingErrorAction;
import java.util.ArrayList;
import java.util.Arrays;
import nc.b.C0287b;
import xc.n;

/* JADX INFO: loaded from: classes3.dex */
public final class d extends i {
    public static String A(File file) throws IOException {
        InputStreamReader inputStreamReader = new InputStreamReader(new FileInputStream(file), xc.a.f36811b);
        try {
            String strC = f.c(inputStreamReader);
            inputStreamReader.close();
            return strC;
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                jd.a.c(inputStreamReader, th2);
                throw th3;
            }
        }
    }

    public static File B(File file, String str) {
        int length;
        int iG;
        File file2 = new File(str);
        String path = file2.getPath();
        char c10 = File.separatorChar;
        int iG2 = n.G(path, c10, 0, 4);
        if (iG2 == 0) {
            if (path.length() <= 1 || path.charAt(1) != c10 || (iG = n.G(path, c10, 2, 4)) < 0) {
                length = 1;
            } else {
                int iG3 = n.G(path, c10, iG + 1, 4);
                length = iG3 >= 0 ? iG3 + 1 : path.length();
            }
        } else if (iG2 <= 0 || path.charAt(iG2 - 1) != ':') {
            length = (iG2 == -1 && n.B(path, ':')) ? path.length() : 0;
        } else {
            length = iG2 + 1;
        }
        if (length > 0) {
            return file2;
        }
        String string = file.toString();
        if ((string.length() == 0) || n.B(string, c10)) {
            return new File(string + file2);
        }
        return new File(string + c10 + file2);
    }

    public static void C(File file, byte[] bArr) throws IOException {
        FileOutputStream fileOutputStream = new FileOutputStream(file);
        try {
            fileOutputStream.write(bArr);
            r rVar = r.f5602a;
            fileOutputStream.close();
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                jd.a.c(fileOutputStream, th2);
                throw th3;
            }
        }
    }

    public static void D(File file, String str) throws IOException {
        Charset charset = xc.a.f36811b;
        FileOutputStream fileOutputStream = new FileOutputStream(file);
        try {
            E(fileOutputStream, str, charset);
            r rVar = r.f5602a;
            fileOutputStream.close();
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                jd.a.c(fileOutputStream, th2);
                throw th3;
            }
        }
    }

    public static final void E(FileOutputStream fileOutputStream, String str, Charset charset) throws IOException {
        if (str.length() < 16384) {
            fileOutputStream.write(str.getBytes(charset));
            return;
        }
        CharsetEncoder charsetEncoderNewEncoder = charset.newEncoder();
        CodingErrorAction codingErrorAction = CodingErrorAction.REPLACE;
        CharsetEncoder charsetEncoderOnUnmappableCharacter = charsetEncoderNewEncoder.onMalformedInput(codingErrorAction).onUnmappableCharacter(codingErrorAction);
        CharBuffer charBufferAllocate = CharBuffer.allocate(8192);
        ByteBuffer byteBufferAllocate = ByteBuffer.allocate(8192 * ((int) Math.ceil(charsetEncoderOnUnmappableCharacter.maxBytesPerChar())));
        int i10 = 0;
        int i11 = 0;
        while (i10 < str.length()) {
            int iMin = Math.min(8192 - i11, str.length() - i10);
            int i12 = i10 + iMin;
            str.getChars(i10, i12, charBufferAllocate.array(), i11);
            charBufferAllocate.limit(iMin + i11);
            i11 = 1;
            if (!charsetEncoderOnUnmappableCharacter.encode(charBufferAllocate, byteBufferAllocate, i12 == str.length()).isUnderflow()) {
                throw new IllegalStateException("Check failed.");
            }
            fileOutputStream.write(byteBufferAllocate.array(), 0, byteBufferAllocate.position());
            if (charBufferAllocate.position() != charBufferAllocate.limit()) {
                charBufferAllocate.put(0, charBufferAllocate.get());
            } else {
                i11 = 0;
            }
            charBufferAllocate.clear();
            byteBufferAllocate.clear();
            i10 = i12;
        }
    }

    public static boolean w(File file) {
        b.C0287b c0287b = new b(file, c.f28973b).new C0287b();
        while (true) {
            boolean z10 = true;
            while (c0287b.hasNext()) {
                File file2 = (File) c0287b.next();
                if (file2.delete() || !file2.exists()) {
                    if (z10) {
                    }
                }
                z10 = false;
            }
            return z10;
        }
    }

    public static String x(File file) {
        return n.e0('.', file.getName(), "");
    }

    public static byte[] y(File file) throws IOException {
        FileInputStream fileInputStream = new FileInputStream(file);
        try {
            long length = file.length();
            if (length > 2147483647L) {
                throw new OutOfMemoryError("File " + file + " is too big (" + length + " bytes) to fit in memory.");
            }
            int i10 = (int) length;
            byte[] bArrCopyOf = new byte[i10];
            int i11 = i10;
            int i12 = 0;
            while (i11 > 0) {
                int i13 = fileInputStream.read(bArrCopyOf, i12, i11);
                if (i13 < 0) {
                    break;
                }
                i11 -= i13;
                i12 += i13;
            }
            if (i11 > 0) {
                bArrCopyOf = Arrays.copyOf(bArrCopyOf, i12);
            } else {
                int i14 = fileInputStream.read();
                if (i14 != -1) {
                    a aVar = new a(8193);
                    aVar.write(i14);
                    s.g(fileInputStream, aVar);
                    int size = aVar.size() + i10;
                    if (size < 0) {
                        throw new OutOfMemoryError("File " + file + " is too big to fit in memory.");
                    }
                    byte[] bArrA = aVar.a();
                    bArrCopyOf = Arrays.copyOf(bArrCopyOf, size);
                    System.arraycopy(bArrA, 0, bArrCopyOf, i10, aVar.size());
                }
            }
            fileInputStream.close();
            return bArrCopyOf;
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                jd.a.c(fileInputStream, th2);
                throw th3;
            }
        }
    }

    public static ArrayList z(File file) throws IOException {
        Charset charset = xc.a.f36811b;
        ArrayList arrayList = new ArrayList();
        f.a(new BufferedReader(new InputStreamReader(new FileInputStream(file), charset)), new mg.c(arrayList, 1));
        return arrayList;
    }
}
