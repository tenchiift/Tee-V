package xc;

import androidx.appcompat.view.menu.r;
import androidx.appcompat.widget.q;
import androidx.appcompat.widget.z;
import androidx.mediarouter.media.x;
import dc.u;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;
import wc.t;

/* JADX INFO: loaded from: classes3.dex */
public class n extends l {
    public static boolean B(String str, char c10) {
        return str.length() > 0 && a4.c.i(str.charAt(str.length() - 1), c10, false);
    }

    public static boolean C(String str, String str2) {
        return x.e(str) ? l.q(str, str2, false) : Q(str, str.length() - str2.length(), str2, 0, str2.length(), false);
    }

    public static final int D(CharSequence charSequence) {
        return charSequence.length() - 1;
    }

    public static int E(CharSequence charSequence, String str, int i10, boolean z10) {
        return (z10 || !(charSequence instanceof String)) ? F(charSequence, str, i10, charSequence.length(), z10, false) : ((String) charSequence).indexOf(str, i10);
    }

    public static final int F(CharSequence charSequence, CharSequence charSequence2, int i10, int i11, boolean z10, boolean z11) {
        uc.d dVarS;
        int i12 = i10;
        int i13 = i11;
        if (z11) {
            int iD = D(charSequence);
            if (i12 > iD) {
                i12 = iD;
            }
            if (i13 < 0) {
                i13 = 0;
            }
            dVarS = uc.j.s(i12, i13);
        } else {
            if (i12 < 0) {
                i12 = 0;
            }
            int length = charSequence.length();
            if (i13 > length) {
                i13 = length;
            }
            dVarS = new uc.f(i12, i13, 1);
        }
        int i14 = dVarS.f34758c;
        int i15 = dVarS.f34757b;
        int i16 = dVarS.f34756a;
        if (!(charSequence instanceof String) || !(charSequence2 instanceof String)) {
            if ((i14 <= 0 || i16 > i15) && (i14 >= 0 || i15 > i16)) {
                return -1;
            }
            int i17 = i16;
            while (!Q(charSequence2, 0, charSequence, i17, charSequence2.length(), z10)) {
                if (i17 == i15) {
                    return -1;
                }
                i17 += i14;
            }
            return i17;
        }
        if ((i14 <= 0 || i16 > i15) && (i14 >= 0 || i15 > i16)) {
            return -1;
        }
        int i18 = i16;
        while (true) {
            String str = (String) charSequence2;
            String str2 = (String) charSequence;
            int length2 = str.length();
            if (!z10 ? str.regionMatches(0, str2, i18, length2) : str.regionMatches(z10, 0, str2, i18, length2)) {
                return i18;
            }
            if (i18 == i15) {
                return -1;
            }
            i18 += i14;
        }
    }

    public static int G(CharSequence charSequence, char c10, int i10, int i11) {
        if ((i11 & 2) != 0) {
            i10 = 0;
        }
        return !(charSequence instanceof String) ? I(charSequence, new char[]{c10}, i10, false) : ((String) charSequence).indexOf(c10, i10);
    }

    public static /* synthetic */ int H(CharSequence charSequence, String str, int i10, boolean z10, int i11) {
        if ((i11 & 2) != 0) {
            i10 = 0;
        }
        if ((i11 & 4) != 0) {
            z10 = false;
        }
        return E(charSequence, str, i10, z10);
    }

    public static final int I(CharSequence charSequence, char[] cArr, int i10, boolean z10) {
        if (!z10 && cArr.length == 1 && (charSequence instanceof String)) {
            int length = cArr.length;
            if (length == 0) {
                throw new NoSuchElementException("Array is empty.");
            }
            if (length != 1) {
                throw new IllegalArgumentException("Array has more than one element.");
            }
            return ((String) charSequence).indexOf(cArr[0], i10);
        }
        if (i10 < 0) {
            i10 = 0;
        }
        int iD = D(charSequence);
        if (i10 > iD) {
            return -1;
        }
        while (true) {
            char cCharAt = charSequence.charAt(i10);
            int length2 = cArr.length;
            int i11 = 0;
            while (true) {
                if (i11 < length2) {
                    if (a4.c.i(cArr[i11], cCharAt, z10)) {
                        return i10;
                    }
                    i11++;
                }
            }
            if (i10 == iD) {
                return -1;
            }
            i10++;
        }
    }

    public static boolean J(CharSequence charSequence) {
        for (int i10 = 0; i10 < charSequence.length(); i10++) {
            if (!a4.c.l(charSequence.charAt(i10))) {
                return false;
            }
        }
        return true;
    }

    public static int K(int i10, String str, String str2) {
        int iD = (i10 & 2) != 0 ? D(str) : 0;
        return !x.e(str) ? F(str, str2, iD, 0, false, true) : str.lastIndexOf(str2, iD);
    }

