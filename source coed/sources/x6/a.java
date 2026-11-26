package x6;

import android.text.Html;
import android.text.Spanned;
import android.text.TextUtils;
import d7.p;
import d7.x;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import k0.g;
import r6.b;
import r6.d;

/* JADX INFO: loaded from: classes.dex */
public final class a extends b {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Pattern f36788d = Pattern.compile("\\s*((?:(\\d+):)?(\\d+):(\\d+)(?:,(\\d+))?)\\s*-->\\s*((?:(\\d+):)?(\\d+):(\\d+)(?:,(\\d+))?)\\s*");

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Pattern f36789e = Pattern.compile("\\{\\\\.*?\\}");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final StringBuilder f36790b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayList<String> f36791c;

    public a() {
        super("SubripDecoder");
        this.f36790b = new StringBuilder();
        this.f36791c = new ArrayList<>();
    }

    public static long c(Matcher matcher, int i10) {
        String strGroup = matcher.group(i10 + 1);
        long j = strGroup != null ? Long.parseLong(strGroup) * 3600000 : 0L;
        String strGroup2 = matcher.group(i10 + 2);
        strGroup2.getClass();
        long j10 = (Long.parseLong(strGroup2) * 60000) + j;
        String strGroup3 = matcher.group(i10 + 3);
        strGroup3.getClass();
        long j11 = (Long.parseLong(strGroup3) * 1000) + j10;
        String strGroup4 = matcher.group(i10 + 4);
        if (strGroup4 != null) {
            j11 += Long.parseLong(strGroup4);
        }
        return j11 * 1000;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:48:0x0117  */
    /* JADX WARN: Code duplicated, block: B:50:0x011d  */
    /* JADX WARN: Code duplicated, block: B:53:0x0125  */
    /* JADX WARN: Code duplicated, block: B:76:0x0163  */
    /* JADX WARN: Code duplicated, block: B:86:0x017b  */
    /* JADX WARN: Code duplicated, block: B:91:0x018d  */
    @Override // r6.b
    public final d b(int i10, boolean z10, byte[] bArr) {
        String str;
        int i11;
        int i12;
        float f10;
        r6.a aVarA;
        this = this;
        ArrayList arrayList = new ArrayList();
        long[] jArrCopyOf = new long[32];
        x xVar = new x(bArr, i10);
        int i13 = 0;
        int i14 = 0;
        while (true) {
            String strE = xVar.e();
            if (strE == null) {
                break;
            }
            if (strE.length() != 0) {
                try {
                    Integer.parseInt(strE);
                    String strE2 = xVar.e();
                    if (strE2 == null) {
                        p.f("SubripDecoder", "Unexpected end");
                        break;
                    }
                    Matcher matcher = f36788d.matcher(strE2);
                    if (matcher.matches()) {
                        long jC = c(matcher, 1);
                        if (i14 == jArrCopyOf.length) {
                            jArrCopyOf = Arrays.copyOf(jArrCopyOf, i14 * 2);
                        }
                        int i15 = i14 + 1;
                        jArrCopyOf[i14] = jC;
                        long jC2 = c(matcher, 6);
                        if (i15 == jArrCopyOf.length) {
                            jArrCopyOf = Arrays.copyOf(jArrCopyOf, i15 * 2);
                        }
                        i14 += 2;
                        jArrCopyOf[i15] = jC2;
                        StringBuilder sb2 = this.f36790b;
                        sb2.setLength(i13);
                        ArrayList<String> arrayList2 = this.f36791c;
                        arrayList2.clear();
                        for (String strE3 = xVar.e(); !TextUtils.isEmpty(strE3); strE3 = xVar.e()) {
                            if (sb2.length() > 0) {
                                sb2.append("<br>");
                            }
                            String strTrim = strE3.trim();
                            StringBuilder sb3 = new StringBuilder(strTrim);
                            Matcher matcher2 = f36789e.matcher(strTrim);
                            int i16 = 0;
                            while (matcher2.find()) {
                                String strGroup = matcher2.group();
                                arrayList2.add(strGroup);
                                int iStart = matcher2.start() - i16;
                                int length = strGroup.length();
                                sb3.replace(iStart, iStart + length, "");
                                i16 += length;
                            }
                            sb2.append(sb3.toString());
                        }
                        Spanned spannedFromHtml = Html.fromHtml(sb2.toString());
                        int i17 = 0;
                        while (true) {
                            if (i17 >= arrayList2.size()) {
                                str = null;
                                break;
                            }
                            str = arrayList2.get(i17);
                            if (str.matches("\\{\\\\an[1-9]\\}")) {
                                break;
                            }
                            i17++;
                        }
                        r6.a.C0327a c0327a = new r6.a.C0327a();
                        c0327a.f32063a = spannedFromHtml;
                        if (str == null) {
                            aVarA = c0327a.a();
                        } else {
                            switch (str.hashCode()) {
                                case -685620710:
                                    if (str.equals("{\\an1}")) {
                                        c0327a.f32071i = 0;
                                    } else {
                                        c0327a.f32071i = 1;
                                    }
                                    break;
                                case -685620679:
                                    str.equals("{\\an2}");
                                    c0327a.f32071i = 1;
                                    break;
                                case -685620648:
                                    if (str.equals("{\\an3}")) {
                                        c0327a.f32071i = 2;
                                    } else {
                                        c0327a.f32071i = 1;
                                    }
                                    break;
                                case -685620617:
                                    if (str.equals("{\\an4}")) {
                                        c0327a.f32071i = 0;
                                    } else {
                                        c0327a.f32071i = 1;
                                    }
                                    break;
                                case -685620586:
                                    str.equals("{\\an5}");
                                    c0327a.f32071i = 1;
                                    break;
                                case -685620555:
                                    if (str.equals("{\\an6}")) {
                                        c0327a.f32071i = 2;
                                    } else {
                                        c0327a.f32071i = 1;
                                    }
                                    break;
                                case -685620524:
                                    if (str.equals("{\\an7}")) {
                                        c0327a.f32071i = 0;
                                    } else {
                                        c0327a.f32071i = 1;
                                    }
                                    break;
                                case -685620493:
                                    str.equals("{\\an8}");
                                    c0327a.f32071i = 1;
                                    break;
                                case -685620462:
                                    if (str.equals("{\\an9}")) {
                                        c0327a.f32071i = 2;
                                    } else {
                                        c0327a.f32071i = 1;
                                    }
                                    break;
                                default:
                                    c0327a.f32071i = 1;
                                    break;
                            }
                            switch (str.hashCode()) {
                                case -685620710:
                                    if (str.equals("{\\an1}")) {
                                        c0327a.f32069g = 2;
                                        i11 = 1;
                                    } else {
                                        i11 = 1;
                                        c0327a.f32069g = 1;
                                    }
                                    break;
                                case -685620679:
                                    if (str.equals("{\\an2}")) {
                                        c0327a.f32069g = 2;
                                        i11 = 1;
                                    } else {
                                        i11 = 1;
                                        c0327a.f32069g = 1;
                                    }
                                    break;
                                case -685620648:
                                    if (str.equals("{\\an3}")) {
                                        c0327a.f32069g = 2;
                                        i11 = 1;
                                    } else {
                                        i11 = 1;
                                        c0327a.f32069g = 1;
                                    }
                                    break;
                                case -685620617:
                                    str.equals("{\\an4}");
                                    i11 = 1;
                                    c0327a.f32069g = 1;
                                    break;
                                case -685620586:
                                    str.equals("{\\an5}");
                                    i11 = 1;
                                    c0327a.f32069g = 1;
                                    break;
                                case -685620555:
                                    str.equals("{\\an6}");
                                    i11 = 1;
                                    c0327a.f32069g = 1;
                                    break;
                                case -685620524:
                                    if (str.equals("{\\an7}")) {
                                        c0327a.f32069g = 0;
                                        i11 = 1;
                                    } else {
                                        i11 = 1;
                                        c0327a.f32069g = 1;
                                    }
                                    break;
                                case -685620493:
                                    if (str.equals("{\\an8}")) {
                                        c0327a.f32069g = 0;
                                        i11 = 1;
                                    } else {
                                        i11 = 1;
                                        c0327a.f32069g = 1;
                                    }
                                    break;
                                case -685620462:
                                    if (str.equals("{\\an9}")) {
                                        c0327a.f32069g = 0;
                                        i11 = 1;
                                    } else {
                                        i11 = 1;
                                        c0327a.f32069g = 1;
                                    }
                                    break;
                                default:
                                    i11 = 1;
                                    c0327a.f32069g = 1;
                                    break;
                            }
                            int i18 = c0327a.f32071i;
                            float f11 = 0.08f;
                            if (i18 == 0) {
                                i12 = 2;
                                f10 = 0.08f;
                            } else if (i18 != i11) {
                                i12 = 2;
                                if (i18 != 2) {
                                    throw new IllegalArgumentException();
                                }
                                f10 = 0.92f;
                            } else {
                                i12 = 2;
                                f10 = 0.5f;
                            }
                            c0327a.f32070h = f10;
                            int i19 = c0327a.f32069g;
                            if (i19 != 0) {
                                if (i19 == i11) {
                                    f11 = 0.5f;
                                } else {
                                    if (i19 != i12) {
                                        throw new IllegalArgumentException();
                                    }
                                    f11 = 0.92f;
                                }
                            }
                            c0327a.f32067e = f11;
                            c0327a.f32068f = 0;
                            aVarA = c0327a.a();
                        }
                        arrayList.add(aVarA);
                        arrayList.add(r6.a.f32046r);
                        jArrCopyOf = jArrCopyOf;
                    } else {
                        p.f("SubripDecoder", "Skipping invalid timing: ".concat(strE2));
                    }
                    i13 = 0;
                } catch (NumberFormatException unused) {
                    p.f("SubripDecoder", "Skipping invalid index: ".concat(strE));
                }
            }
        }
        return new g((r6.a[]) arrayList.toArray(new r6.a[0]), Arrays.copyOf(jArrCopyOf, i14));
    }
}
