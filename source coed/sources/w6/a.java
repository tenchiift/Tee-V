package w6;

import android.graphics.PointF;
import android.text.Layout;
import android.text.SpannableString;
import android.text.TextUtils;
import android.text.style.ForegroundColorSpan;
import android.text.style.StrikethroughSpan;
import android.text.style.StyleSpan;
import android.text.style.UnderlineSpan;
import androidx.appcompat.widget.z;
import cd.f;
import com.google.android.gms.common.api.internal.p;
import d7.j0;
import d7.x;
import java.util.ArrayList;
import java.util.Collection;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import r6.d;

/* JADX INFO: loaded from: classes.dex */
public final class a extends r6.b {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final Pattern f36141g = Pattern.compile("(?:(\\d+):)?(\\d+):(\\d+)[:.](\\d+)");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f36142b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final b f36143c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public LinkedHashMap f36144d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f36145e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public float f36146f;

    public a(List<byte[]> list) {
        super("SsaDecoder");
        this.f36145e = -3.4028235E38f;
        this.f36146f = -3.4028235E38f;
        if (list == null || list.isEmpty()) {
            this.f36142b = false;
            this.f36143c = null;
            return;
        }
        this.f36142b = true;
        String strO = j0.o(list.get(0));
        d7.a.b(strO.startsWith("Format:"));
        b bVarA = b.a(strO);
        bVarA.getClass();
        this.f36143c = bVarA;
        d(new x(list.get(1)));
    }

    public static int c(long j, ArrayList arrayList, ArrayList arrayList2) {
        int i10;
        int size = arrayList.size() - 1;
        while (true) {
            if (size < 0) {
                i10 = 0;
                break;
            }
            if (((Long) arrayList.get(size)).longValue() == j) {
                return size;
            }
            if (((Long) arrayList.get(size)).longValue() < j) {
                i10 = size + 1;
                break;
            }
            size--;
        }
        arrayList.add(i10, Long.valueOf(j));
        arrayList2.add(i10, i10 == 0 ? new ArrayList() : new ArrayList((Collection) arrayList2.get(i10 - 1)));
        return i10;
    }

    public static long e(String str) {
        Matcher matcher = f36141g.matcher(str.trim());
        if (!matcher.matches()) {
            return -9223372036854775807L;
        }
        String strGroup = matcher.group(1);
        int i10 = j0.f21513a;
        return (Long.parseLong(matcher.group(4)) * 10000) + (Long.parseLong(matcher.group(3)) * 1000000) + (Long.parseLong(matcher.group(2)) * 60000000) + (Long.parseLong(strGroup) * 3600000000L);
    }

