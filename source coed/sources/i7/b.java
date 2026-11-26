package i7;

import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class b {
    public static String a(String str, List list) throws IllegalArgumentException {
        StringBuilder sb2 = new StringBuilder("com.google.android.gms.cast.CATEGORY_CAST");
        if (str != null) {
            String upperCase = str.toUpperCase();
            if (!upperCase.matches("[A-F0-9]+")) {
                throw new IllegalArgumentException(str.length() != 0 ? "Invalid application ID: ".concat(str) : new String("Invalid application ID: "));
            }
            sb2.append("/");
            sb2.append(upperCase);
        }
        if (list != null) {
            if (list.isEmpty()) {
                throw new IllegalArgumentException("Must specify at least one namespace");
            }
            if (str == null) {
                sb2.append("/");
            }
            sb2.append("/");
            Iterator it = list.iterator();
            boolean z10 = true;
            while (it.hasNext()) {
                String string = (String) it.next();
                o7.a.b(string);
                if (!z10) {
                    sb2.append(",");
                }
                if (!o7.a.f29669a.matcher(string).matches()) {
                    StringBuilder sb3 = new StringBuilder(string.length());
                    for (int i10 = 0; i10 < string.length(); i10++) {
                        char cCharAt = string.charAt(i10);
                        if ((cCharAt < 'A' || cCharAt > 'Z') && ((cCharAt < 'a' || cCharAt > 'z') && !((cCharAt >= '0' && cCharAt <= '9') || cCharAt == '_' || cCharAt == '-' || cCharAt == '.' || cCharAt == ':'))) {
                            sb3.append(String.format("%%%04x", Integer.valueOf(cCharAt)));
                        } else {
                            sb3.append(cCharAt);
                        }
                    }
                    string = sb3.toString();
                }
                sb2.append(string);
                z10 = false;
            }
        }
        if (str == null && list == null) {
            sb2.append("/");
        }
        if (list == null) {
            sb2.append("/");
        }
        sb2.append("//ALLOW_IPV6");
        return sb2.toString();
    }
}
