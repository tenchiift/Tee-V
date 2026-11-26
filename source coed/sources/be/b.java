package be;

import java.net.IDN;
import java.nio.charset.StandardCharsets;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public abstract class b extends ne.e implements Comparable<b> {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final b f4662e = l("*");

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final boolean f4663f = true;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f4664a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public transient String f4665b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public transient b f4666c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public transient byte[] f4667d;

    public static class a extends IllegalArgumentException {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f4668a;

        public a(String str) {
            this.f4668a = str;
        }
    }

    public b(String str) {
        this.f4664a = str;
        if (f4663f) {
            if (this.f4667d == null) {
                this.f4667d = str.getBytes(StandardCharsets.US_ASCII);
            }
            if (this.f4667d.length > 63) {
                throw new a(str);
            }
        }
    }

    public static b l(String str) {
        if (str == null || str.isEmpty()) {
            throw new IllegalArgumentException("Label is null or empty");
        }
        if (!str.isEmpty() && (str.isEmpty() || (str.charAt(0) != '-' && str.charAt(str.length() - 1) != '-'))) {
            int i10 = 0;
            while (true) {
                if (i10 >= str.length()) {
                    if (!str.isEmpty() && (str.isEmpty() || (str.charAt(0) != '-' && str.charAt(str.length() - 1) != '-'))) {
                        int i11 = 0;
                        while (true) {
                            if (i11 >= str.length()) {
                                if (str.length() < 4 || str.charAt(2) != '-' || str.charAt(3) != '-') {
                                    break;
                                    break;
                                    break;
                                }
                                if (str.substring(0, 2).toLowerCase(Locale.US).equals("xn")) {
                                    return str.equals(IDN.toUnicode(str)) ? new c(str) : new be.a(str);
                                }
                                return new i(str);
                            }
                            if (!m(str.charAt(i11), false)) {
                                break;
                            }
                            i11++;
                        }
                    }
                    return new g(str);
                }
                if (!m(str.charAt(i10), false)) {
                    break;
                }
                i10++;
            }
        }
        if (str.charAt(0) == '_') {
            return new j(str);
        }
        return (!str.isEmpty() && (str.charAt(0) == '-' || str.charAt(str.length() + (-1)) == '-')) ? new e(str) : new h(str);
    }

    public static boolean m(char c10, boolean z10) {
        if (c10 >= 'a' && c10 <= 'z') {
            return true;
        }
        if (c10 >= 'A' && c10 <= 'Z') {
            return true;
        }
        if ((c10 < '0' || c10 > '9') && c10 != '-') {
            return z10 && c10 == '_';
        }
        return true;
    }

    @Override // java.lang.Comparable
    public final int compareTo(b bVar) {
        return k().f4664a.compareTo(bVar.k().f4664a);
    }

    public final boolean equals(Object obj) {
        if (obj instanceof b) {
            return this.f4664a.equals(((b) obj).f4664a);
        }
        return false;
    }

    public final int hashCode() {
        return this.f4664a.hashCode();
    }

    public final b k() {
        if (this.f4666c == null) {
            this.f4666c = l(this.f4664a.toLowerCase(Locale.US));
        }
        return this.f4666c;
    }

    @Override // java.lang.CharSequence
    public final String toString() {
        String string;
        if (this.f4665b == null) {
            int i10 = 0;
            while (true) {
                string = this.f4664a;
                if (i10 >= string.length()) {
                    break;
                }
                if (!m(string.charAt(i10), true)) {
                    StringBuilder sb2 = new StringBuilder(string.length() * 2);
                    for (int i11 = 0; i11 < string.length(); i11++) {
                        char cCharAt = string.charAt(i11);
                        if (m(cCharAt, true)) {
                            sb2.append(cCharAt);
                        } else if (cCharAt == ' ') {
                            sb2.append((char) 9251);
                        } else if (cCharAt == '.') {
                            sb2.append((char) 9679);
                        } else if (cCharAt == '\\') {
                            sb2.append((char) 10743);
                        } else if (cCharAt == 127) {
                            sb2.append((char) 9249);
                        } else if (cCharAt < ' ') {
                            sb2.append((char) (cCharAt + 9216));
                        } else if (cCharAt < 127) {
                            sb2.append(cCharAt);
                        } else {
                            if (cCharAt > 255) {
                                throw new IllegalArgumentException("The string '" + string + "' contains characters outside the 8-bit range: " + cCharAt + " at position " + i11);
                            }
                            sb2.append("〚");
                            sb2.append(String.format("%02X", Integer.valueOf(cCharAt)));
                            sb2.append("〛");
                        }
                    }
                    string = sb2.toString();
                    break;
                }
                i10++;
            }
            this.f4665b = string;
        }
        return this.f4665b;
    }
}
