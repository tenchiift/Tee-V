package pg;

import ag.g0;
import android.net.Uri;
import android.util.Base64;
import java.io.BufferedReader;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.Arrays;

/* JADX INFO: loaded from: classes4.dex */
public final class l extends q6.b {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final xc.g f31037c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final xc.g f31038d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final xc.g f31039e;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f31040b;

    static {
        xa.k.a(110981954928640L);
        String[] strArr = xa.k.f36809a;
        f31037c = new xc.g(ah.a.f(111140868718592L, strArr), 0);
        f31038d = new xc.g(ah.a.f(111218178129920L, strArr), 0);
        f31039e = new xc.g(ah.a.f(111291192573952L, strArr), 0);
    }

    public l(String str) {
        this.f31040b = str;
    }

    @Override // q6.b, c7.z.a
    /* JADX INFO: renamed from: b */
    public final q6.a a(Uri uri, InputStream inputStream) throws IOException {
        String[] strArr = xa.k.f36809a;
        ah.a.f(109856673497088L, strArr);
        ah.a.f(109873853366272L, strArr);
        if (this.f31040b == null) {
            q6.a aVarA = super.a(uri, inputStream);
            ah.a.f(109925392973824L, strArr);
            return aVarA;
        }
        InputStreamReader inputStreamReader = new InputStreamReader(inputStream);
        try {
            BufferedReader bufferedReader = new BufferedReader(inputStreamReader);
            try {
                char[] cArr = new char[8192];
                StringBuilder sb2 = new StringBuilder();
                int i10 = 0;
                while (true) {
                    int i11 = bufferedReader.read(cArr);
                    if (i11 == -1) {
                        String string = sb2.toString();
                        ah.a.f(110921825386496L, strArr);
                        if (!f31037c.f36837a.matcher(string).find()) {
                            string = e(string);
                        } else if (xc.n.y(string, ah.a.f(109972637614080L, strArr), true)) {
                            cc.n nVar = g0.f588c;
                            xa.k.a(110131551404032L);
                        } else {
                            string = d(string);
                        }
                        byte[] bytes = string.getBytes(xc.a.f36811b);
                        ah.a.f(110148731273216L, strArr);
                        ByteArrayInputStream byteArrayInputStream = new ByteArrayInputStream(bytes);
                        try {
                            q6.a aVarA2 = super.a(uri, byteArrayInputStream);
                            ah.a.f(110208860815360L, strArr);
                            byteArrayInputStream.close();
                            bufferedReader.close();
                            inputStreamReader.close();
                            return aVarA2;
                        } catch (Throwable th2) {
                            try {
                                throw th2;
                            } catch (Throwable th3) {
                                jd.a.c(byteArrayInputStream, th2);
                                throw th3;
                            }
                        }
                    }
                    i10 += i11;
                    if (i10 > 10485760) {
                        throw new IOException(ah.a.f(110724256890880L, strArr));
                    }
                    sb2.append(cArr, 0, i11);
                    try {
                        throw th;
                    } catch (Throwable th4) {
                        jd.a.c(inputStreamReader, th);
                        throw th4;
                    }
                }
            } catch (Throwable th5) {
                try {
                    throw th5;
                } catch (Throwable th6) {
                    jd.a.c(bufferedReader, th5);
                    throw th6;
                }
            }
        } catch (Throwable th7) {
            throw th7;
        }
    }

    public final String c() {
        String[] strArr = xa.k.f36809a;
        try {
            String strT = xc.l.t(this.f31040b, ah.a.f(110402134343680L, strArr), ah.a.f(110410724278272L, strArr), false);
            b5.i.a(2, 2);
            int length = strT.length();
            ArrayList arrayList = new ArrayList((length / 2) + (length % 2 == 0 ? 0 : 1));
            int i10 = 0;
            while (i10 >= 0 && i10 < length) {
                int i11 = i10 + 2;
                arrayList.add(strT.subSequence(i10, (i11 < 0 || i11 > length) ? length : i11).toString());
                i10 = i11;
            }
            ArrayList arrayList2 = new ArrayList(dc.m.O(arrayList));
            int size = arrayList.size();
            int i12 = 0;
            while (i12 < size) {
                Object obj = arrayList.get(i12);
                i12++;
                a4.c.e(16);
                arrayList2.add(Byte.valueOf((byte) Integer.parseInt((String) obj, 16)));
            }
            byte[] bArrU0 = dc.s.u0(arrayList2);
            if (bArrU0.length != 16) {
                cc.n nVar = g0.f588c;
                xa.k.a(110432199114752L);
                return null;
            }
            byte[] bArrCopyOf = Arrays.copyOf(bArrU0, bArrU0.length);
            ah.a.f(110449378983936L, strArr);
            byte b10 = bArrCopyOf[0];
            bArrCopyOf[0] = bArrCopyOf[3];
            bArrCopyOf[3] = b10;
            byte b11 = bArrCopyOf[1];
            bArrCopyOf[1] = bArrCopyOf[2];
            bArrCopyOf[2] = b11;
            byte b12 = bArrCopyOf[4];
            bArrCopyOf[4] = bArrCopyOf[5];
            bArrCopyOf[5] = b12;
            byte b13 = bArrCopyOf[6];
            bArrCopyOf[6] = bArrCopyOf[7];
            bArrCopyOf[7] = b13;
            byte[] bytes = a0.a.b("<WRMHEADER><DATA><KID>", Base64.encodeToString(bArrCopyOf, 2), "</KID></DATA></WRMHEADER>").getBytes(xc.a.f36812c);
            ah.a.f(110500918591488L, strArr);
            return a0.a.b("<ProtectionHeader SystemID=\"{e2719d58-a985-b3c9-781a-b030af78d30e}\">", Base64.encodeToString(bytes, 2), "</ProtectionHeader>");
        } catch (Exception unused) {
            cc.n nVar2 = g0.f588c;
            xa.k.a(110415019245568L);
            return null;
        }
    }

    public final String d(String str) {
        xc.f fVarA;
        String strC = c();
        if (strC == null || (fVarA = xc.g.a(f31038d, str)) == null) {
            return str;
        }
        cc.n nVar = g0.f588c;
        xa.k.a(110256105455616L);
        String strSubstring = str.substring(0, fVarA.b().f34756a);
        String[] strArr = xa.k.f36809a;
        ah.a.f(110273285324800L, strArr);
        String strSubstring2 = str.substring(fVarA.b().f34756a);
        ah.a.f(110337709834240L, strArr);
        return androidx.appcompat.app.s.f(strSubstring, "\n", strC, "\n", strSubstring2);
    }

    public final String e(String str) {
        String strC = c();
        if (strC == null) {
            return str;
        }
        String strI = xc.h.i("\n            <Protection>\n                " + strC + "\n            </Protection>\n        ");
        xc.f fVarA = xc.g.a(f31039e, str);
        if (fVarA == null) {
            cc.n nVar = g0.f588c;
            xa.k.a(110707077021696L);
            return str;
        }
        cc.n nVar2 = g0.f588c;
        xa.k.a(110561048133632L);
        int i10 = fVarA.b().f34757b + 1;
        String strSubstring = str.substring(0, i10);
        String[] strArr = xa.k.f36809a;
        ah.a.f(110578228002816L, strArr);
        String strSubstring2 = str.substring(i10);
        ah.a.f(110642652512256L, strArr);
        return androidx.appcompat.app.s.f(strSubstring, "\n", strI, "\n", strSubstring2);
    }
}
