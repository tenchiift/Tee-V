package ja;

import android.util.Log;
import java.security.cert.CertificateParsingException;
import java.security.cert.X509Certificate;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.Locale;
import java.util.regex.Pattern;
import javax.net.ssl.SSLException;

/* JADX INFO: loaded from: classes3.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Pattern f25635a = Pattern.compile("^(25[0-5]|2[0-4]\\d|[0-1]?\\d?\\d)(\\.(25[0-5]|2[0-4]\\d|[0-1]?\\d?\\d)){3}$");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String[] f25636b;

    static {
        String[] strArr = {"ac", "co", "com", "ed", "edu", "go", "gouv", "gov", "info", "lg", "ne", "net", "or", "org"};
        f25636b = strArr;
        Arrays.sort(strArr);
    }

    /* JADX WARN: Code duplicated, block: B:175:0x031f  */
    /* JADX WARN: Code duplicated, block: B:178:0x032c  */
    /* JADX WARN: Code duplicated, block: B:180:0x0337  */
    /* JADX WARN: Code duplicated, block: B:183:0x033f  */
    /* JADX WARN: Code duplicated, block: B:185:0x0345  */
    /* JADX WARN: Code duplicated, block: B:190:0x0352  */
    /* JADX WARN: Code duplicated, block: B:192:0x0358  */
    /* JADX WARN: Code duplicated, block: B:195:0x035f  */
    /* JADX WARN: Code duplicated, block: B:196:0x0361  */
    /* JADX WARN: Code duplicated, block: B:214:0x036c A[EDGE_INSN: B:214:0x036c->B:200:0x036c BREAK  A[LOOP:2: B:156:0x02c0->B:220:?], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:217:0x036a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:220:? A[LOOP:2: B:156:0x02c0->B:220:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:223:0x0347 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:226:0x035a A[SYNTHETIC] */
    public static final void a(String str, X509Certificate x509Certificate) throws SSLException {
        String str2;
        char[] cArr;
        char c10;
        int i10;
        char c11;
        String[] strArr;
        Collection<List<?>> subjectAlternativeNames;
        int i11;
        int i12;
        int i13;
        int i14;
        b bVar = new b(x509Certificate.getSubjectX500Principal());
        bVar.f25630c = 0;
        bVar.f25631d = 0;
        bVar.f25632e = 0;
        bVar.f25633f = 0;
        String str3 = bVar.f25628a;
        bVar.f25634g = str3.toCharArray();
        List arrayList = Collections.EMPTY_LIST;
        String strC = bVar.c();
        if (strC == null) {
            break;
        }
        while (true) {
            int i15 = bVar.f25630c;
            int i16 = bVar.f25629b;
            if (i15 >= i16) {
                break;
                break;
            }
            char c12 = bVar.f25634g[i15];
            char c13 = '\\';
            char c14 = '+';
            if (c12 == '\"') {
                int i17 = i15 + 1;
                bVar.f25630c = i17;
                bVar.f25631d = i17;
                bVar.f25632e = i17;
                while (true) {
                    int i18 = bVar.f25630c;
                    if (i18 == i16) {
                        throw new IllegalStateException("Unexpected end of DN: ".concat(str3));
                    }
                    char[] cArr2 = bVar.f25634g;
                    char c15 = cArr2[i18];
                    if (c15 == '\"') {
                        bVar.f25630c = i18 + 1;
                        while (true) {
                            int i19 = bVar.f25630c;
                            if (i19 >= i16 || bVar.f25634g[i19] != ' ') {
                                break;
                            } else {
                                bVar.f25630c = i19 + 1;
                            }
                        }
                        char[] cArr3 = bVar.f25634g;
                        int i20 = bVar.f25631d;
                        str2 = new String(cArr3, i20, bVar.f25632e - i20);
                        break;
                    }
                    if (c15 == '\\') {
                        cArr2[bVar.f25632e] = bVar.b();
                    } else {
                        cArr2[bVar.f25632e] = c15;
                    }
                    bVar.f25630c++;
                    bVar.f25632e++;
                    c14 = '+';
                }
            } else if (c12 == '#') {
                if (i15 + 4 >= i16) {
                    throw new IllegalStateException("Unexpected end of DN: ".concat(str3));
                }
                bVar.f25631d = i15;
                bVar.f25630c = i15 + 1;
                while (true) {
                    int i21 = bVar.f25630c;
                    if (i21 == i16 || (c10 = (cArr = bVar.f25634g)[i21]) == '+' || c10 == ',' || c10 == ';') {
                        bVar.f25632e = i21;
                        break;
                    }
                    if (c10 == ' ') {
                        bVar.f25632e = i21;
                        bVar.f25630c = i21 + 1;
                        while (true) {
                            int i22 = bVar.f25630c;
                            if (i22 >= i16 || bVar.f25634g[i22] != ' ') {
                                break;
                            } else {
                                bVar.f25630c = i22 + 1;
                            }
                        }
                    } else {
                        if (c10 >= 'A' && c10 <= 'F') {
                            cArr[i21] = (char) (c10 + ' ');
                        }
                        bVar.f25630c = i21 + 1;
                    }
                }
                int i23 = bVar.f25632e;
                int i24 = bVar.f25631d;
                int i25 = i23 - i24;
                if (i25 < 5 || (i25 & 1) == 0) {
                    throw new IllegalStateException("Unexpected end of DN: ".concat(str3));
                }
                int i26 = i25 / 2;
                byte[] bArr = new byte[i26];
                int i27 = i24 + 1;
                for (int i28 = 0; i28 < i26; i28++) {
                    bArr[i28] = (byte) bVar.a(i27);
                    i27 += 2;
                }
                str2 = new String(bVar.f25634g, bVar.f25631d, i25);
            } else if (c12 == '+' || c12 == ',' || c12 == ';') {
                str2 = "";
            } else {
                bVar.f25631d = i15;
                bVar.f25632e = i15;
                while (true) {
                    int i29 = bVar.f25630c;
                    if (i29 >= i16) {
                        char[] cArr4 = bVar.f25634g;
                        int i30 = bVar.f25631d;
                        str2 = new String(cArr4, i30, bVar.f25632e - i30);
                        break;
                    }
                    char[] cArr5 = bVar.f25634g;
                    char c16 = cArr5[i29];
                    if (c16 != ' ') {
                        if (c16 != ';') {
                            if (c16 == c13) {
                                int i31 = bVar.f25632e;
                                bVar.f25632e = i31 + 1;
                                cArr5[i31] = bVar.b();
                                bVar.f25630c++;
                            } else if (c16 != '+' && c16 != ',') {
                                int i32 = bVar.f25632e;
                                bVar.f25632e = i32 + 1;
                                cArr5[i32] = c16;
                                bVar.f25630c = i29 + 1;
                            }
                            c13 = '\\';
                        }
                        int i33 = bVar.f25631d;
                        str2 = new String(cArr5, i33, bVar.f25632e - i33);
                        break;
                    }
                    int i34 = bVar.f25632e;
                    bVar.f25633f = i34;
                    bVar.f25630c = i29 + 1;
                    bVar.f25632e = i34 + 1;
                    cArr5[i34] = ' ';
                    while (true) {
                        i10 = bVar.f25630c;
                        if (i10 >= i16) {
                            break;
                        }
                        char[] cArr6 = bVar.f25634g;
                        if (cArr6[i10] != ' ') {
                            break;
                        }
                        int i35 = bVar.f25632e;
                        bVar.f25632e = i35 + 1;
                        cArr6[i35] = ' ';
                        bVar.f25630c = i10 + 1;
                    }
                    if (i10 == i16 || (c11 = bVar.f25634g[i10]) == ',' || c11 == '+' || c11 == ';') {
                        char[] cArr7 = bVar.f25634g;
                        int i36 = bVar.f25631d;
                        str2 = new String(cArr7, i36, bVar.f25633f - i36);
                        break;
                    }
                    c13 = '\\';
                }
            }
            if ("cn".equalsIgnoreCase(strC)) {
                if (arrayList.isEmpty()) {
                    arrayList = new ArrayList();
                }
                arrayList.add(str2);
            }
            int i37 = bVar.f25630c;
            if (i37 >= i16) {
                break;
            }
            char c17 = bVar.f25634g[i37];
            if (c17 != ',' && c17 != ';' && c17 != c14) {
                throw new IllegalStateException("Malformed DN: ".concat(str3));
            }
            bVar.f25630c = i37 + 1;
            strC = bVar.c();
            if (strC == null) {
                throw new IllegalStateException("Malformed DN: ".concat(str3));
            }
        }
        String[] strArr2 = null;
        if (arrayList.isEmpty()) {
            strArr = null;
        } else {
            String[] strArr3 = new String[arrayList.size()];
            arrayList.toArray(strArr3);
            strArr = strArr3;
        }
        LinkedList linkedList = new LinkedList();
        try {
            subjectAlternativeNames = x509Certificate.getSubjectAlternativeNames();
        } catch (CertificateParsingException e10) {
            Log.e("SecurityComp10105308: ".concat(""), "Error parsing certificate.", e10);
            subjectAlternativeNames = null;
        }
        if (subjectAlternativeNames != null) {
            for (List<?> list : subjectAlternativeNames) {
                if (((Integer) list.get(0)).intValue() == 2) {
                    linkedList.add((String) list.get(1));
                }
            }
        }
        if (!linkedList.isEmpty()) {
            strArr2 = new String[linkedList.size()];
            linkedList.toArray(strArr2);
        }
        Arrays.toString(strArr);
        Arrays.toString(strArr2);
        LinkedList linkedList2 = new LinkedList();
        if (strArr != null && strArr.length > 0) {
            String str4 = strArr[0];
            if (str4 != null) {
                linkedList2.add(str4);
            }
        }
        if (strArr2 != null) {
            for (String str5 : strArr2) {
                if (str5 != null) {
                    linkedList2.add(str5);
                }
            }
        }
        if (linkedList2.isEmpty()) {
            throw new SSLException(a0.a.b("Certificate for <", str, "> doesn't contain CN or DNS subjectAlt"));
        }
        StringBuffer stringBuffer = new StringBuffer();
        String lowerCase = str.trim().toLowerCase(Locale.ENGLISH);
        Iterator it = linkedList2.iterator();
        boolean zEquals = false;
        while (it.hasNext()) {
            String lowerCase2 = ((String) it.next()).toLowerCase(Locale.ENGLISH);
            stringBuffer.append(" <");
            stringBuffer.append(lowerCase2);
            stringBuffer.append('>');
            if (it.hasNext()) {
                stringBuffer.append(" OR");
            }
            if (lowerCase2.startsWith("*.") && lowerCase2.indexOf(46, 2) != -1) {
                int length = lowerCase2.length();
                if (length >= 7 && length <= 9) {
                    int i38 = length - 3;
                    if (lowerCase2.charAt(i38) == '.') {
                        if (Arrays.binarySearch(f25636b, lowerCase2.substring(2, i38)) < 0) {
                        }
                        if (zEquals) {
                            break;
                            break;
                        }
                    }
                    if (!f25635a.matcher(str).matches()) {
                        zEquals = lowerCase.endsWith(lowerCase2.substring(1));
                        if (zEquals) {
                            i12 = 0;
                            while (i11 < lowerCase.length()) {
                                if (lowerCase.charAt(i11) == '.') {
                                    i12++;
                                }
                            }
                            i14 = 0;
                            while (i13 < lowerCase2.length()) {
                                if (lowerCase2.charAt(i13) == '.') {
                                    i14++;
                                }
                            }
                            if (i12 == i14) {
                                zEquals = true;
                            } else {
                                zEquals = false;
                            }
                        }
                    }
                    if (zEquals) {
                        break;
                        break;
                    }
                } else {
                    if (!f25635a.matcher(str).matches()) {
                        zEquals = lowerCase.endsWith(lowerCase2.substring(1));
                        if (zEquals) {
                            i12 = 0;
                            for (i11 = 0; i11 < lowerCase.length(); i11++) {
                                if (lowerCase.charAt(i11) == '.') {
                                    i12++;
                                }
                            }
                            i14 = 0;
                            for (i13 = 0; i13 < lowerCase2.length(); i13++) {
                                if (lowerCase2.charAt(i13) == '.') {
                                    i14++;
                                }
                            }
                            if (i12 == i14) {
                                zEquals = true;
                            } else {
                                zEquals = false;
                            }
                        }
                    }
                    if (zEquals) {
                        break;
                    }
                }
            }
            zEquals = lowerCase.equals(lowerCase2);
            if (zEquals) {
                break;
                break;
            }
        }
        if (zEquals) {
            return;
        }
        throw new SSLException("hostname in certificate didn't match: <" + str + "> !=" + ((Object) stringBuffer));
    }
}