    @Override // r6.b
    public final d b(int i10, boolean z10, byte[] bArr) {
        x xVar;
        Layout.Alignment alignment;
        int i11;
        int i12;
        int i13;
        int i14;
        float f10;
        int i15;
        int i16;
        int iA;
        int i17;
        a aVar = this;
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        x xVar2 = new x(bArr, i10);
        boolean z11 = aVar.f36142b;
        if (!z11) {
            aVar.d(xVar2);
        }
        b bVarA = z11 ? aVar.f36143c : null;
        while (true) {
            String strE = xVar2.e();
            if (strE == null) {
                return new p(arrayList, arrayList2);
            }
            if (strE.startsWith("Format:")) {
                bVarA = b.a(strE);
            } else {
                if (strE.startsWith("Dialogue:")) {
                    if (bVarA == null) {
                        d7.p.f("SsaDecoder", "Skipping dialogue line before complete format: ".concat(strE));
                    } else {
                        int i18 = bVarA.f36151e;
                        d7.a.b(strE.startsWith("Dialogue:"));
                        String[] strArrSplit = strE.substring(9).split(",", i18);
                        if (strArrSplit.length != i18) {
                            d7.p.f("SsaDecoder", "Skipping dialogue line with fewer columns than format: ".concat(strE));
                        } else {
                            if (e(strArrSplit[bVarA.f36147a]) == -9223372036854775807L) {
                                d7.p.f("SsaDecoder", "Skipping invalid timing: ".concat(strE));
                            } else {
                                long jE = e(strArrSplit[bVarA.f36148b]);
                                if (jE == -9223372036854775807L) {
                                    d7.p.f("SsaDecoder", "Skipping invalid timing: ".concat(strE));
                                } else {
                                    LinkedHashMap linkedHashMap = aVar.f36144d;
                                    c cVar = (linkedHashMap == null || (i17 = bVarA.f36149c) == -1) ? null : (c) linkedHashMap.get(strArrSplit[i17].trim());
                                    String str = strArrSplit[bVarA.f36150d];
                                    Matcher matcher = c.b.f36169a.matcher(str);
                                    PointF pointF = null;
                                    int i19 = -1;
                                    while (matcher.find()) {
                                        x xVar3 = xVar2;
                                        String strGroup = matcher.group(1);
                                        strGroup.getClass();
                                        try {
                                            PointF pointFA = c.b.a(strGroup);
                                            if (pointFA != null) {
                                                pointF = pointFA;
                                            }
                                        } catch (RuntimeException unused) {
                                        }
                                        try {
                                            Matcher matcher2 = c.b.f36172d.matcher(strGroup);
                                            if (matcher2.find()) {
                                                String strGroup2 = matcher2.group(1);
                                                strGroup2.getClass();
                                                iA = c.a(strGroup2);
                                            } else {
                                                iA = -1;
                                            }
                                            if (iA != -1) {
                                                i19 = iA;
                                            }
                                        } catch (RuntimeException unused2) {
                                        }
                                        xVar2 = xVar3;
                                    }
                                    xVar = xVar2;
                                    String strReplace = c.b.f36169a.matcher(str).replaceAll("").replace("\\N", "\n").replace("\\n", "\n").replace("\\h", " ");
                                    float f11 = aVar.f36145e;
                                    float f12 = aVar.f36146f;
                                    SpannableString spannableString = new SpannableString(strReplace);
                                    r6.a.C0327a c0327a = new r6.a.C0327a();
                                    c0327a.f32063a = spannableString;
                                    if (cVar != null) {
                                        boolean z12 = cVar.f36157f;
                                        Integer num = cVar.f36154c;
                                        if (num != null) {
                                            spannableString.setSpan(new ForegroundColorSpan(num.intValue()), 0, spannableString.length(), 33);
                                        }
                                        float f13 = cVar.f36155d;
                                        if (f13 != -3.4028235E38f && f12 != -3.4028235E38f) {
                                            c0327a.f32072k = f13 / f12;
                                            c0327a.j = 1;
                                        }
                                        boolean z13 = cVar.f36156e;
                                        if (z13 && z12) {
                                            i15 = 33;
                                            i16 = 0;
                                            spannableString.setSpan(new StyleSpan(3), 0, spannableString.length(), 33);
                                        } else {
                                            i15 = 33;
                                            i16 = 0;
                                            if (z13) {
                                                spannableString.setSpan(new StyleSpan(1), 0, spannableString.length(), 33);
                                            } else if (z12) {
                                                spannableString.setSpan(new StyleSpan(2), 0, spannableString.length(), 33);
                                            }
                                        }
                                        if (cVar.f36158g) {
                                            spannableString.setSpan(new UnderlineSpan(), i16, spannableString.length(), i15);
                                        }
                                        if (cVar.f36159h) {
                                            spannableString.setSpan(new StrikethroughSpan(), i16, spannableString.length(), i15);
                                        }
                                    } else {
                                        bVarA = bVarA;
                                        f11 = f11;
                                        f12 = f12;
                                    }
                                    int i20 = -1;
                                    if (i19 != -1) {
                                        i20 = i19;
                                    } else if (cVar != null) {
                                        i20 = cVar.f36153b;
                                    }
                                    switch (i20) {
                                        case 0:
                                        default:
                                            a9.b.e(i20, "Unknown alignment: ", "SsaDecoder");
                                        case -1:
                                            alignment = null;
                                            break;
                                        case 1:
                                        case 4:
                                        case 7:
                                            alignment = Layout.Alignment.ALIGN_NORMAL;
                                            break;
                                        case 2:
                                        case 5:
                                        case 8:
                                            alignment = Layout.Alignment.ALIGN_CENTER;
                                            break;
                                        case 3:
                                        case 6:
                                        case 9:
                                            alignment = Layout.Alignment.ALIGN_OPPOSITE;
                                            break;
                                    }
                                    c0327a.f32065c = alignment;
                                    switch (i20) {
                                        case 0:
                                        default:
                                            a9.b.e(i20, "Unknown alignment: ", "SsaDecoder");
                                        case -1:
                                            i11 = Integer.MIN_VALUE;
                                            break;
                                        case 1:
                                        case 4:
                                        case 7:
                                            i11 = 0;
                                            break;
                                        case 2:
                                        case 5:
                                        case 8:
                                            i11 = 1;
                                            break;
                                        case 3:
                                        case 6:
                                        case 9:
                                            i11 = 2;
                                            break;
                                    }
                                    c0327a.f32071i = i11;
                                    switch (i20) {
                                        case 0:
                                        default:
                                            a9.b.e(i20, "Unknown alignment: ", "SsaDecoder");
                                        case -1:
                                            i12 = Integer.MIN_VALUE;
                                            break;
                                        case 1:
                                        case 2:
                                        case 3:
                                            i12 = 2;
                                            break;
                                        case 4:
                                        case 5:
                                        case 6:
                                            i12 = 1;
                                            break;
                                        case 7:
                                        case 8:
                                        case 9:
                                            i12 = 0;
                                            break;
                                    }
                                    c0327a.f32069g = i12;
                                    if (pointF == null || f12 == -3.4028235E38f || f11 == -3.4028235E38f) {
                                        int i21 = c0327a.f32071i;
                                        float f14 = 0.05f;
                                        if (i21 != 0) {
                                            i13 = 1;
                                            if (i21 != 1) {
                                                i14 = 2;
                                                f10 = i21 != 2 ? -3.4028235E38f : 0.95f;
                                            } else {
                                                i14 = 2;
                                                f10 = 0.5f;
                                            }
                                        } else {
                                            i13 = 1;
                                            i14 = 2;
                                            f10 = 0.05f;
                                        }
                                        c0327a.f32070h = f10;
                                        if (i12 != 0) {
                                            f14 = i12 != i13 ? i12 != i14 ? -3.4028235E38f : 0.95f : 0.5f;
                                        }
                                        c0327a.f32067e = f14;
                                        c0327a.f32068f = 0;
                                    } else {
                                        c0327a.f32070h = pointF.x / f11;
                                        c0327a.f32067e = pointF.y / f12;
                                        c0327a.f32068f = 0;
                                    }
                                    r6.a aVarA = c0327a.a();
                                    int iC = c(jE, arrayList2, arrayList);
                                    for (int iC2 = c(r9, arrayList2, arrayList); iC2 < iC; iC2++) {
                                        ((List) arrayList.get(iC2)).add(aVarA);
                                    }
                                }
                            }
                        }
                    }
                    xVar = xVar2;
                    bVarA = bVarA;
                } else {
                    xVar = xVar2;
                    bVarA = bVarA;
                }
                aVar = this;
                xVar2 = xVar;
                bVarA = bVarA;
            }
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:143:0x0278  */
    /* JADX WARN: Code duplicated, block: B:42:0x00d4  */
    public final void d(x xVar) {
        float f10;
        c cVar;
        float f11;
        while (true) {
            String strE = xVar.e();
            if (strE == null) {
                return;
            }
            char c10 = '[';
            if ("[Script Info]".equalsIgnoreCase(strE)) {
                while (true) {
                    String strE2 = xVar.e();
                    if (strE2 == null || (xVar.a() != 0 && (xVar.f21581a[xVar.f21582b] & 255) == 91)) {
                        break;
                    }
                    String[] strArrSplit = strE2.split(":");
                    if (strArrSplit.length == 2) {
                        String strU = f.u(strArrSplit[0].trim());
                        strU.getClass();
                        if (strU.equals("playresx")) {
                            this.f36145e = Float.parseFloat(strArrSplit[1].trim());
                        } else if (strU.equals("playresy")) {
                            try {
                                this.f36146f = Float.parseFloat(strArrSplit[1].trim());
                            } catch (NumberFormatException unused) {
                            }
                        }
                    }
                }
            } else if ("[V4+ Styles]".equalsIgnoreCase(strE)) {
                LinkedHashMap linkedHashMap = new LinkedHashMap();
                while (true) {
                    c.a aVar = null;
                    while (true) {
                        String strE3 = xVar.e();
                        if (strE3 != null && (xVar.a() == 0 || (xVar.f21581a[xVar.f21582b] & 255) != c10)) {
                            if (strE3.startsWith("Format:")) {
                                String[] strArrSplit2 = TextUtils.split(strE3.substring(7), ",");
                                int i10 = -1;
                                int i11 = -1;
                                int i12 = -1;
                                int i13 = -1;
                                int i14 = -1;
                                int i15 = -1;
                                int i16 = -1;
                                int i17 = -1;
                                for (int i18 = 0; i18 < strArrSplit2.length; i18++) {
                                    String strU2 = f.u(strArrSplit2[i18].trim());
                                    strU2.getClass();
                                    switch (strU2) {
                                        case "italic":
                                            i15 = i18;
                                            break;
                                        case "underline":
                                            i16 = i18;
                                            break;
                                        case "strikeout":
                                            i17 = i18;
                                            break;
                                        case "primarycolour":
                                            i12 = i18;
                                            break;
                                        case "bold":
                                            i14 = i18;
                                            break;
                                        case "name":
                                            i10 = i18;
                                            break;
                                        case "fontsize":
                                            i13 = i18;
                                            break;
                                        case "alignment":
                                            i11 = i18;
                                            break;
                                    }
                                }
                                if (i10 != -1) {
                                    aVar = new c.a(i10, i11, i12, i13, i14, i15, i16, i17, strArrSplit2.length);
                                }
                            } else {
                                if (strE3.startsWith("Style:")) {
                                    if (aVar == null) {
                                        d7.p.f("SsaDecoder", "Skipping 'Style:' line before 'Format:' line: ".concat(strE3));
                                    } else {
                                        d7.a.b(strE3.startsWith("Style:"));
                                        String[] strArrSplit3 = TextUtils.split(strE3.substring(6), ",");
                                        int length = strArrSplit3.length;
                                        int i19 = aVar.f36168i;
                                        if (length != i19) {
                                            int length2 = strArrSplit3.length;
                                            int i20 = j0.f21513a;
                                            Locale locale = Locale.US;
                                            StringBuilder sbF = z.f("Skipping malformed 'Style:' line (expected ", i19, " values, found ", length2, "): '");
                                            sbF.append(strE3);
                                            sbF.append("'");
                                            d7.p.f("SsaStyle", sbF.toString());
                                        } else {
                                            try {
                                                String strTrim = strArrSplit3[aVar.f36160a].trim();
                                                int i21 = aVar.f36161b;
                                                int iA = i21 != -1 ? c.a(strArrSplit3[i21].trim()) : -1;
                                                int i22 = aVar.f36162c;
                                                Integer numC = i22 != -1 ? c.c(strArrSplit3[i22].trim()) : null;
                                                int i23 = aVar.f36163d;
                                                if (i23 != -1) {
                                                    String strTrim2 = strArrSplit3[i23].trim();
                                                    try {
                                                        f11 = Float.parseFloat(strTrim2);
                                                    } catch (NumberFormatException e10) {
                                                        d7.p.e(e10, "SsaStyle", "Failed to parse font size: '" + strTrim2 + "'");
                                                        f11 = -3.4028235E38f;
                                                    }
                                                    f10 = f11;
                                                } else {
                                                    f10 = -3.4028235E38f;
                                                }
                                                int i24 = aVar.f36164e;
                                                boolean z10 = i24 != -1 && c.b(strArrSplit3[i24].trim());
                                                int i25 = aVar.f36165f;
                                                boolean z11 = i25 != -1 && c.b(strArrSplit3[i25].trim());
                                                int i26 = aVar.f36166g;
                                                boolean z12 = i26 != -1 && c.b(strArrSplit3[i26].trim());
                                                int i27 = aVar.f36167h;
                                                cVar = new c(strTrim, iA, numC, f10, z10, z11, z12, i27 != -1 && c.b(strArrSplit3[i27].trim()));
                                            } catch (RuntimeException e11) {
                                                d7.p.e(e11, "SsaStyle", "Skipping malformed 'Style:' line: '" + strE3 + "'");
                                                cVar = null;
                                            }
                                            if (cVar != null) {
                                                linkedHashMap.put(cVar.f36152a, cVar);
                                            }
                                        }
                                        cVar = null;
                                        if (cVar != null) {
                                            linkedHashMap.put(cVar.f36152a, cVar);
                                        }
                                    }
                                }
                                c10 = '[';
                            }
                        }
                    }
                }
                this.f36144d = linkedHashMap;
            } else if ("[V4 Styles]".equalsIgnoreCase(strE)) {
                d7.p.d("SsaDecoder", "[V4 Styles] are not supported");
            } else if ("[Events]".equalsIgnoreCase(strE)) {
                return;
            }
        }
    }
}
