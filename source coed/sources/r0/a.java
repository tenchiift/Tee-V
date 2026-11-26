package r0;

import android.text.SpannableStringBuilder;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String f31836b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final String f31837c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final a f31838d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final a f31839e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f31840a;

    /* JADX INFO: renamed from: r0.a$a, reason: collision with other inner class name */
    public static class C0322a {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final byte[] f31841e = new byte[1792];

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final CharSequence f31842a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f31843b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f31844c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public char f31845d;

        static {
            for (int i10 = 0; i10 < 1792; i10++) {
                f31841e[i10] = Character.getDirectionality(i10);
            }
        }

        public C0322a(CharSequence charSequence) {
            this.f31842a = charSequence;
            this.f31843b = charSequence.length();
        }

        public final byte a() {
            int i10 = this.f31844c - 1;
            CharSequence charSequence = this.f31842a;
            char cCharAt = charSequence.charAt(i10);
            this.f31845d = cCharAt;
            if (Character.isLowSurrogate(cCharAt)) {
                int iCodePointBefore = Character.codePointBefore(charSequence, this.f31844c);
                this.f31844c -= Character.charCount(iCodePointBefore);
                return Character.getDirectionality(iCodePointBefore);
            }
            this.f31844c--;
            char c10 = this.f31845d;
            return c10 < 1792 ? f31841e[c10] : Character.getDirectionality(c10);
        }
    }

    static {
        c.d dVar = c.f31852c;
        f31836b = Character.toString((char) 8206);
        f31837c = Character.toString((char) 8207);
        f31838d = new a(false);
        f31839e = new a(true);
    }

    public a(boolean z10) {
        c.d dVar = c.f31850a;
        this.f31840a = z10;
    }

    public static int a(CharSequence charSequence) {
        byte directionality;
        C0322a c0322a = new C0322a(charSequence);
        c0322a.f31844c = 0;
        int i10 = 0;
        int i11 = 0;
        int i12 = 0;
        while (true) {
            int i13 = c0322a.f31844c;
            if (i13 >= c0322a.f31843b || i10 != 0) {
                break;
            }
            CharSequence charSequence2 = c0322a.f31842a;
            char cCharAt = charSequence2.charAt(i13);
            c0322a.f31845d = cCharAt;
            if (Character.isHighSurrogate(cCharAt)) {
                int iCodePointAt = Character.codePointAt(charSequence2, c0322a.f31844c);
                c0322a.f31844c = Character.charCount(iCodePointAt) + c0322a.f31844c;
                directionality = Character.getDirectionality(iCodePointAt);
            } else {
                c0322a.f31844c++;
                char c10 = c0322a.f31845d;
                directionality = c10 < 1792 ? C0322a.f31841e[c10] : Character.getDirectionality(c10);
            }
            if (directionality != 0) {
                if (directionality == 1 || directionality == 2) {
                    if (i12 == 0) {
                        return 1;
                    }
                } else if (directionality != 9) {
                    switch (directionality) {
                        case 14:
                        case 15:
                            i12++;
                            i11 = -1;
                            continue;
                        case 16:
                        case 17:
                            i12++;
                            i11 = 1;
                            continue;
                        case 18:
                            i12--;
                            i11 = 0;
                            continue;
                    }
                }
            } else if (i12 == 0) {
                return -1;
            }
            i10 = i12;
        }
        if (i10 != 0) {
            if (i11 == 0) {
                while (c0322a.f31844c > 0) {
                    switch (c0322a.a()) {
                        case 14:
                        case 15:
                            if (i10 == i12) {
                                return -1;
                            }
                            i12--;
                            break;
                        case 16:
                        case 17:
                            if (i10 == i12) {
                                return 1;
                            }
                            i12--;
                            break;
                        case 18:
                            i12++;
                            break;
                        default:
                            break;
                    }
                }
            } else {
                return i11;
            }
        }
        return 0;
    }

    public static int b(CharSequence charSequence) {
        C0322a c0322a = new C0322a(charSequence);
        c0322a.f31844c = c0322a.f31843b;
        int i10 = 0;
        int i11 = 0;
        while (c0322a.f31844c > 0) {
            byte bA = c0322a.a();
            if (bA == 0) {
                if (i10 == 0) {
                    return -1;
                }
                if (i11 == 0) {
                    i11 = i10;
                }
            } else if (bA == 1 || bA == 2) {
                if (i10 == 0) {
                    return 1;
                }
                if (i11 == 0) {
                    i11 = i10;
                }
            } else if (bA != 9) {
                switch (bA) {
                    case 14:
                    case 15:
                        if (i11 == i10) {
                            return -1;
                        }
                        i10--;
                        break;
                    case 16:
                    case 17:
                        if (i11 == i10) {
                            return 1;
                        }
                        i10--;
                        break;
                    case 18:
                        i10++;
                        break;
                    default:
                        if (i11 == 0) {
                            i11 = i10;
                        }
                        break;
                }
            } else {
                continue;
            }
        }
        return 0;
    }

    public final SpannableStringBuilder c(CharSequence charSequence) {
        String str;
        c.d dVar = c.f31852c;
        if (charSequence == null) {
            return null;
        }
        boolean zB = dVar.b(charSequence, charSequence.length());
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
        boolean zB2 = (zB ? c.f31851b : c.f31850a).b(charSequence, charSequence.length());
        String str2 = "";
        String str3 = f31837c;
        String str4 = f31836b;
        boolean z10 = this.f31840a;
        if (z10 || !(zB2 || a(charSequence) == 1)) {
            str = (!z10 || (zB2 && a(charSequence) != -1)) ? "" : str3;
        } else {
            str = str4;
        }
        spannableStringBuilder.append((CharSequence) str);
        if (zB != z10) {
            spannableStringBuilder.append(zB ? (char) 8235 : (char) 8234);
            spannableStringBuilder.append(charSequence);
            spannableStringBuilder.append((char) 8236);
        } else {
            spannableStringBuilder.append(charSequence);
        }
        boolean zB3 = (zB ? c.f31851b : c.f31850a).b(charSequence, charSequence.length());
        if (!z10 && (zB3 || b(charSequence) == 1)) {
            str2 = str4;
        } else if (z10 && (!zB3 || b(charSequence) == -1)) {
            str2 = str3;
        }
        spannableStringBuilder.append((CharSequence) str2);
        return spannableStringBuilder;
    }
}
