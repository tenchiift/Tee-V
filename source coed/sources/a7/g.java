package a7;

import android.graphics.Color;
import android.text.Layout;
import android.text.SpannableStringBuilder;
import android.text.SpannedString;
import android.text.TextUtils;
import android.text.style.AbsoluteSizeSpan;
import android.text.style.BackgroundColorSpan;
import android.text.style.ForegroundColorSpan;
import android.text.style.RelativeSizeSpan;
import android.text.style.StrikethroughSpan;
import android.text.style.StyleSpan;
import android.text.style.TypefaceSpan;
import android.text.style.UnderlineSpan;
import d7.j0;
import d7.p;
import d7.x;
import j$.util.DesugarCollections;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Pattern f436a = Pattern.compile("^(\\S+)\\s+-->\\s+(\\S+)(.*)?$");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Pattern f437b = Pattern.compile("(\\S+?):(\\S+)");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Map<String, Integer> f438c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Map<String, Integer> f439d;

    public static class a {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final f f440c = new f();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final b f441a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f442b;

        public a(b bVar, int i10) {
            this.f441a = bVar;
            this.f442b = i10;
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f443a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f444b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final String f445c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final Set<String> f446d;

        public b(Set set, int i10, String str, String str2) {
            this.f444b = i10;
            this.f443a = str;
            this.f445c = str2;
            this.f446d = set;
        }
    }

    public static final class c implements Comparable<c> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f447a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final a7.d f448b;

        public c(int i10, a7.d dVar) {
            this.f447a = i10;
            this.f448b = dVar;
        }

        @Override // java.lang.Comparable
        public final int compareTo(c cVar) {
            return Integer.compare(this.f447a, cVar.f447a);
        }
    }

    public static final class d {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public CharSequence f451c;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public long f449a = 0;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public long f450b = 0;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f452d = 2;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public float f453e = -3.4028235E38f;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f454f = 1;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f455g = 0;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public float f456h = -3.4028235E38f;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f457i = Integer.MIN_VALUE;
        public float j = 1.0f;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public int f458k = Integer.MIN_VALUE;

        /* JADX WARN: Code duplicated, block: B:20:0x0034  */
        /* JADX WARN: Code duplicated, block: B:21:0x0036  */
        /* JADX WARN: Code duplicated, block: B:29:0x0051  */
        /* JADX WARN: Code duplicated, block: B:31:0x0057  */
        /* JADX WARN: Code duplicated, block: B:39:0x006d  */
        public final r6.a.C0327a a() {
            Layout.Alignment alignment;
            float f10 = this.f456h;
            float f11 = -3.4028235E38f;
            if (f10 == -3.4028235E38f) {
                int i10 = this.f452d;
                if (i10 != 4) {
                    f10 = i10 != 5 ? 0.5f : 1.0f;
                } else {
                    f10 = 0.0f;
                }
            }
            int i11 = this.f457i;
            if (i11 == Integer.MIN_VALUE) {
                int i12 = this.f452d;
                if (i12 == 1) {
                    i11 = 0;
                } else if (i12 == 3) {
                    i11 = 2;
                } else if (i12 == 4) {
                    i11 = 0;
                } else if (i12 != 5) {
                    i11 = 1;
                } else {
                    i11 = 2;
                }
            }
            r6.a.C0327a c0327a = new r6.a.C0327a();
            int i13 = this.f452d;
            if (i13 == 1) {
                alignment = Layout.Alignment.ALIGN_NORMAL;
            } else if (i13 == 2) {
                alignment = Layout.Alignment.ALIGN_CENTER;
            } else if (i13 == 3) {
                alignment = Layout.Alignment.ALIGN_OPPOSITE;
            } else if (i13 == 4) {
                alignment = Layout.Alignment.ALIGN_NORMAL;
            } else if (i13 != 5) {
                a9.b.e(i13, "Unknown textAlignment: ", "WebvttCueParser");
                alignment = null;
            } else {
                alignment = Layout.Alignment.ALIGN_OPPOSITE;
            }
            c0327a.f32065c = alignment;
            float f12 = this.f453e;
            int i14 = this.f454f;
            if (f12 != -3.4028235E38f && i14 == 0 && (f12 < 0.0f || f12 > 1.0f)) {
                f11 = 1.0f;
            } else if (f12 != -3.4028235E38f) {
                f11 = f12;
            } else if (i14 == 0) {
                f11 = 1.0f;
            }
            c0327a.f32067e = f11;
            c0327a.f32068f = i14;
            c0327a.f32069g = this.f455g;
            c0327a.f32070h = f10;
            c0327a.f32071i = i11;
            float f13 = this.j;
            if (i11 == 0) {
                f10 = 1.0f - f10;
            } else if (i11 == 1) {
                f10 = f10 <= 0.5f ? f10 * 2.0f : (1.0f - f10) * 2.0f;
            } else if (i11 != 2) {
                throw new IllegalStateException(String.valueOf(i11));
            }
            c0327a.f32073l = Math.min(f13, f10);
            c0327a.f32077p = this.f458k;
            CharSequence charSequence = this.f451c;
            if (charSequence != null) {
                c0327a.f32063a = charSequence;
            }
            return c0327a;
        }
    }

    static {
        HashMap map = new HashMap();
        map.put("white", Integer.valueOf(Color.rgb(SnappyFramed.STREAM_IDENTIFIER_FLAG, SnappyFramed.STREAM_IDENTIFIER_FLAG, SnappyFramed.STREAM_IDENTIFIER_FLAG)));
        map.put("lime", Integer.valueOf(Color.rgb(0, SnappyFramed.STREAM_IDENTIFIER_FLAG, 0)));
        map.put("cyan", Integer.valueOf(Color.rgb(0, SnappyFramed.STREAM_IDENTIFIER_FLAG, SnappyFramed.STREAM_IDENTIFIER_FLAG)));
        map.put("red", Integer.valueOf(Color.rgb(SnappyFramed.STREAM_IDENTIFIER_FLAG, 0, 0)));
        map.put("yellow", Integer.valueOf(Color.rgb(SnappyFramed.STREAM_IDENTIFIER_FLAG, SnappyFramed.STREAM_IDENTIFIER_FLAG, 0)));
        map.put("magenta", Integer.valueOf(Color.rgb(SnappyFramed.STREAM_IDENTIFIER_FLAG, 0, SnappyFramed.STREAM_IDENTIFIER_FLAG)));
        map.put("blue", Integer.valueOf(Color.rgb(0, 0, SnappyFramed.STREAM_IDENTIFIER_FLAG)));
        map.put("black", Integer.valueOf(Color.rgb(0, 0, 0)));
        f438c = DesugarCollections.unmodifiableMap(map);
        HashMap map2 = new HashMap();
        map2.put("bg_white", Integer.valueOf(Color.rgb(SnappyFramed.STREAM_IDENTIFIER_FLAG, SnappyFramed.STREAM_IDENTIFIER_FLAG, SnappyFramed.STREAM_IDENTIFIER_FLAG)));
        map2.put("bg_lime", Integer.valueOf(Color.rgb(0, SnappyFramed.STREAM_IDENTIFIER_FLAG, 0)));
        map2.put("bg_cyan", Integer.valueOf(Color.rgb(0, SnappyFramed.STREAM_IDENTIFIER_FLAG, SnappyFramed.STREAM_IDENTIFIER_FLAG)));
        map2.put("bg_red", Integer.valueOf(Color.rgb(SnappyFramed.STREAM_IDENTIFIER_FLAG, 0, 0)));
        map2.put("bg_yellow", Integer.valueOf(Color.rgb(SnappyFramed.STREAM_IDENTIFIER_FLAG, SnappyFramed.STREAM_IDENTIFIER_FLAG, 0)));
        map2.put("bg_magenta", Integer.valueOf(Color.rgb(SnappyFramed.STREAM_IDENTIFIER_FLAG, 0, SnappyFramed.STREAM_IDENTIFIER_FLAG)));
        map2.put("bg_blue", Integer.valueOf(Color.rgb(0, 0, SnappyFramed.STREAM_IDENTIFIER_FLAG)));
        map2.put("bg_black", Integer.valueOf(Color.rgb(0, 0, 0)));
        f439d = DesugarCollections.unmodifiableMap(map2);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:4:0x001c  */
    public static void a(String str, b bVar, List<a> list, SpannableStringBuilder spannableStringBuilder, List<a7.d> list2) {
        int i10;
        int i11;
        int i12;
        int i13 = bVar.f444b;
        int length = spannableStringBuilder.length();
        String str2 = bVar.f443a;
        str2.getClass();
        int i14 = -1;
        switch (str2) {
            case "":
            case "v":
            case "lang":
                break;
            case "b":
                spannableStringBuilder.setSpan(new StyleSpan(1), i13, length, 33);
                break;
            case "c":
                for (String str3 : bVar.f446d) {
                    Map<String, Integer> map = f438c;
                    if (map.containsKey(str3)) {
                        spannableStringBuilder.setSpan(new ForegroundColorSpan(map.get(str3).intValue()), i13, length, 33);
                    } else {
                        Map<String, Integer> map2 = f439d;
                        if (map2.containsKey(str3)) {
                            spannableStringBuilder.setSpan(new BackgroundColorSpan(map2.get(str3).intValue()), i13, length, 33);
                        }
                    }
                }
                break;
            case "i":
                spannableStringBuilder.setSpan(new StyleSpan(2), i13, length, 33);
                break;
            case "u":
                spannableStringBuilder.setSpan(new UnderlineSpan(), i13, length, 33);
                break;
            case "ruby":
                int iC = c(list2, str, bVar);
                ArrayList arrayList = new ArrayList(list.size());
                arrayList.addAll(list);
                Collections.sort(arrayList, a.f440c);
                int i15 = bVar.f444b;
                int i16 = 0;
                int length2 = 0;
                while (i16 < arrayList.size()) {
                    if ("rt".equals(((a) arrayList.get(i16)).f441a.f443a)) {
                        a aVar = (a) arrayList.get(i16);
                        int iC2 = c(list2, str, aVar.f441a);
                        if (iC2 == i14) {
                            iC2 = iC != i14 ? iC : 1;
                        }
                        int i17 = aVar.f441a.f444b - length2;
                        int i18 = aVar.f442b - length2;
                        CharSequence charSequenceSubSequence = spannableStringBuilder.subSequence(i17, i18);
                        spannableStringBuilder.delete(i17, i18);
                        spannableStringBuilder.setSpan(new v6.c(charSequenceSubSequence.toString(), iC2), i15, i17, 33);
                        length2 = charSequenceSubSequence.length() + length2;
                        i15 = i17;
                    }
                    i16++;
                    i14 = -1;
                }
                break;
            default:
                return;
        }
        ArrayList arrayListB = b(list2, str, bVar);
        for (int i19 = 0; i19 < arrayListB.size(); i19++) {
            a7.d dVar = ((c) arrayListB.get(i19)).f448b;
            int i20 = dVar.f427l;
            if (i20 == -1 && dVar.f428m == -1) {
                i10 = -1;
            } else {
                i10 = (dVar.f428m == 1 ? (char) 2 : (char) 0) | (i20 == 1 ? (char) 1 : (char) 0);
            }
            if (i10 != -1) {
                int i21 = dVar.f427l;
                if (i21 == -1 && dVar.f428m == -1) {
                    i12 = -1;
                    i11 = 1;
                } else {
                    i11 = 1;
                    i12 = (i21 == 1 ? 1 : 0) | (dVar.f428m == 1 ? 2 : 0);
                }
                cc.f.a(spannableStringBuilder, new StyleSpan(i12), i13, length);
            } else {
                i11 = 1;
            }
            if (dVar.j == i11) {
                spannableStringBuilder.setSpan(new StrikethroughSpan(), i13, length, 33);
            }
            if (dVar.f426k == i11) {
                spannableStringBuilder.setSpan(new UnderlineSpan(), i13, length, 33);
            }
            if (dVar.f423g) {
                if (!dVar.f423g) {
                    throw new IllegalStateException("Font color not defined");
                }
                cc.f.a(spannableStringBuilder, new ForegroundColorSpan(dVar.f422f), i13, length);
            }
            if (dVar.f425i) {
                if (!dVar.f425i) {
                    throw new IllegalStateException("Background color not defined.");
                }
                cc.f.a(spannableStringBuilder, new BackgroundColorSpan(dVar.f424h), i13, length);
            }
            if (dVar.f421e != null) {
                cc.f.a(spannableStringBuilder, new TypefaceSpan(dVar.f421e), i13, length);
            }
            int i22 = dVar.f429n;
            if (i22 == 1) {
                cc.f.a(spannableStringBuilder, new AbsoluteSizeSpan((int) dVar.f430o, true), i13, length);
            } else if (i22 == 2) {
                cc.f.a(spannableStringBuilder, new RelativeSizeSpan(dVar.f430o), i13, length);
            } else if (i22 == 3) {
                cc.f.a(spannableStringBuilder, new RelativeSizeSpan(dVar.f430o / 100.0f), i13, length);
            }
            if (dVar.f432q) {
                spannableStringBuilder.setSpan(new v6.a(), i13, length, 33);
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v3 */
    /* JADX WARN: Type inference failed for: r4v5, types: [int] */
    /* JADX WARN: Type inference failed for: r4v7 */
    /* JADX WARN: Type inference failed for: r4v8 */
    public static ArrayList b(List list, String str, b bVar) {
        ?? r10;
        int size;
        boolean zIsEmpty;
        ArrayList arrayList = new ArrayList();
        for (int i10 = 0; i10 < list.size(); i10++) {
            a7.d dVar = (a7.d) list.get(i10);
            String str2 = bVar.f443a;
            Set<String> set = bVar.f446d;
            String str3 = bVar.f445c;
            if (dVar.f417a.isEmpty() && dVar.f418b.isEmpty() && dVar.f419c.isEmpty() && dVar.f420d.isEmpty()) {
                zIsEmpty = TextUtils.isEmpty(str2);
            } else {
                int iA = a7.d.a(a7.d.a(a7.d.a(0, dVar.f417a, 1073741824, str), dVar.f418b, 2, str2), dVar.f420d, 4, str3);
                if (iA == -1 || !set.containsAll(dVar.f419c)) {
                    r10 = 0;
                } else {
                    size = iA + (dVar.f419c.size() * 4);
                }
            }
            if (r10 > 0) {
                r10 = size;
                r10 = zIsEmpty;
                arrayList.add(new c(r10, dVar));
            } else {
                r10 = size;
                r10 = zIsEmpty;
            }
        }
        Collections.sort(arrayList);
        return arrayList;
    }

    public static int c(List<a7.d> list, String str, b bVar) {
        ArrayList arrayListB = b(list, str, bVar);
        for (int i10 = 0; i10 < arrayListB.size(); i10++) {
            int i11 = ((c) arrayListB.get(i10)).f448b.f431p;
            if (i11 != -1) {
                return i11;
            }
        }
        return -1;
    }

    public static e d(String str, Matcher matcher, x xVar, ArrayList arrayList) {
        d dVar = new d();
        try {
            String strGroup = matcher.group(1);
            strGroup.getClass();
            dVar.f449a = i.b(strGroup);
            String strGroup2 = matcher.group(2);
            strGroup2.getClass();
            dVar.f450b = i.b(strGroup2);
            String strGroup3 = matcher.group(3);
            strGroup3.getClass();
            e(strGroup3, dVar);
            StringBuilder sb2 = new StringBuilder();
            String strE = xVar.e();
            while (!TextUtils.isEmpty(strE)) {
                if (sb2.length() > 0) {
                    sb2.append("\n");
                }
                sb2.append(strE.trim());
                strE = xVar.e();
            }
            dVar.f451c = f(str, sb2.toString(), arrayList);
            return new e(dVar.a().a(), dVar.f449a, dVar.f450b);
        } catch (NumberFormatException unused) {
            p.f("WebvttCueParser", "Skipping cue with bad header: " + matcher.group());
            return null;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:14:0x004a  */
    /* JADX WARN: Code duplicated, block: B:53:0x00bf  */
    public static void e(String str, d dVar) {
        int i10;
        int i11;
        int i12;
        Matcher matcher = f437b.matcher(str);
        while (matcher.find()) {
            String strGroup = matcher.group(1);
            strGroup.getClass();
            String strGroup2 = matcher.group(2);
            strGroup2.getClass();
            try {
                if ("line".equals(strGroup)) {
                    g(strGroup2, dVar);
                } else {
                    if ("align".equals(strGroup)) {
                        switch (strGroup2) {
                            case "center":
                            case "middle":
                                i10 = 2;
                                break;
                            case "end":
                                i10 = 3;
                                break;
                            case "left":
                                i10 = 4;
                                break;
                            case "right":
                                i10 = 5;
                                break;
                            case "start":
                                i10 = 1;
                                break;
                            default:
                                p.f("WebvttCueParser", "Invalid alignment value: ".concat(strGroup2));
                                i10 = 2;
                                break;
                        }
                        dVar.f452d = i10;
                    } else if ("position".equals(strGroup)) {
                        int iIndexOf = strGroup2.indexOf(44);
                        if (iIndexOf != -1) {
                            String strSubstring = strGroup2.substring(iIndexOf + 1);
                            strSubstring.getClass();
                            switch (strSubstring) {
                                case "line-left":
                                case "start":
                                    i11 = 0;
                                    break;
                                case "center":
                                case "middle":
                                    i11 = 1;
                                    break;
                                case "line-right":
                                case "end":
                                    i11 = 2;
                                    break;
                                default:
                                    p.f("WebvttCueParser", "Invalid anchor value: ".concat(strSubstring));
                                    i11 = Integer.MIN_VALUE;
                                    break;
                            }
                            dVar.f457i = i11;
                            strGroup2 = strGroup2.substring(0, iIndexOf);
                        }
                        dVar.f456h = i.a(strGroup2);
                    } else if ("size".equals(strGroup)) {
                        dVar.j = i.a(strGroup2);
                    } else if ("vertical".equals(strGroup)) {
                        if (strGroup2.equals("lr")) {
                            i12 = 2;
                        } else if (strGroup2.equals("rl")) {
                            i12 = 1;
                        } else {
                            p.f("WebvttCueParser", "Invalid 'vertical' value: ".concat(strGroup2));
                            i12 = Integer.MIN_VALUE;
                        }
                        dVar.f458k = i12;
                    } else {
                        p.f("WebvttCueParser", "Unknown cue setting " + strGroup + ":" + strGroup2);
                    }
                }
            } catch (NumberFormatException unused) {
                p.f("WebvttCueParser", "Skipping bad cue setting: " + matcher.group());
            }
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:36:0x00a3  */
    public static SpannedString f(String str, String str2, List<a7.d> list) {
        char c10;
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
        ArrayDeque arrayDeque = new ArrayDeque();
        ArrayList arrayList = new ArrayList();
        int i10 = 0;
        while (true) {
            String strTrim = "";
            if (i10 >= str2.length()) {
                break;
            }
            char cCharAt = str2.charAt(i10);
            if (cCharAt == '&') {
                i10++;
                int iIndexOf = str2.indexOf(59, i10);
                int iIndexOf2 = str2.indexOf(32, i10);
                if (iIndexOf == -1) {
                    iIndexOf = iIndexOf2;
                } else if (iIndexOf2 != -1) {
                    iIndexOf = Math.min(iIndexOf, iIndexOf2);
                }
                if (iIndexOf != -1) {
                    String strSubstring = str2.substring(i10, iIndexOf);
                    strSubstring.getClass();
                    switch (strSubstring) {
                        case "gt":
                            spannableStringBuilder.append('>');
                            break;
                        case "lt":
                            spannableStringBuilder.append('<');
                            break;
                        case "amp":
                            spannableStringBuilder.append('&');
                            break;
                        case "nbsp":
                            spannableStringBuilder.append(' ');
                            break;
                        default:
                            p.f("WebvttCueParser", "ignoring unsupported entity: '&" + strSubstring + ";'");
                            break;
                    }
                    if (iIndexOf == iIndexOf2) {
                        spannableStringBuilder.append((CharSequence) " ");
                    }
                    i10 = iIndexOf + 1;
                } else {
                    spannableStringBuilder.append(cCharAt);
                }
            } else if (cCharAt != '<') {
                spannableStringBuilder.append(cCharAt);
                i10++;
            } else {
                int length = i10 + 1;
                if (length < str2.length()) {
                    boolean z10 = str2.charAt(length) == '/';
                    int iIndexOf3 = str2.indexOf(62, length);
                    length = iIndexOf3 == -1 ? str2.length() : iIndexOf3 + 1;
                    int i11 = length - 2;
                    boolean z11 = str2.charAt(i11) == '/';
                    int i12 = i10 + (z10 ? 2 : 1);
                    if (!z11) {
                        i11 = length - 1;
                    }
                    String strSubstring2 = str2.substring(i12, i11);
                    if (!strSubstring2.trim().isEmpty()) {
                        String strTrim2 = strSubstring2.trim();
                        d7.a.b(!strTrim2.isEmpty());
                        int i13 = j0.f21513a;
                        String str3 = strTrim2.split("[ \\.]", 2)[0];
                        str3.getClass();
                        switch (str3) {
                            case "b":
                            case "c":
                            case "i":
                            case "u":
                            case "v":
                            case "rt":
                            case "lang":
                            case "ruby":
                                if (z10) {
                                    while (!arrayDeque.isEmpty()) {
                                        b bVar = (b) arrayDeque.pop();
                                        a(str, bVar, arrayList, spannableStringBuilder, list);
                                        if (arrayDeque.isEmpty()) {
                                            arrayList.clear();
                                        } else {
                                            arrayList.add(new a(bVar, spannableStringBuilder.length()));
                                        }
                                        if (bVar.f443a.equals(str3)) {
                                            break;
                                        }
                                    }
                                    break;
                                } else if (!z11) {
                                    int length2 = spannableStringBuilder.length();
                                    String strTrim3 = strSubstring2.trim();
                                    d7.a.b(!strTrim3.isEmpty());
                                    int iIndexOf4 = strTrim3.indexOf(" ");
                                    if (iIndexOf4 == -1) {
                                        c10 = 0;
                                    } else {
                                        strTrim = strTrim3.substring(iIndexOf4).trim();
                                        c10 = 0;
                                        strTrim3 = strTrim3.substring(0, iIndexOf4);
                                    }
                                    String[] strArrSplit = strTrim3.split("\\.", -1);
                                    String str4 = strArrSplit[c10];
                                    HashSet hashSet = new HashSet();
                                    for (int i14 = 1; i14 < strArrSplit.length; i14++) {
                                        hashSet.add(strArrSplit[i14]);
                                    }
                                    arrayDeque.push(new b(hashSet, length2, str4, strTrim));
                                    break;
                                }
                                break;
                        }
                    }
                }
                i10 = length;
            }
        }
        while (!arrayDeque.isEmpty()) {
            a(str, (b) arrayDeque.pop(), arrayList, spannableStringBuilder, list);
        }
        a(str, new b(Collections.EMPTY_SET, 0, "", ""), Collections.EMPTY_LIST, spannableStringBuilder, list);
        return SpannedString.valueOf(spannableStringBuilder);
    }

    public static void g(String str, d dVar) {
        int iIndexOf = str.indexOf(44);
        if (iIndexOf != -1) {
            String strSubstring = str.substring(iIndexOf + 1);
            strSubstring.getClass();
            int i10 = 2;
            switch (strSubstring) {
                case "center":
                case "middle":
                    i10 = 1;
                    break;
                case "end":
                    break;
                case "start":
                    i10 = 0;
                    break;
                default:
                    p.f("WebvttCueParser", "Invalid anchor value: ".concat(strSubstring));
                    i10 = Integer.MIN_VALUE;
                    break;
            }
            dVar.f455g = i10;
            str = str.substring(0, iIndexOf);
        }
        if (str.endsWith("%")) {
            dVar.f453e = i.a(str);
            dVar.f454f = 0;
        } else {
            dVar.f453e = Integer.parseInt(str);
            dVar.f454f = 1;
        }
    }
}