    public static int L(CharSequence charSequence, char c10, int i10, int i11) {
        if ((i11 & 2) != 0) {
            i10 = D(charSequence);
        }
        if (charSequence instanceof String) {
            return ((String) charSequence).lastIndexOf(c10, i10);
        }
        char[] cArr = {c10};
        if (charSequence instanceof String) {
            return ((String) charSequence).lastIndexOf(cArr[0], i10);
        }
        int iD = D(charSequence);
        if (i10 > iD) {
            i10 = iD;
        }
        while (-1 < i10) {
            if (a4.c.i(cArr[0], charSequence.charAt(i10), false)) {
                return i10;
            }
            i10--;
        }
        return -1;
    }

    public static List M(String str) {
        c cVar = new c(str);
        if (!cVar.hasNext()) {
            return u.f21755a;
        }
        Object next = cVar.next();
        if (!cVar.hasNext()) {
            return Collections.singletonList(next);
        }
        ArrayList arrayList = new ArrayList();
        arrayList.add(next);
        while (cVar.hasNext()) {
            arrayList.add(cVar.next());
        }
        return arrayList;
    }

    public static String N(String str) {
        CharSequence charSequenceSubSequence;
        if (3 <= str.length()) {
            charSequenceSubSequence = str.subSequence(0, str.length());
        } else {
            StringBuilder sb2 = new StringBuilder(3);
            sb2.append((CharSequence) str);
            int length = 3 - str.length();
            int i10 = 1;
            if (1 <= length) {
                while (true) {
                    sb2.append('0');
                    if (i10 == length) {
                        break;
                    }
                    i10++;
                }
            }
            charSequenceSubSequence = sb2;
        }
        return charSequenceSubSequence.toString();
    }

    public static String O(int i10, String str) {
        CharSequence charSequenceSubSequence;
        if (i10 < 0) {
            throw new IllegalArgumentException(q.d(i10, "Desired length ", " is less than zero."));
        }
        if (i10 <= str.length()) {
            charSequenceSubSequence = str.subSequence(0, str.length());
        } else {
            StringBuilder sb2 = new StringBuilder(i10);
            int length = i10 - str.length();
            int i11 = 1;
            if (1 <= length) {
                while (true) {
                    sb2.append('0');
                    if (i11 == length) {
                        break;
                    }
                    i11++;
                }
            }
            sb2.append((CharSequence) str);
            charSequenceSubSequence = sb2;
        }
        return charSequenceSubSequence.toString();
    }

    public static b P(CharSequence charSequence, char[] cArr, int i10) {
        U(i10);
        return new b(charSequence, i10, new com.unity3d.services.core.configuration.b(cArr, 4));
    }

    public static final boolean Q(CharSequence charSequence, int i10, CharSequence charSequence2, int i11, int i12, boolean z10) {
        if (i11 < 0 || i10 < 0 || i10 > charSequence.length() - i12 || i11 > charSequence2.length() - i12) {
            return false;
        }
        for (int i13 = 0; i13 < i12; i13++) {
            if (!a4.c.i(charSequence.charAt(i10 + i13), charSequence2.charAt(i11 + i13), z10)) {
                return false;
            }
        }
        return true;
    }

    public static String R(String str, String str2) {
        return a0(str, str2) ? str.substring(str2.length()) : str;
    }

    public static String S(String str, String str2) {
        return C(str, str2) ? str.substring(0, str.length() - str2.length()) : str;
    }

    public static String T(String str) {
        return (str.length() >= 2 && a0(str, "\"") && C(str, "\"")) ? z.d(1, 1, str) : str;
    }

    public static final void U(int i10) {
        if (i10 < 0) {
            throw new IllegalArgumentException(r.f(i10, "Limit must be non-negative, but was ").toString());
        }
    }

    public static final List V(CharSequence charSequence, String str, int i10) {
        U(i10);
        int iE = E(charSequence, str, 0, false);
        if (iE == -1 || i10 == 1) {
            return Collections.singletonList(charSequence.toString());
        }
        boolean z10 = i10 > 0;
        int i11 = 10;
        if (z10 && i10 <= 10) {
            i11 = i10;
        }
        ArrayList arrayList = new ArrayList(i11);
        int length = 0;
        do {
            arrayList.add(charSequence.subSequence(length, iE).toString());
            length = str.length() + iE;
            if (z10 && arrayList.size() == i10 - 1) {
                break;
            }
            iE = E(charSequence, str, length, false);
        } while (iE != -1);
        arrayList.add(charSequence.subSequence(length, charSequence.length()).toString());
        return arrayList;
    }

