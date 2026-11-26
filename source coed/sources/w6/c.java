package w6;

import a0.f;
import android.graphics.Color;
import android.graphics.PointF;
import d7.j0;
import d7.p;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f36152a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f36153b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Integer f36154c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final float f36155d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f36156e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f36157f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f36158g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f36159h;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f36160a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f36161b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f36162c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f36163d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int f36164e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final int f36165f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final int f36166g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final int f36167h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final int f36168i;

        public a(int i10, int i11, int i12, int i13, int i14, int i15, int i16, int i17, int i18) {
            this.f36160a = i10;
            this.f36161b = i11;
            this.f36162c = i12;
            this.f36163d = i13;
            this.f36164e = i14;
            this.f36165f = i15;
            this.f36166g = i16;
            this.f36167h = i17;
            this.f36168i = i18;
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final Pattern f36169a = Pattern.compile("\\{([^}]*)\\}");

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final Pattern f36170b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final Pattern f36171c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final Pattern f36172d;

        static {
            int i10 = j0.f21513a;
            Locale locale = Locale.US;
            f36170b = Pattern.compile(String.format(locale, "\\\\pos\\((%1$s),(%1$s)\\)", "\\s*\\d+(?:\\.\\d+)?\\s*"));
            f36171c = Pattern.compile(String.format(locale, "\\\\move\\(%1$s,%1$s,(%1$s),(%1$s)(?:,%1$s,%1$s)?\\)", "\\s*\\d+(?:\\.\\d+)?\\s*"));
            f36172d = Pattern.compile("\\\\an(\\d+)");
        }

        public static PointF a(String str) {
            String strGroup;
            String strGroup2;
            Matcher matcher = f36170b.matcher(str);
            Matcher matcher2 = f36171c.matcher(str);
            boolean zFind = matcher.find();
            boolean zFind2 = matcher2.find();
            if (zFind) {
                if (zFind2) {
                    p.d("SsaStyle.Overrides", "Override has both \\pos(x,y) and \\move(x1,y1,x2,y2); using \\pos values. override='" + str + "'");
                }
                strGroup = matcher.group(1);
                strGroup2 = matcher.group(2);
            } else {
                if (!zFind2) {
                    return null;
                }
                strGroup = matcher2.group(1);
                strGroup2 = matcher2.group(2);
            }
            strGroup.getClass();
            float f10 = Float.parseFloat(strGroup.trim());
            strGroup2.getClass();
            return new PointF(f10, Float.parseFloat(strGroup2.trim()));
        }
    }

    public c(String str, int i10, Integer num, float f10, boolean z10, boolean z11, boolean z12, boolean z13) {
        this.f36152a = str;
        this.f36153b = i10;
        this.f36154c = num;
        this.f36155d = f10;
        this.f36156e = z10;
        this.f36157f = z11;
        this.f36158g = z12;
        this.f36159h = z13;
    }

    public static int a(String str) {
        boolean z10;
        try {
            int i10 = Integer.parseInt(str.trim());
            switch (i10) {
                case 1:
                case 2:
                case 3:
                case 4:
                case 5:
                case 6:
                case 7:
                case 8:
                case 9:
                    z10 = true;
                    break;
                default:
                    z10 = false;
                    break;
            }
            if (z10) {
                return i10;
            }
        } catch (NumberFormatException unused) {
        }
        f.c("Ignoring unknown alignment: ", str, "SsaStyle");
        return -1;
    }

    public static boolean b(String str) {
        try {
            int i10 = Integer.parseInt(str);
            return i10 == 1 || i10 == -1;
        } catch (NumberFormatException e10) {
            p.e(e10, "SsaStyle", "Failed to parse boolean value: '" + str + "'");
            return false;
        }
    }

    public static Integer c(String str) {
        try {
            long j = str.startsWith("&H") ? Long.parseLong(str.substring(2), 16) : Long.parseLong(str);
            d7.a.b(j <= 4294967295L);
            return Integer.valueOf(Color.argb(s9.a.a(((j >> 24) & 255) ^ 255), s9.a.a(j & 255), s9.a.a((j >> 8) & 255), s9.a.a((j >> 16) & 255)));
        } catch (IllegalArgumentException e10) {
            p.e(e10, "SsaStyle", "Failed to parse color expression: '" + str + "'");
            return null;
        }
    }
}
