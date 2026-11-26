package s4;

import b5.m;
import c4.b0;
import com.ctc.wstx.io.CharsetNames;
import j$.util.DesugarCollections;
import java.io.UnsupportedEncodingException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class d {
    public static String a(int i10) {
        if (i10 == 1) {
            return CharsetNames.CS_UTF16;
        }
        if (i10 != 2) {
            return i10 != 3 ? CharsetNames.CS_ISO_LATIN1 : "UTF-8";
        }
        return CharsetNames.CS_UTF16BE;
    }

    public static int b(int i10, byte[] bArr, int i11) {
        int iC = c(i10, bArr);
        if (i11 == 0 || i11 == 3) {
            return iC;
        }
        while (iC < bArr.length - 1) {
            if (iC % 2 == 0 && bArr[iC + 1] == 0) {
                return iC;
            }
            iC = c(iC + 1, bArr);
        }
        return bArr.length;
    }

    public static int c(int i10, byte[] bArr) {
        while (i10 < bArr.length) {
            if (bArr[i10] == 0) {
                return i10;
            }
            i10++;
        }
        return bArr.length;
    }

    public static a e(int i10, m mVar) throws UnsupportedEncodingException {
        int iN = mVar.n();
        String strA = a(iN);
        int i11 = 1;
        int i12 = i10 - 1;
        byte[] bArr = new byte[i12];
        mVar.c(0, bArr, i12);
        int iC = c(0, bArr);
        new String(bArr, 0, iC, CharsetNames.CS_ISO_LATIN1);
        byte b10 = bArr[iC + 1];
        int i13 = iC + 2;
        int iB = b(i13, bArr, iN);
        new String(bArr, i13, iB - i13, strA);
        if (iN != 0 && iN != 3) {
            i11 = 2;
        }
        Arrays.copyOfRange(bArr, i11 + iB, i12);
        return new a();
    }

    public static c f(int i10, m mVar) throws UnsupportedEncodingException {
        int iN = mVar.n();
        String strA = a(iN);
        int i11 = 1;
        int i12 = i10 - 1;
        byte[] bArr = new byte[i12];
        mVar.c(0, bArr, i12);
        int iC = c(0, bArr);
        new String(bArr, 0, iC, CharsetNames.CS_ISO_LATIN1);
        int i13 = iC + 1;
        int iB = b(i13, bArr, iN);
        new String(bArr, i13, iB - i13, strA);
        int i14 = ((iN == 0 || iN == 3) ? 1 : 2) + iB;
        int iB2 = b(i14, bArr, iN);
        new String(bArr, i14, iB2 - i14, strA);
        if (iN != 0 && iN != 3) {
            i11 = 2;
        }
        Arrays.copyOfRange(bArr, i11 + iB2, i12);
        return new c();
    }

    public final List d(int i10, byte[] bArr) throws b0 {
        k7.c bVar;
        ArrayList arrayList = new ArrayList();
        m mVar = new m(bArr, i10);
        int iN = mVar.n();
        int iN2 = mVar.n();
        int iN3 = mVar.n();
        int i11 = 1;
        if (iN != 73 || iN2 != 68 || iN3 != 51) {
            throw new b0(String.format(Locale.US, "Unexpected ID3 file identifier, expected \"ID3\", actual \"%c%c%c\".", Integer.valueOf(iN), Integer.valueOf(iN2), Integer.valueOf(iN3)));
        }
        mVar.x(2);
        int iN4 = mVar.n();
        int iM = mVar.m();
        if ((iN4 & 2) != 0) {
            int iM2 = mVar.m();
            if (iM2 > 4) {
                mVar.x(iM2 - 4);
            }
            iM -= iM2;
        }
        if ((iN4 & 8) != 0) {
            iM -= 10;
        }
        while (iM > 0) {
            int iN5 = mVar.n();
            int iN6 = mVar.n();
            int iN7 = mVar.n();
            int iN8 = mVar.n();
            int iM3 = mVar.m();
            if (iM3 <= i11) {
                break;
            }
            mVar.x(2);
            if (iN5 == 84 && iN6 == 88 && iN7 == 88 && iN8 == 88) {
                try {
                    int iN9 = mVar.n();
                    String strA = a(iN9);
                    int i12 = iM3 - 1;
                    byte[] bArr2 = new byte[i12];
                    mVar.c(0, bArr2, i12);
                    int iB = b(0, bArr2, iN9);
                    new String(bArr2, 0, iB, strA);
                    int i13 = ((iN9 == 0 || iN9 == 3) ? 1 : 2) + iB;
                    new String(bArr2, i13, b(i13, bArr2, iN9) - i13, strA);
                    bVar = new g();
                } catch (UnsupportedEncodingException e10) {
                    throw new b0(e10);
                }
            } else if (iN5 == 80 && iN6 == 82 && iN7 == 73 && iN8 == 86) {
                byte[] bArr3 = new byte[iM3];
                mVar.c(0, bArr3, iM3);
                int iC = c(0, bArr3);
                new String(bArr3, 0, iC, CharsetNames.CS_ISO_LATIN1);
                Arrays.copyOfRange(bArr3, iC + 1, iM3);
                bVar = new e();
            } else if (iN5 == 71 && iN6 == 69 && iN7 == 79 && iN8 == 66) {
                bVar = f(iM3, mVar);
            } else if (iN5 == 65 && iN6 == 80 && iN7 == 73 && iN8 == 67) {
                bVar = e(iM3, mVar);
            } else if (iN5 == 84) {
                String.format(Locale.US, "%c%c%c%c", Integer.valueOf(iN5), Integer.valueOf(iN6), Integer.valueOf(iN7), Integer.valueOf(iN8));
                int iN10 = mVar.n();
                String strA2 = a(iN10);
                int i14 = iM3 - 1;
                byte[] bArr4 = new byte[i14];
                mVar.c(0, bArr4, i14);
                new String(bArr4, 0, b(0, bArr4, iN10), strA2);
                bVar = new f();
            } else {
                String.format(Locale.US, "%c%c%c%c", Integer.valueOf(iN5), Integer.valueOf(iN6), Integer.valueOf(iN7), Integer.valueOf(iN8));
                mVar.c(0, new byte[iM3], iM3);
                bVar = new b();
            }
            arrayList.add(bVar);
            iM -= iM3 + 10;
            i11 = 1;
        }
        return DesugarCollections.unmodifiableList(arrayList);
    }
}
