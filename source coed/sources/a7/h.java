package a7;

import android.text.TextUtils;
import c5.c1;
import com.huawei.openalliance.ad.constant.w;
import d7.j0;
import d7.p;
import d7.x;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class h extends r6.b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final x f459b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final c f460c;

    public h() {
        super("WebvttDecoder");
        this.f459b = new x();
        this.f460c = new c();
    }

    /* JADX WARN: Code duplicated, block: B:128:0x0220  */
    /* JADX WARN: Code duplicated, block: B:129:0x022b  */
    /* JADX WARN: Code duplicated, block: B:131:0x0234  */
    /* JADX WARN: Code duplicated, block: B:132:0x023e  */
    /* JADX WARN: Code duplicated, block: B:134:0x0246  */
    /* JADX WARN: Code duplicated, block: B:136:0x024e  */
    /* JADX WARN: Code duplicated, block: B:137:0x0252  */
    /* JADX WARN: Code duplicated, block: B:139:0x025a  */
    /* JADX WARN: Code duplicated, block: B:140:0x025f  */
    /* JADX WARN: Code duplicated, block: B:142:0x0267  */
    /* JADX WARN: Code duplicated, block: B:148:0x027a  */
    /* JADX WARN: Code duplicated, block: B:150:0x027f  */
    /* JADX WARN: Code duplicated, block: B:152:0x0287  */
    /* JADX WARN: Code duplicated, block: B:154:0x028f  */
    /* JADX WARN: Code duplicated, block: B:155:0x0294  */
    /* JADX WARN: Code duplicated, block: B:157:0x029c  */
    /* JADX WARN: Code duplicated, block: B:158:0x02a4  */
    /* JADX WARN: Code duplicated, block: B:160:0x02ac  */
    /* JADX WARN: Code duplicated, block: B:162:0x02b4  */
    /* JADX WARN: Code duplicated, block: B:163:0x02b9  */
    /* JADX WARN: Code duplicated, block: B:165:0x02c2  */
    /* JADX WARN: Code duplicated, block: B:167:0x02ca  */
    /* JADX WARN: Code duplicated, block: B:168:0x02ce  */
    /* JADX WARN: Code duplicated, block: B:170:0x02d6  */
    /* JADX WARN: Code duplicated, block: B:172:0x02e6  */
    /* JADX WARN: Code duplicated, block: B:173:0x02ff  */
    /* JADX WARN: Code duplicated, block: B:176:0x0310  */
    /* JADX WARN: Code duplicated, block: B:179:0x0319  */
    /* JADX WARN: Code duplicated, block: B:180:0x031b  */
    /* JADX WARN: Code duplicated, block: B:183:0x0324  */
    /* JADX WARN: Code duplicated, block: B:184:0x0326  */
    /* JADX WARN: Code duplicated, block: B:187:0x032f  */
    /* JADX WARN: Code duplicated, block: B:191:0x0339  */
    /* JADX WARN: Code duplicated, block: B:192:0x033e  */
    /* JADX WARN: Code duplicated, block: B:193:0x0343  */
    /* JADX WARN: Code duplicated, block: B:195:0x0356  */
    /* JADX WARN: Code duplicated, block: B:216:0x03ac  */
    /* JADX WARN: Code duplicated, block: B:235:0x0333 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:36:0x009a  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Instruction removed from duplicated block: B:172:0x02e6, please report this as an issue */
    @Override // r6.b
    public final r6.d b(int i10, boolean z10, byte[] bArr) throws r6.f {
        int i11;
        e eVarD;
        String strTrim;
        String string;
        Matcher matcher;
        String strGroup;
        byte b10;
        int i12;
        boolean z11;
        h hVar = this;
        x xVar = hVar.f459b;
        xVar.y(i10, bArr);
        ArrayList arrayList = new ArrayList();
        try {
            i.c(xVar);
            while (!TextUtils.isEmpty(xVar.e())) {
            }
            ArrayList arrayList2 = new ArrayList();
            while (true) {
                int i13 = 0;
                int i14 = -1;
                byte b11 = -1;
                int i15 = 0;
                while (true) {
                    i11 = 1;
                    if (b11 != -1) {
                        break;
                    }
                    i15 = xVar.f21582b;
                    String strE = xVar.e();
                    if (strE == null) {
                        b11 = 0;
                    } else if ("STYLE".equals(strE)) {
                        b11 = 2;
                    } else {
                        b11 = strE.startsWith("NOTE") ? (byte) 1 : (byte) 3;
                    }
                }
                xVar.A(i15);
                if (b11 == 0) {
                    return new k(arrayList2);
                }
                if (b11 == 1) {
                    while (!TextUtils.isEmpty(xVar.e())) {
                    }
                } else {
                    if (b11 == 2) {
                        if (!arrayList2.isEmpty()) {
                            throw new r6.f("A style block was found after the first cue.");
                        }
                        xVar.e();
                        c cVar = hVar.f460c;
                        x xVar2 = cVar.f415a;
                        StringBuilder sb2 = cVar.f416b;
                        sb2.setLength(0);
                        int i16 = xVar.f21582b;
                        while (!TextUtils.isEmpty(xVar.e())) {
                        }
                        xVar2.y(xVar.f21582b, xVar.f21581a);
                        xVar2.A(i16);
                        ArrayList arrayList3 = new ArrayList();
                        while (true) {
                            c.c(xVar2);
                            if (xVar2.a() >= 5 && "::cue".equals(xVar2.o(5, p9.c.f30913c))) {
                                int i17 = xVar2.f21582b;
                                String strB = c.b(xVar2, sb2);
                                if (strB == null) {
                                    strTrim = null;
                                } else if ("{".equals(strB)) {
                                    xVar2.A(i17);
                                    strTrim = "";
                                } else {
                                    if ("(".equals(strB)) {
                                        int i18 = xVar2.f21582b;
                                        int i19 = xVar2.f21583c;
                                        boolean z12 = false;
                                        while (i18 < i19 && !z12) {
                                            int i20 = i18 + 1;
                                            z12 = ((char) xVar2.f21581a[i18]) == ')';
                                            i18 = i20;
                                        }
                                        strTrim = xVar2.o((i18 - 1) - xVar2.f21582b, p9.c.f30913c).trim();
                                    } else {
                                        strTrim = null;
                                    }
                                    if (!")".equals(c.b(xVar2, sb2))) {
                                        strTrim = null;
                                    }
                                }
                            } else {
                                strTrim = null;
                            }
                            if (strTrim == null || !"{".equals(c.b(xVar2, sb2))) {
                                break;
                            }
                            d dVar = new d();
                            if (!"".equals(strTrim)) {
                                int iIndexOf = strTrim.indexOf(91);
                                if (iIndexOf != i14) {
                                    Matcher matcher2 = c.f413c.matcher(strTrim.substring(iIndexOf));
                                    if (matcher2.matches()) {
                                        String strGroup2 = matcher2.group(i11);
                                        strGroup2.getClass();
                                        dVar.f420d = strGroup2;
                                    }
                                    strTrim = strTrim.substring(i13, iIndexOf);
                                }
                                int i21 = j0.f21513a;
                                String[] strArrSplit = strTrim.split("\\.", i14);
                                String str = strArrSplit[i13];
                                int iIndexOf2 = str.indexOf(35);
                                if (iIndexOf2 != i14) {
                                    dVar.f418b = str.substring(i13, iIndexOf2);
                                    dVar.f417a = str.substring(iIndexOf2 + 1);
                                } else {
                                    dVar.f418b = str;
                                }
                                if (strArrSplit.length > i11) {
                                    int length = strArrSplit.length;
                                    d7.a.b(length <= strArrSplit.length);
                                    dVar.f419c = new HashSet(Arrays.asList((String[]) Arrays.copyOfRange(strArrSplit, i11, length)));
                                }
                            }
                            boolean z13 = false;
                            String strB2 = null;
                            while (!z13) {
                                int i22 = xVar2.f21582b;
                                strB2 = c.b(xVar2, sb2);
                                boolean z14 = strB2 == null || "}".equals(strB2);
                                if (!z14) {
                                    xVar2.A(i22);
                                    c.c(xVar2);
                                    String strA = c.a(xVar2, sb2);
                                    if (!"".equals(strA) && ":".equals(c.b(xVar2, sb2))) {
                                        c.c(xVar2);
                                        StringBuilder sb3 = new StringBuilder();
                                        boolean z15 = false;
                                        while (true) {
                                            if (z15) {
                                                string = sb3.toString();
                                                break;
                                            }
                                            int i23 = xVar2.f21582b;
                                            boolean z16 = z15;
                                            String strB3 = c.b(xVar2, sb2);
                                            if (strB3 == null) {
                                                string = null;
                                                break;
                                            }
                                            if ("}".equals(strB3) || w.aG.equals(strB3)) {
                                                xVar2.A(i23);
                                                z15 = true;
                                            } else {
                                                sb3.append(strB3);
                                                z15 = z16;
                                            }
                                        }
                                        if (string != null && !"".equals(string)) {
                                            int i24 = xVar2.f21582b;
                                            String strB4 = c.b(xVar2, sb2);
                                            if (w.aG.equals(strB4)) {
                                                if ("color".equals(strA)) {
                                                    dVar.f422f = d7.d.a(string, true);
                                                    dVar.f423g = true;
                                                } else if ("background-color".equals(strA)) {
                                                    dVar.f424h = d7.d.a(string, true);
                                                    dVar.f425i = true;
                                                } else if ("ruby-position".equals(strA)) {
                                                    if ("over".equals(string)) {
                                                        dVar.f431p = 1;
                                                    } else if ("under".equals(string)) {
                                                        dVar.f431p = 2;
                                                    }
                                                } else if ("text-combine-upright".equals(strA)) {
                                                    if ("all".equals(string)) {
                                                        z11 = true;
                                                    } else {
                                                        z11 = true;
                                                    }
                                                    dVar.f432q = z11;
                                                } else if ("text-decoration".equals(strA)) {
                                                    if ("underline".equals(string)) {
                                                        dVar.f426k = 1;
                                                    }
                                                } else if ("font-family".equals(strA)) {
                                                    dVar.f421e = cd.f.u(string);
                                                } else if ("font-weight".equals(strA)) {
                                                    if ("bold".equals(string)) {
                                                        dVar.f427l = 1;
                                                    }
                                                } else if ("font-style".equals(strA)) {
                                                    if ("italic".equals(string)) {
                                                        dVar.f428m = 1;
                                                    }
                                                } else if ("font-size".equals(strA)) {
                                                    matcher = c.f414d.matcher(cd.f.u(string));
                                                    if (matcher.matches()) {
                                                        strGroup = matcher.group(2);
                                                        strGroup.getClass();
                                                        switch (strGroup.hashCode()) {
                                                            case 37:
                                                                if (!strGroup.equals("%")) {
                                                                    b10 = 0;
                                                                }
                                                                switch (b10) {
                                                                    case 0:
                                                                        i12 = 1;
                                                                        dVar.f429n = 3;
                                                                        break;
                                                                    case 1:
                                                                        i12 = 1;
                                                                        dVar.f429n = 2;
                                                                        break;
                                                                    case 2:
                                                                        i12 = 1;
                                                                        dVar.f429n = 1;
                                                                        break;
                                                                    default:
                                                                        throw new IllegalStateException();
                                                                }
                                                                String strGroup3 = matcher.group(i12);
                                                                strGroup3.getClass();
                                                                dVar.f430o = Float.parseFloat(strGroup3);
                                                                break;
                                                            case 3240:
                                                                if (!strGroup.equals("em")) {
                                                                    b10 = 1;
                                                                }
                                                                switch (b10) {
                                                                    case 0:
                                                                        i12 = 1;
                                                                        dVar.f429n = 3;
                                                                        break;
                                                                    case 1:
                                                                        i12 = 1;
                                                                        dVar.f429n = 2;
                                                                        break;
                                                                    case 2:
                                                                        i12 = 1;
                                                                        dVar.f429n = 1;
                                                                        break;
                                                                    default:
                                                                        throw new IllegalStateException();
                                                                }
                                                                String strGroup4 = matcher.group(i12);
                                                                strGroup4.getClass();
                                                                dVar.f430o = Float.parseFloat(strGroup4);
                                                                break;
                                                            case 3592:
                                                                if (!strGroup.equals("px")) {
                                                                    b10 = 2;
                                                                }
                                                                switch (b10) {
                                                                    case 0:
                                                                        i12 = 1;
                                                                        dVar.f429n = 3;
                                                                        break;
                                                                    case 1:
                                                                        i12 = 1;
                                                                        dVar.f429n = 2;
                                                                        break;
                                                                    case 2:
                                                                        i12 = 1;
                                                                        dVar.f429n = 1;
                                                                        break;
                                                                    default:
                                                                        throw new IllegalStateException();
                                                                }
                                                                String strGroup5 = matcher.group(i12);
                                                                strGroup5.getClass();
                                                                dVar.f430o = Float.parseFloat(strGroup5);
                                                                break;
                                                        }
                                                        b10 = -1;
                                                        switch (b10) {
                                                            case 0:
                                                                i12 = 1;
                                                                dVar.f429n = 3;
                                                                break;
                                                            case 1:
                                                                i12 = 1;
                                                                dVar.f429n = 2;
                                                                break;
                                                            case 2:
                                                                i12 = 1;
                                                                dVar.f429n = 1;
                                                                break;
                                                            default:
                                                                throw new IllegalStateException();
                                                        }
                                                        String strGroup6 = matcher.group(i12);
                                                        strGroup6.getClass();
                                                        dVar.f430o = Float.parseFloat(strGroup6);
                                                    } else {
                                                        p.f("WebvttCssParser", "Invalid font-size: '" + string + "'.");
                                                    }
                                                }
                                            } else if ("}".equals(strB4)) {
                                                xVar2.A(i24);
                                                if ("color".equals(strA)) {
                                                    dVar.f422f = d7.d.a(string, true);
                                                    dVar.f423g = true;
                                                } else if ("background-color".equals(strA)) {
                                                    dVar.f424h = d7.d.a(string, true);
                                                    dVar.f425i = true;
                                                } else if ("ruby-position".equals(strA)) {
                                                    if ("over".equals(string)) {
                                                        dVar.f431p = 1;
                                                    } else if ("under".equals(string)) {
                                                        dVar.f431p = 2;
                                                    }
                                                } else if ("text-combine-upright".equals(strA)) {
                                                    if ("all".equals(string) || string.startsWith("digits")) {
                                                        z11 = true;
                                                    } else {
                                                        z11 = false;
                                                    }
                                                    dVar.f432q = z11;
                                                } else if ("text-decoration".equals(strA)) {
                                                    if ("underline".equals(string)) {
                                                        dVar.f426k = 1;
                                                    }
                                                } else if ("font-family".equals(strA)) {
                                                    dVar.f421e = cd.f.u(string);
                                                } else if ("font-weight".equals(strA)) {
                                                    if ("bold".equals(string)) {
                                                        dVar.f427l = 1;
                                                    }
                                                } else if ("font-style".equals(strA)) {
                                                    if ("italic".equals(string)) {
                                                        dVar.f428m = 1;
                                                    }
                                                } else if ("font-size".equals(strA)) {
                                                    matcher = c.f414d.matcher(cd.f.u(string));
                                                    if (matcher.matches()) {
                                                        p.f("WebvttCssParser", "Invalid font-size: '" + string + "'.");
                                                    } else {
                                                        strGroup = matcher.group(2);
                                                        strGroup.getClass();
                                                        switch (strGroup.hashCode()) {
                                                            case 37:
                                                                if (!strGroup.equals("%")) {
                                                                    b10 = 0;
                                                                }
                                                                switch (b10) {
                                                                    case 0:
                                                                        i12 = 1;
                                                                        dVar.f429n = 3;
                                                                        break;
                                                                    case 1:
                                                                        i12 = 1;
                                                                        dVar.f429n = 2;
                                                                        break;
                                                                    case 2:
                                                                        i12 = 1;
                                                                        dVar.f429n = 1;
                                                                        break;
                                                                    default:
                                                                        throw new IllegalStateException();
                                                                }
                                                                String strGroup7 = matcher.group(i12);
                                                                strGroup7.getClass();
                                                                dVar.f430o = Float.parseFloat(strGroup7);
                                                                break;
                                                            case 3240:
                                                                if (!strGroup.equals("em")) {
                                                                    b10 = 1;
                                                                }
                                                                switch (b10) {
                                                                    case 0:
                                                                        i12 = 1;
                                                                        dVar.f429n = 3;
                                                                        break;
                                                                    case 1:
                                                                        i12 = 1;
                                                                        dVar.f429n = 2;
                                                                        break;
                                                                    case 2:
                                                                        i12 = 1;
                                                                        dVar.f429n = 1;
                                                                        break;
                                                                    default:
                                                                        throw new IllegalStateException();
                                                                }
                                                                String strGroup8 = matcher.group(i12);
                                                                strGroup8.getClass();
                                                                dVar.f430o = Float.parseFloat(strGroup8);
                                                                break;
                                                            case 3592:
                                                                if (!strGroup.equals("px")) {
                                                                    b10 = 2;
                                                                }
                                                                switch (b10) {
                                                                    case 0:
                                                                        i12 = 1;
                                                                        dVar.f429n = 3;
                                                                        break;
                                                                    case 1:
                                                                        i12 = 1;
                                                                        dVar.f429n = 2;
                                                                        break;
                                                                    case 2:
                                                                        i12 = 1;
                                                                        dVar.f429n = 1;
                                                                        break;
                                                                    default:
                                                                        throw new IllegalStateException();
                                                                }
                                                                String strGroup9 = matcher.group(i12);
                                                                strGroup9.getClass();
                                                                dVar.f430o = Float.parseFloat(strGroup9);
                                                                break;
                                                        }
                                                        b10 = -1;
                                                        switch (b10) {
                                                            case 0:
                                                                i12 = 1;
                                                                dVar.f429n = 3;
                                                                break;
                                                            case 1:
                                                                i12 = 1;
                                                                dVar.f429n = 2;
                                                                break;
                                                            case 2:
                                                                i12 = 1;
                                                                dVar.f429n = 1;
                                                                break;
                                                            default:
                                                                throw new IllegalStateException();
                                                        }
                                                        String strGroup10 = matcher.group(i12);
                                                        strGroup10.getClass();
                                                        dVar.f430o = Float.parseFloat(strGroup10);
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                                z13 = z14;
                            }
                            if ("}".equals(strB2)) {
                                arrayList3.add(dVar);
                            }
                            i13 = 0;
                            i14 = -1;
                            i11 = 1;
                        }
                        arrayList.addAll(arrayList3);
                    } else if (b11 == 3) {
                        Pattern pattern = g.f436a;
                        String strE2 = xVar.e();
                        if (strE2 == null) {
                            eVarD = null;
                        } else {
                            Pattern pattern2 = g.f436a;
                            Matcher matcher3 = pattern2.matcher(strE2);
                            if (matcher3.matches()) {
                                eVarD = g.d(null, matcher3, xVar, arrayList);
                            } else {
                                String strE3 = xVar.e();
                                if (strE3 == null) {
                                    eVarD = null;
                                } else {
                                    Matcher matcher4 = pattern2.matcher(strE3);
                                    if (matcher4.matches()) {
                                        eVarD = g.d(strE2.trim(), matcher4, xVar, arrayList);
                                    } else {
                                        eVarD = null;
                                    }
                                }
                            }
                        }
                        if (eVarD != null) {
                            arrayList2.add(eVarD);
                        }
                    }
                    hVar = this;
                }
            }
        } catch (c1 e10) {
            throw new r6.f(e10);
        }
    }
}