    public static List W(CharSequence charSequence, char[] cArr, int i10) {
        int i11 = (i10 & 4) != 0 ? 0 : 2;
        if (cArr.length == 1) {
            return V(charSequence, String.valueOf(cArr[0]), i11);
        }
        wc.n nVar = new wc.n(P(charSequence, cArr, i11));
        ArrayList arrayList = new ArrayList(dc.m.O(nVar));
        Iterator<Object> it = nVar.iterator();
        while (true) {
            b.a aVar = (b.a) it;
            if (!aVar.hasNext()) {
                return arrayList;
            }
            uc.f fVar = (uc.f) aVar.next();
            arrayList.add(charSequence.subSequence(fVar.f34756a, fVar.f34757b + 1).toString());
        }
    }

    public static List X(CharSequence charSequence, String[] strArr, int i10, int i11) {
        if ((i11 & 4) != 0) {
            i10 = 0;
        }
        if (strArr.length == 1) {
            String str = strArr[0];
            if (str.length() != 0) {
                return V(charSequence, str, i10);
            }
        }
        U(i10);
        wc.n nVar = new wc.n(new b(charSequence, i10, new ch.i(Arrays.asList(strArr), 2)));
        ArrayList arrayList = new ArrayList(dc.m.O(nVar));
        Iterator<Object> it = nVar.iterator();
        while (true) {
            b.a aVar = (b.a) it;
            if (!aVar.hasNext()) {
                return arrayList;
            }
            uc.f fVar = (uc.f) aVar.next();
            arrayList.add(charSequence.subSequence(fVar.f34756a, fVar.f34757b + 1).toString());
        }
    }

    public static t Y(String str, char[] cArr) {
        return new t(P(str, cArr, 0), new ch.j(str, 8));
    }

    public static boolean Z(CharSequence charSequence, char c10) {
        return charSequence.length() > 0 && a4.c.i(charSequence.charAt(0), c10, false);
    }

    public static boolean a0(String str, CharSequence charSequence) {
        return (x.e(str) && (charSequence instanceof String)) ? l.w(str, (String) charSequence, false) : Q(str, 0, charSequence, 0, charSequence.length(), false);
    }

    public static String b0(String str, uc.f fVar) {
        return str.substring(fVar.f34756a, fVar.f34757b + 1);
    }

    public static String c0(char c10, String str, String str2) {
        int iG = G(str, c10, 0, 6);
        return iG == -1 ? str2 : str.substring(iG + 1, str.length());
    }

    public static String d0(String str, String str2) {
        int iH = H(str, str2, 0, false, 6);
        return iH == -1 ? str : str.substring(str2.length() + iH, str.length());
    }

    public static String e0(char c10, String str, String str2) {
        int iL = L(str, c10, 0, 6);
        return iL == -1 ? str2 : str.substring(iL + 1, str.length());
    }

    public static String g0(String str, String str2) {
        int iK = K(6, str, str2);
        return iK == -1 ? str : str.substring(str2.length() + iK, str.length());
    }

    public static String h0(String str, char c10) {
        int iG = G(str, c10, 0, 6);
        return iG == -1 ? str : str.substring(0, iG);
    }

    public static String i0(String str, String str2) {
        int iH = H(str, str2, 0, false, 6);
        return iH == -1 ? str : str.substring(0, iH);
    }

    public static String j0(char c10, String str, String str2) {
        int iL = L(str, c10, 0, 6);
        return iL == -1 ? str2 : str.substring(0, iL);
    }

    public static String k0(String str, String str2) {
        int iK = K(6, str, str2);
        return iK == -1 ? str : str.substring(0, iK);
    }

    public static CharSequence l0(CharSequence charSequence) {
        int length = charSequence.length() - 1;
        int i10 = 0;
        boolean z10 = false;
        while (i10 <= length) {
            boolean zL = a4.c.l(charSequence.charAt(!z10 ? i10 : length));
            if (z10) {
                if (!zL) {
                    break;
                }
                length--;
            } else if (zL) {
                i10++;
            } else {
                z10 = true;
            }
        }
        return charSequence.subSequence(i10, length + 1);
    }

    public static String m0(String str, char... cArr) {
        int length = str.length() - 1;
        int i10 = 0;
        boolean z10 = false;
        while (i10 <= length) {
            boolean zT = dc.k.t(cArr, str.charAt(!z10 ? i10 : length));
            if (z10) {
                if (!zT) {
                    break;
                }
                length--;
            } else if (zT) {
                i10++;
            } else {
                z10 = true;
            }
        }
        return str.subSequence(i10, length + 1).toString();
    }

    public static boolean y(CharSequence charSequence, CharSequence charSequence2, boolean z10) {
        if (charSequence2 instanceof String) {
            if (H(charSequence, (String) charSequence2, 0, z10, 2) >= 0) {
                return true;
            }
        } else if (F(charSequence, charSequence2, 0, charSequence.length(), z10, false) >= 0) {
            return true;
        }
        return false;
    }

    public static boolean z(CharSequence charSequence, char c10) {
        return G(charSequence, c10, 0, 2) >= 0;
    }
}
