package ah;

import java.util.Comparator;
import java.util.Locale;

/* JADX INFO: loaded from: classes4.dex */
public final class i5 implements Comparator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f849a;

    public /* synthetic */ i5(int i10) {
        this.f849a = i10;
    }

    public static char a(int i10, String str) {
        if (i10 >= str.length()) {
            return (char) 0;
        }
        return Character.toLowerCase(str.charAt(i10));
    }

    public static int b(String str, String str2) {
        int i10;
        for (int i11 = 0; i11 < str.length(); i11++) {
            char cCharAt = str.charAt(i11);
            if (cCharAt >= '1' && cCharAt <= '9') {
                for (int i12 = 0; i12 < str2.length(); i12++) {
                    char cCharAt2 = str2.charAt(i12);
                    if (cCharAt2 >= '1' && cCharAt2 <= '9') {
                        int i13 = 0;
                        int i14 = 0;
                        while (true) {
                            char cA = a(i13, str);
                            char cA2 = a(i14, str2);
                            int i15 = 0;
                            while (true) {
                                if (!Character.isSpaceChar(cA) && cA != '0') {
                                    break;
                                }
                                i15 = cA == '0' ? i15 + 1 : 0;
                                i13++;
                                cA = a(i13, str);
                            }
                            int i16 = 0;
                            while (true) {
                                if (!Character.isSpaceChar(cA2) && cA2 != '0') {
                                    break;
                                }
                                i16 = cA2 == '0' ? i16 + 1 : 0;
                                i14++;
                                cA2 = a(i14, str2);
                            }
                            if (Character.isDigit(cA) && Character.isDigit(cA2)) {
                                String strSubstring = str.substring(i13);
                                String strSubstring2 = str2.substring(i14);
                                int i17 = 0;
                                int i18 = 0;
                                int i19 = 0;
                                while (true) {
                                    char cA3 = a(i17, strSubstring);
                                    i10 = 1;
                                    char cA4 = a(i18, strSubstring2);
                                    if (!c(cA3) && !c(cA4)) {
                                        break;
                                    }
                                    if (!c(cA3)) {
                                        i19 = -1;
                                        break;
                                    }
                                    if (!c(cA4)) {
                                        i19 = 1;
                                        break;
                                    }
                                    if (cA3 == 0 && cA4 == 0) {
                                        break;
                                    }
                                    if (i19 == 0) {
                                        if (cA3 < cA4) {
                                            i19 = -1;
                                        } else if (cA3 > cA4) {
                                            i19 = 1;
                                        }
                                    }
                                    i17++;
                                    i18++;
                                }
                                if (i19 != 0) {
                                    return i19;
                                }
                            } else {
                                i10 = 1;
                            }
                            if (cA == 0 && cA2 == 0) {
                                int i20 = i15 - i16;
                                if (i20 != 0) {
                                    return i20;
                                }
                                return str.length() == str2.length() ? str.compareToIgnoreCase(str2) : str.length() - str2.length();
                            }
                            if (cA < cA2) {
                                return -1;
                            }
                            if (cA > cA2) {
                                return i10;
                            }
                            i13++;
                            i14++;
                        }
                    }
                }
                return str.compareToIgnoreCase(str2);
            }
        }
        return str.compareToIgnoreCase(str2);
    }

    public static boolean c(char c10) {
        return Character.isDigit(c10) || c10 == '.' || c10 == ',';
    }

    @Override // java.util.Comparator
    public int compare(Object obj, Object obj2) {
        switch (this.f849a) {
            case 0:
                return com.google.android.gms.common.api.internal.n.b(Double.valueOf(((jh.j) obj2).f25967c.f22883q), Double.valueOf(((jh.j) obj).f25967c.f22883q));
            default:
                String strDisplayName = ((ng.e) obj).displayName();
                if (strDisplayName.length() != 0) {
                    strDisplayName = strDisplayName.toLowerCase(Locale.getDefault());
                }
                String strDisplayName2 = ((ng.e) obj2).displayName();
                if (strDisplayName2.length() != 0) {
                    strDisplayName2 = strDisplayName2.toLowerCase(Locale.getDefault());
                }
                return com.google.android.gms.common.api.internal.n.b(strDisplayName, strDisplayName2);
        }
    }
}
