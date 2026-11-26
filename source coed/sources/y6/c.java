package y6;

import android.text.Layout;
import android.text.TextUtils;
import androidx.appcompat.widget.y;
import com.huawei.openalliance.ad.constant.av;
import com.huawei.openalliance.ad.ppskit.constant.di;
import com.huawei.openalliance.ad.ppskit.db.bean.TemplateStyleRecord;
import d7.j0;
import d7.p;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import org.xmlpull.v1.XmlPullParserFactory;
import q9.n0;
import q9.q0;
import q9.r0;
import q9.s0;
import q9.t0;
import q9.v;
import q9.w;

/* JADX INFO: loaded from: classes.dex */
public final class c extends r6.b {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Pattern f37089c = Pattern.compile("^([0-9][0-9]+):([0-9][0-9]):([0-9][0-9])(?:(\\.[0-9]+)|:([0-9][0-9])(?:\\.([0-9]+))?)?$");

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Pattern f37090d = Pattern.compile("^([0-9]+(?:\\.[0-9]+)?)(h|m|s|ms|f|t)$");

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Pattern f37091e = Pattern.compile("^(([0-9]*.)?[0-9]+)(px|em|%)$");

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final Pattern f37092f = Pattern.compile("^([-+]?\\d+\\.?\\d*?)%$");

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final Pattern f37093g = Pattern.compile("^(\\d+\\.?\\d*?)% (\\d+\\.?\\d*?)%$");

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final Pattern f37094h = Pattern.compile("^(\\d+\\.?\\d*?)px (\\d+\\.?\\d*?)px$");

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final Pattern f37095i = Pattern.compile("^(\\d+) (\\d+)$");
    public static final b j = new b(1, 30.0f, 1);

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final a f37096k = new a(15);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final XmlPullParserFactory f37097b;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f37098a;

        public a(int i10) {
            this.f37098a = i10;
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final float f37099a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f37100b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f37101c;

        public b(int i10, float f10, int i11) {
            this.f37099a = f10;
            this.f37100b = i10;
            this.f37101c = i11;
        }
    }

    /* JADX INFO: renamed from: y6.c$c, reason: collision with other inner class name */
    public static final class C0395c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f37102a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f37103b;

        public C0395c(int i10, int i11) {
            this.f37102a = i10;
            this.f37103b = i11;
        }
    }

    public c() {
        super("TtmlDecoder");
        try {
            XmlPullParserFactory xmlPullParserFactoryNewInstance = XmlPullParserFactory.newInstance();
            this.f37097b = xmlPullParserFactoryNewInstance;
            xmlPullParserFactoryNewInstance.setNamespaceAware(true);
        } catch (XmlPullParserException e10) {
            throw new RuntimeException("Couldn't create XmlPullParserFactory instance", e10);
        }
    }

    public static f c(f fVar) {
        return fVar == null ? new f() : fVar;
    }

    public static boolean d(String str) {
        return str.equals("tt") || str.equals("head") || str.equals(di.aq) || str.equals("div") || str.equals("p") || str.equals("span") || str.equals("br") || str.equals(TemplateStyleRecord.STYLE) || str.equals("styling") || str.equals("layout") || str.equals("region") || str.equals("metadata") || str.equals("image") || str.equals("data") || str.equals("information");
    }

    public static a e(XmlPullParser xmlPullParser, a aVar) throws r6.f {
        String attributeValue = xmlPullParser.getAttributeValue("http://www.w3.org/ns/ttml#parameter", "cellResolution");
        if (attributeValue == null) {
            return aVar;
        }
        Matcher matcher = f37095i.matcher(attributeValue);
        if (!matcher.matches()) {
            p.f("TtmlDecoder", "Ignoring malformed cell resolution: ".concat(attributeValue));
            return aVar;
        }
        try {
            String strGroup = matcher.group(1);
            strGroup.getClass();
            int i10 = Integer.parseInt(strGroup);
            String strGroup2 = matcher.group(2);
            strGroup2.getClass();
            int i11 = Integer.parseInt(strGroup2);
            if (i10 != 0 && i11 != 0) {
                return new a(i11);
            }
            throw new r6.f("Invalid cell resolution " + i10 + " " + i11);
        } catch (NumberFormatException unused) {
            p.f("TtmlDecoder", "Ignoring malformed cell resolution: ".concat(attributeValue));
            return aVar;
        }
    }

    public static void f(String str, f fVar) throws r6.f {
        Matcher matcher;
        int i10 = j0.f21513a;
        String[] strArrSplit = str.split("\\s+", -1);
        int length = strArrSplit.length;
        Pattern pattern = f37091e;
        if (length == 1) {
            matcher = pattern.matcher(str);
        } else {
            if (strArrSplit.length != 2) {
                throw new r6.f(a0.g.c(new StringBuilder("Invalid number of entries for fontSize: "), strArrSplit.length, "."));
            }
            matcher = pattern.matcher(strArrSplit[1]);
            p.f("TtmlDecoder", "Multiple values in fontSize attribute. Picking the second value for vertical font size and ignoring the first.");
        }
        if (!matcher.matches()) {
            throw new r6.f(a0.a.b("Invalid expression for fontSize: '", str, "'."));
        }
        String strGroup = matcher.group(3);
        strGroup.getClass();
        switch (strGroup) {
            case "%":
                fVar.j = 3;
                break;
            case "em":
                fVar.j = 2;
                break;
            case "px":
                fVar.j = 1;
                break;
            default:
                throw new r6.f(a0.a.b("Invalid unit for fontSize: '", strGroup, "'."));
        }
        String strGroup2 = matcher.group(1);
        strGroup2.getClass();
        fVar.f37134k = Float.parseFloat(strGroup2);
    }

    public static b g(XmlPullParser xmlPullParser) throws r6.f {
        float f10;
        String attributeValue = xmlPullParser.getAttributeValue("http://www.w3.org/ns/ttml#parameter", "frameRate");
        int i10 = attributeValue != null ? Integer.parseInt(attributeValue) : 30;
        String attributeValue2 = xmlPullParser.getAttributeValue("http://www.w3.org/ns/ttml#parameter", "frameRateMultiplier");
        if (attributeValue2 != null) {
            int i11 = j0.f21513a;
            String[] strArrSplit = attributeValue2.split(" ", -1);
            if (strArrSplit.length != 2) {
                throw new r6.f("frameRateMultiplier doesn't have 2 parts");
            }
            f10 = Integer.parseInt(strArrSplit[0]) / Integer.parseInt(strArrSplit[1]);
        } else {
            f10 = 1.0f;
        }
        b bVar = j;
        int i12 = bVar.f37100b;
        String attributeValue3 = xmlPullParser.getAttributeValue("http://www.w3.org/ns/ttml#parameter", "subFrameRate");
        if (attributeValue3 != null) {
            i12 = Integer.parseInt(attributeValue3);
        }
        int i13 = bVar.f37101c;
        String attributeValue4 = xmlPullParser.getAttributeValue("http://www.w3.org/ns/ttml#parameter", "tickRate");
        if (attributeValue4 != null) {
            i13 = Integer.parseInt(attributeValue4);
        }
        return new b(i12, i10 * f10, i13);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:107:0x0133 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:111:0x00fd A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:41:0x00ed  */
    /* JADX WARN: Code duplicated, block: B:47:0x0122  */
    /* JADX WARN: Code duplicated, block: B:49:0x0128 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:50:0x012a  */
    /* JADX WARN: Code duplicated, block: B:55:0x015d  */
    /* JADX WARN: Code duplicated, block: B:57:0x016c  */
    /* JADX WARN: Code duplicated, block: B:60:0x0175  */
    /* JADX WARN: Code duplicated, block: B:61:0x017c  */
    /* JADX WARN: Code duplicated, block: B:62:0x0187  */
    /* JADX WARN: Code duplicated, block: B:65:0x019b  */
    /* JADX WARN: Code duplicated, block: B:67:0x01a9  */
    /* JADX WARN: Code duplicated, block: B:68:0x01ab  */
    /* JADX WARN: Code duplicated, block: B:71:0x01b4  */
    /* JADX WARN: Code duplicated, block: B:72:0x01b6  */
    /* JADX WARN: Code duplicated, block: B:75:0x01bf  */
    /* JADX WARN: Code duplicated, block: B:76:0x01c1  */
    /* JADX WARN: Code duplicated, block: B:79:0x01ca  */
    /* JADX WARN: Code duplicated, block: B:82:0x01cf  */
    /* JADX WARN: Code duplicated, block: B:83:0x01d2  */
    /* JADX WARN: Code duplicated, block: B:84:0x01d5  */
    /* JADX WARN: Code duplicated, block: B:87:0x01ed  */
    /* JADX WARN: Code duplicated, block: B:88:0x01fa  */
    public static void h(XmlPullParser xmlPullParser, HashMap map, a aVar, C0395c c0395c, HashMap map2, HashMap map3) throws XmlPullParserException, IOException {
        String strC;
        float f10;
        float f11;
        String strC2;
        Matcher matcher;
        Matcher matcher2;
        float f12;
        float f13;
        String strC3;
        float f14;
        int i10;
        String strC4;
        int i11;
        e eVar;
        String strU;
        String strU2;
        String[] strArrSplit;
        do {
            xmlPullParser.next();
            if (d7.c.e(xmlPullParser, TemplateStyleRecord.STYLE)) {
                String strC5 = d7.c.c(xmlPullParser, TemplateStyleRecord.STYLE);
                f fVarJ = j(xmlPullParser, new f());
                if (strC5 != null) {
                    String strTrim = strC5.trim();
                    if (strTrim.isEmpty()) {
                        strArrSplit = new String[0];
                    } else {
                        int i12 = j0.f21513a;
                        strArrSplit = strTrim.split("\\s+", -1);
                    }
                    for (String str : strArrSplit) {
                        fVarJ.a((f) map.get(str));
                    }
                }
                String str2 = fVarJ.f37135l;
                if (str2 != null) {
                    map.put(str2, fVarJ);
                }
            } else if (d7.c.e(xmlPullParser, "region")) {
                String strC6 = d7.c.c(xmlPullParser, "id");
                if (strC6 != null) {
                    String strC7 = d7.c.c(xmlPullParser, "origin");
                    if (strC7 != null) {
                        Pattern pattern = f37093g;
                        Matcher matcher3 = pattern.matcher(strC7);
                        Pattern pattern2 = f37094h;
                        Matcher matcher4 = pattern2.matcher(strC7);
                        if (matcher3.matches()) {
                            try {
                                String strGroup = matcher3.group(1);
                                strGroup.getClass();
                                f10 = Float.parseFloat(strGroup) / 100.0f;
                                String strGroup2 = matcher3.group(2);
                                strGroup2.getClass();
                                f11 = Float.parseFloat(strGroup2) / 100.0f;
                                strC2 = d7.c.c(xmlPullParser, "extent");
                                if (strC2 != null) {
                                    matcher = pattern.matcher(strC2);
                                    matcher2 = pattern2.matcher(strC2);
                                    if (matcher.matches()) {
                                        try {
                                            String strGroup3 = matcher.group(1);
                                            strGroup3.getClass();
                                            f12 = Float.parseFloat(strGroup3) / 100.0f;
                                            String strGroup4 = matcher.group(2);
                                            strGroup4.getClass();
                                            f13 = Float.parseFloat(strGroup4) / 100.0f;
                                        } catch (NumberFormatException unused) {
                                            p.f("TtmlDecoder", "Ignoring region with malformed extent: ".concat(strC7));
                                            eVar = null;
                                        }
                                    } else if (matcher2.matches()) {
                                        p.f("TtmlDecoder", "Ignoring region with unsupported extent: ".concat(strC7));
                                    } else if (c0395c == null) {
                                        p.f("TtmlDecoder", "Ignoring region with missing tts:extent: ".concat(strC7));
                                    } else {
                                        try {
                                            String strGroup5 = matcher2.group(1);
                                            strGroup5.getClass();
                                            int i13 = Integer.parseInt(strGroup5);
                                            String strGroup6 = matcher2.group(2);
                                            strGroup6.getClass();
                                            int i14 = Integer.parseInt(strGroup6);
                                            f12 = i13 / c0395c.f37102a;
                                            f13 = i14 / c0395c.f37103b;
                                        } catch (NumberFormatException unused2) {
                                            p.f("TtmlDecoder", "Ignoring region with malformed extent: ".concat(strC7));
                                            eVar = null;
                                        }
                                    }
                                    float f15 = f12;
                                    strC3 = d7.c.c(xmlPullParser, "displayAlign");
                                    if (strC3 != null) {
                                        strU2 = cd.f.u(strC3);
                                        strU2.getClass();
                                        if (!strU2.equals("center")) {
                                            f14 = f11 + (f13 / 2.0f);
                                            i10 = 1;
                                        } else if (strU2.equals("after")) {
                                            f14 = f11 + f13;
                                            i10 = 2;
                                        } else {
                                            f14 = f11;
                                            i10 = 0;
                                        }
                                    } else {
                                        f14 = f11;
                                        i10 = 0;
                                    }
                                    float f16 = 1.0f / aVar.f37098a;
                                    strC4 = d7.c.c(xmlPullParser, "writingMode");
                                    if (strC4 != null) {
                                        strU = cd.f.u(strC4);
                                        strU.getClass();
                                        switch (strU) {
                                            case "tb":
                                            case "tblr":
                                                i11 = 2;
                                                break;
                                            case "tbrl":
                                                i11 = 1;
                                                break;
                                            default:
                                                i11 = Integer.MIN_VALUE;
                                                break;
                                        }
                                    } else {
                                        i11 = Integer.MIN_VALUE;
                                    }
                                    eVar = new e(strC6, f10, f14, 0, i10, f15, f13, 1, f16, i11);
                                } else {
                                    p.f("TtmlDecoder", "Ignoring region without an extent");
                                }
                            } catch (NumberFormatException unused3) {
                                p.f("TtmlDecoder", "Ignoring region with malformed origin: ".concat(strC7));
                            }
                        } else if (!matcher4.matches()) {
                            p.f("TtmlDecoder", "Ignoring region with unsupported origin: ".concat(strC7));
                        } else if (c0395c == null) {
                            p.f("TtmlDecoder", "Ignoring region with missing tts:extent: ".concat(strC7));
                        } else {
                            try {
                                String strGroup7 = matcher4.group(1);
                                strGroup7.getClass();
                                int i15 = Integer.parseInt(strGroup7);
                                String strGroup8 = matcher4.group(2);
                                strGroup8.getClass();
                                int i16 = Integer.parseInt(strGroup8);
                                float f17 = i15 / c0395c.f37102a;
                                f11 = i16 / c0395c.f37103b;
                                f10 = f17;
                                strC2 = d7.c.c(xmlPullParser, "extent");
                                if (strC2 != null) {
                                    matcher = pattern.matcher(strC2);
                                    matcher2 = pattern2.matcher(strC2);
                                    if (matcher.matches()) {
                                        String strGroup9 = matcher.group(1);
                                        strGroup9.getClass();
                                        f12 = Float.parseFloat(strGroup9) / 100.0f;
                                        String strGroup10 = matcher.group(2);
                                        strGroup10.getClass();
                                        f13 = Float.parseFloat(strGroup10) / 100.0f;
                                    } else if (matcher2.matches()) {
                                        p.f("TtmlDecoder", "Ignoring region with unsupported extent: ".concat(strC7));
                                    } else if (c0395c == null) {
                                        p.f("TtmlDecoder", "Ignoring region with missing tts:extent: ".concat(strC7));
                                    } else {
                                        String strGroup11 = matcher2.group(1);
                                        strGroup11.getClass();
                                        int i17 = Integer.parseInt(strGroup11);
                                        String strGroup12 = matcher2.group(2);
                                        strGroup12.getClass();
                                        int i18 = Integer.parseInt(strGroup12);
                                        f12 = i17 / c0395c.f37102a;
                                        f13 = i18 / c0395c.f37103b;
                                    }
                                    float f18 = f12;
                                    strC3 = d7.c.c(xmlPullParser, "displayAlign");
                                    if (strC3 != null) {
                                        strU2 = cd.f.u(strC3);
                                        strU2.getClass();
                                        if (!strU2.equals("center")) {
                                            f14 = f11 + (f13 / 2.0f);
                                            i10 = 1;
                                        } else if (strU2.equals("after")) {
                                            f14 = f11;
                                            i10 = 0;
                                        } else {
                                            f14 = f11 + f13;
                                            i10 = 2;
                                        }
                                    } else {
                                        f14 = f11;
                                        i10 = 0;
                                    }
                                    float f19 = 1.0f / aVar.f37098a;
                                    strC4 = d7.c.c(xmlPullParser, "writingMode");
                                    if (strC4 != null) {
                                        strU = cd.f.u(strC4);
                                        strU.getClass();
                                        switch (strU) {
                                            case 3694:
                                                if (!strU.equals("tb")) {
                                                }
                                                break;
                                            case 3553396:
                                                if (!strU.equals("tblr")) {
                                                }
                                                break;
                                            case 3553576:
                                                if (!strU.equals("tbrl")) {
                                                }
                                                break;
                                            default:
                                                break;
                                        }
                                        /*  JADX ERROR: Method code generation error
                                            java.lang.NullPointerException: Switch insn not found in header
                                            	at java.base/java.util.Objects.requireNonNull(Objects.java:259)
                                            	at jadx.core.codegen.RegionGen.makeSwitch(RegionGen.java:246)
                                            	at jadx.core.dex.regions.SwitchRegion.generate(SwitchRegion.java:90)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                                            	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:126)
                                            	at jadx.core.dex.regions.conditions.IfRegion.generate(IfRegion.java:90)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                                            	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:126)
                                            	at jadx.core.dex.regions.conditions.IfRegion.generate(IfRegion.java:90)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                                            	at jadx.core.codegen.RegionGen.makeTryCatch(RegionGen.java:320)
                                            	at jadx.core.dex.regions.TryCatchRegion.generate(TryCatchRegion.java:85)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                                            	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:140)
                                            	at jadx.core.codegen.RegionGen.connectElseIf(RegionGen.java:157)
                                            	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:136)
                                            	at jadx.core.codegen.RegionGen.connectElseIf(RegionGen.java:157)
                                            	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:136)
                                            	at jadx.core.dex.regions.conditions.IfRegion.generate(IfRegion.java:90)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                                            	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:126)
                                            	at jadx.core.dex.regions.conditions.IfRegion.generate(IfRegion.java:90)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                                            	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:126)
                                            	at jadx.core.dex.regions.conditions.IfRegion.generate(IfRegion.java:90)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                                            	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:126)
                                            	at jadx.core.codegen.RegionGen.connectElseIf(RegionGen.java:157)
                                            	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:136)
                                            	at jadx.core.dex.regions.conditions.IfRegion.generate(IfRegion.java:90)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                                            	at jadx.core.codegen.RegionGen.makeLoop(RegionGen.java:216)
                                            	at jadx.core.dex.regions.loops.LoopRegion.generate(LoopRegion.java:173)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.codegen.MethodGen.addRegionInsns(MethodGen.java:295)
                                            	at jadx.core.codegen.MethodGen.addInstructions(MethodGen.java:274)
                                            	at jadx.core.codegen.ClassGen.addMethodCode(ClassGen.java:420)
                                            	at jadx.core.codegen.ClassGen.addMethod(ClassGen.java:345)
                                            	at jadx.core.codegen.ClassGen.lambda$addInnerClsAndMethods$3(ClassGen.java:299)
                                            	at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.accept(ForEachOps.java:184)
                                            	at java.base/java.util.ArrayList.forEach(ArrayList.java:1596)
                                            	at java.base/java.util.stream.SortedOps$RefSortingSink.end(SortedOps.java:395)
                                            	at java.base/java.util.stream.Sink$ChainedReference.end(Sink.java:261)
                                            */
                                        /*
                                            Method dump skipped, instruction units count: 640
                                            To view this dump change 'Code comments level' option to 'DEBUG'
                                        */
                                        throw new UnsupportedOperationException("Method not decompiled: y6.c.h(org.xmlpull.v1.XmlPullParser, java.util.HashMap, y6.c$a, y6.c$c, java.util.HashMap, java.util.HashMap):void");
                                    }

                                    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
                                    /* JADX WARN: Code duplicated, block: B:6:0x003c  */
                                    public static d i(XmlPullParser xmlPullParser, d dVar, HashMap map, b bVar) throws r6.f {
                                        long j10;
                                        String[] strArrSplit;
                                        int attributeCount = xmlPullParser.getAttributeCount();
                                        String[] strArr = null;
                                        f fVarJ = j(xmlPullParser, null);
                                        String strSubstring = null;
                                        String str = "";
                                        long jK = -9223372036854775807L;
                                        long jK2 = -9223372036854775807L;
                                        long jK3 = -9223372036854775807L;
                                        for (int i10 = 0; i10 < attributeCount; i10++) {
                                            String attributeName = xmlPullParser.getAttributeName(i10);
                                            String attributeValue = xmlPullParser.getAttributeValue(i10);
                                            attributeName.getClass();
                                            switch (attributeName) {
                                                case "region":
                                                    if (map.containsKey(attributeValue)) {
                                                        str = attributeValue;
                                                        continue;
                                                    }
                                                    break;
                                                case "dur":
                                                    jK3 = k(attributeValue, bVar);
                                                    break;
                                                case "end":
                                                    jK2 = k(attributeValue, bVar);
                                                    break;
                                                case "begin":
                                                    jK = k(attributeValue, bVar);
                                                    break;
                                                case "style":
                                                    String strTrim = attributeValue.trim();
                                                    if (strTrim.isEmpty()) {
                                                        strArrSplit = new String[0];
                                                    } else {
                                                        int i11 = j0.f21513a;
                                                        strArrSplit = strTrim.split("\\s+", -1);
                                                    }
                                                    if (strArrSplit.length > 0) {
                                                        strArr = strArrSplit;
                                                        break;
                                                    }
                                                    break;
                                                case "backgroundImage":
                                                    if (attributeValue.startsWith("#")) {
                                                        strSubstring = attributeValue.substring(1);
                                                        break;
                                                    }
                                                    break;
                                            }
                                        }
                                        if (dVar != null) {
                                            long j11 = dVar.f37107d;
                                            if (j11 != -9223372036854775807L) {
                                                if (jK != -9223372036854775807L) {
                                                    jK += j11;
                                                }
                                                if (jK2 != -9223372036854775807L) {
                                                    jK2 += j11;
                                                }
                                            }
                                        }
                                        if (jK2 != -9223372036854775807L) {
                                            j10 = jK2;
                                        } else {
                                            if (jK3 != -9223372036854775807L) {
                                                jK2 = jK + jK3;
                                            } else if (dVar != null) {
                                                long j12 = dVar.f37108e;
                                                if (j12 != -9223372036854775807L) {
                                                    j10 = j12;
                                                }
                                            }
                                            j10 = jK2;
                                        }
                                        return new d(xmlPullParser.getName(), null, jK, j10, fVarJ, strArr, str, strSubstring, dVar);
                                    }

                                    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
                                    /* JADX WARN: Code duplicated, block: B:112:0x0189  */
                                    /* JADX WARN: Code duplicated, block: B:140:0x0202  */
                                    /* JADX WARN: Code duplicated, block: B:142:0x0216  */
                                    /* JADX WARN: Code duplicated, block: B:148:0x0224  */
                                    /* JADX WARN: Code duplicated, block: B:151:0x0232  */
                                    /* JADX WARN: Code duplicated, block: B:156:0x0251  */
                                    /* JADX WARN: Code duplicated, block: B:158:0x0262  */
                                    /* JADX WARN: Code duplicated, block: B:161:0x0268  */
                                    /* JADX WARN: Code duplicated, block: B:164:0x0272  */
                                    /* JADX WARN: Code duplicated, block: B:168:0x0288  */
                                    /* JADX WARN: Code duplicated, block: B:170:0x028d  */
                                    /* JADX WARN: Code duplicated, block: B:173:0x0293  */
                                    /* JADX WARN: Code duplicated, block: B:176:0x029d  */
                                    /* JADX WARN: Code duplicated, block: B:178:0x02a5  */
                                    /* JADX WARN: Code duplicated, block: B:179:0x02a7  */
                                    /* JADX WARN: Code duplicated, block: B:208:0x035b  */
                                    /* JADX WARN: Code duplicated, block: B:245:0x03fa  */
                                    /* JADX WARN: Code duplicated, block: B:270:0x0465  */
                                    /* JADX WARN: Code duplicated, block: B:6:0x001e  */
                                    /* JADX WARN: Code duplicated, block: B:72:0x0103  */
                                    public static f j(XmlPullParser xmlPullParser, f fVar) {
                                        byte b10;
                                        int i10;
                                        r0 r0VarB;
                                        r0 r0VarB2;
                                        r0 r0VarB3;
                                        String str;
                                        int iHashCode;
                                        String str2;
                                        int iHashCode2;
                                        int i11;
                                        y6.b bVar;
                                        String str3;
                                        int iHashCode3;
                                        int attributeCount = xmlPullParser.getAttributeCount();
                                        f fVarC = fVar;
                                        for (int i12 = 0; i12 < attributeCount; i12++) {
                                            String attributeValue = xmlPullParser.getAttributeValue(i12);
                                            String attributeName = xmlPullParser.getAttributeName(i12);
                                            attributeName.getClass();
                                            switch (attributeName) {
                                                case "fontStyle":
                                                    b10 = 0;
                                                    break;
                                                case "fontFamily":
                                                    b10 = 1;
                                                    break;
                                                case "textAlign":
                                                    b10 = 2;
                                                    break;
                                                case "textDecoration":
                                                    b10 = 3;
                                                    break;
                                                case "fontWeight":
                                                    b10 = 4;
                                                    break;
                                                case "id":
                                                    b10 = 5;
                                                    break;
                                                case "ruby":
                                                    b10 = 6;
                                                    break;
                                                case "color":
                                                    b10 = 7;
                                                    break;
                                                case "shear":
                                                    b10 = 8;
                                                    break;
                                                case "textCombine":
                                                    b10 = 9;
                                                    break;
                                                case "fontSize":
                                                    b10 = 10;
                                                    break;
                                                case "textEmphasis":
                                                    b10 = 11;
                                                    break;
                                                case "rubyPosition":
                                                    b10 = 12;
                                                    break;
                                                case "backgroundColor":
                                                    b10 = 13;
                                                    break;
                                                case "multiRowAlign":
                                                    b10 = 14;
                                                    break;
                                                default:
                                                    b10 = -1;
                                                    break;
                                            }
                                            Layout.Alignment alignment = null;
                                            switch (b10) {
                                                case 0:
                                                    fVarC = c(fVarC);
                                                    fVarC.f37133i = "italic".equalsIgnoreCase(attributeValue) ? 1 : 0;
                                                    break;
                                                case 1:
                                                    fVarC = c(fVarC);
                                                    fVarC.f37125a = attributeValue;
                                                    break;
                                                case 2:
                                                    fVarC = c(fVarC);
                                                    String strU = cd.f.u(attributeValue);
                                                    strU.getClass();
                                                    switch (strU) {
                                                        case "center":
                                                            alignment = Layout.Alignment.ALIGN_CENTER;
                                                            break;
                                                        case "end":
                                                        case "right":
                                                            alignment = Layout.Alignment.ALIGN_OPPOSITE;
                                                            break;
                                                        case "left":
                                                        case "start":
                                                            alignment = Layout.Alignment.ALIGN_NORMAL;
                                                            break;
                                                    }
                                                    fVarC.f37138o = alignment;
                                                    break;
                                                case 3:
                                                    String strU2 = cd.f.u(attributeValue);
                                                    strU2.getClass();
                                                    switch (strU2) {
                                                        case "nounderline":
                                                            fVarC = c(fVarC);
                                                            fVarC.f37131g = 0;
                                                            break;
                                                        case "underline":
                                                            fVarC = c(fVarC);
                                                            fVarC.f37131g = 1;
                                                            break;
                                                        case "nolinethrough":
                                                            fVarC = c(fVarC);
                                                            fVarC.f37130f = 0;
                                                            break;
                                                        case "linethrough":
                                                            fVarC = c(fVarC);
                                                            fVarC.f37130f = 1;
                                                            break;
                                                    }
                                                    break;
                                                case 4:
                                                    fVarC = c(fVarC);
                                                    fVarC.f37132h = "bold".equalsIgnoreCase(attributeValue) ? 1 : 0;
                                                    break;
                                                case 5:
                                                    if (TemplateStyleRecord.STYLE.equals(xmlPullParser.getName())) {
                                                        fVarC = c(fVarC);
                                                        fVarC.f37135l = attributeValue;
                                                    }
                                                    break;
                                                case 6:
                                                    String strU3 = cd.f.u(attributeValue);
                                                    strU3.getClass();
                                                    switch (strU3) {
                                                        case "baseContainer":
                                                        case "base":
                                                            fVarC = c(fVarC);
                                                            fVarC.f37136m = 2;
                                                            break;
                                                        case "container":
                                                            fVarC = c(fVarC);
                                                            fVarC.f37136m = 1;
                                                            break;
                                                        case "delimiter":
                                                            fVarC = c(fVarC);
                                                            fVarC.f37136m = 4;
                                                            break;
                                                        case "textContainer":
                                                        case "text":
                                                            fVarC = c(fVarC);
                                                            fVarC.f37136m = 3;
                                                            break;
                                                    }
                                                    break;
                                                case 7:
                                                    fVarC = c(fVarC);
                                                    try {
                                                        fVarC.f37126b = d7.d.a(attributeValue, false);
                                                        fVarC.f37127c = true;
                                                    } catch (IllegalArgumentException unused) {
                                                        a0.f.c("Failed parsing color value: ", attributeValue, "TtmlDecoder");
                                                    }
                                                    break;
                                                case 8:
                                                    f fVarC2 = c(fVarC);
                                                    Matcher matcher = f37092f.matcher(attributeValue);
                                                    float fMin = Float.MAX_VALUE;
                                                    if (matcher.matches()) {
                                                        try {
                                                            String strGroup = matcher.group(1);
                                                            strGroup.getClass();
                                                            fMin = Math.min(100.0f, Math.max(-100.0f, Float.parseFloat(strGroup)));
                                                        } catch (NumberFormatException e10) {
                                                            p.e(e10, "TtmlDecoder", "Failed to parse shear: " + attributeValue);
                                                        }
                                                    } else {
                                                        a0.f.c("Invalid value for shear: ", attributeValue, "TtmlDecoder");
                                                    }
                                                    fVarC2.f37142s = fMin;
                                                    fVarC = fVarC2;
                                                    break;
                                                case 9:
                                                    String strU4 = cd.f.u(attributeValue);
                                                    strU4.getClass();
                                                    if (strU4.equals("all")) {
                                                        fVarC = c(fVarC);
                                                        fVarC.f37140q = 1;
                                                    } else if (strU4.equals("none")) {
                                                        fVarC = c(fVarC);
                                                        fVarC.f37140q = 0;
                                                    }
                                                    break;
                                                case 10:
                                                    try {
                                                        fVarC = c(fVarC);
                                                        f(attributeValue, fVarC);
                                                    } catch (r6.f unused2) {
                                                        a0.f.c("Failed parsing fontSize value: ", attributeValue, "TtmlDecoder");
                                                    }
                                                    break;
                                                case 11:
                                                    fVarC = c(fVarC);
                                                    Pattern pattern = y6.b.f37081d;
                                                    if (attributeValue == null) {
                                                        bVar = null;
                                                    } else {
                                                        String strU5 = cd.f.u(attributeValue.trim());
                                                        if (strU5.isEmpty()) {
                                                            bVar = null;
                                                        } else {
                                                            String[] strArrSplit = TextUtils.split(strU5, y6.b.f37081d);
                                                            int length = strArrSplit.length;
                                                            v vVarH = length != 0 ? length != 1 ? v.H(strArrSplit.length, (Object[]) strArrSplit.clone()) : new t0(strArrSplit[0]) : n0.f31564i;
                                                            String str4 = (String) w.a(s0.b(y6.b.f37085h, vVarH), "outside");
                                                            int iHashCode4 = str4.hashCode();
                                                            if (iHashCode4 != -1392885889) {
                                                                if (iHashCode4 != -1106037339) {
                                                                    if (iHashCode4 == 92734940 && str4.equals("after")) {
                                                                        i10 = 2;
                                                                    }
                                                                } else if (str4.equals("outside")) {
                                                                    i10 = -2;
                                                                }
                                                                r0VarB = s0.b(y6.b.f37082e, vVarH);
                                                                if (r0VarB.isEmpty()) {
                                                                    r0VarB2 = s0.b(y6.b.f37084g, vVarH);
                                                                    r0VarB3 = s0.b(y6.b.f37083f, vVarH);
                                                                    if (r0VarB2.isEmpty() || !r0VarB3.isEmpty()) {
                                                                        str = (String) w.a(r0VarB2, "filled");
                                                                        iHashCode = str.hashCode();
                                                                        if (iHashCode != -1274499742) {
                                                                            int i13 = (iHashCode != 3417674 && str.equals(av.ai)) ? 2 : 1;
                                                                            str2 = (String) w.a(r0VarB3, "circle");
                                                                            iHashCode2 = str2.hashCode();
                                                                            if (iHashCode2 != -1360216880) {
                                                                                if (iHashCode2 != -905816648) {
                                                                                    if (iHashCode2 == 99657 && str2.equals("dot")) {
                                                                                        i11 = 2;
                                                                                    }
                                                                                } else if (str2.equals("sesame")) {
                                                                                    i11 = 3;
                                                                                }
                                                                                bVar = new y6.b(i11, i13, i10);
                                                                            } else {
                                                                                str2.equals("circle");
                                                                            }
                                                                            i11 = 1;
                                                                            bVar = new y6.b(i11, i13, i10);
                                                                        } else {
                                                                            str.equals("filled");
                                                                        }
                                                                        str2 = (String) w.a(r0VarB3, "circle");
                                                                        iHashCode2 = str2.hashCode();
                                                                        if (iHashCode2 != -1360216880) {
                                                                            if (iHashCode2 != -905816648) {
                                                                                if (iHashCode2 == 99657) {
                                                                                    i11 = 2;
                                                                                }
                                                                            } else if (str2.equals("sesame")) {
                                                                                i11 = 3;
                                                                            }
                                                                            bVar = new y6.b(i11, i13, i10);
                                                                        } else {
                                                                            str2.equals("circle");
                                                                        }
                                                                        i11 = 1;
                                                                        bVar = new y6.b(i11, i13, i10);
                                                                    } else {
                                                                        bVar = new y6.b(-1, 0, i10);
                                                                    }
                                                                } else {
                                                                    str3 = (String) new q0(r0VarB).next();
                                                                    iHashCode3 = str3.hashCode();
                                                                    if (iHashCode3 != 3005871) {
                                                                        int i14 = (iHashCode3 != 3387192 && str3.equals("none")) ? 0 : -1;
                                                                        bVar = new y6.b(i14, 0, i10);
                                                                    } else {
                                                                        str3.equals("auto");
                                                                    }
                                                                    bVar = new y6.b(i14, 0, i10);
                                                                }
                                                            } else {
                                                                str4.equals("before");
                                                            }
                                                            i10 = 1;
                                                            r0VarB = s0.b(y6.b.f37082e, vVarH);
                                                            if (r0VarB.isEmpty()) {
                                                                str3 = (String) new q0(r0VarB).next();
                                                                iHashCode3 = str3.hashCode();
                                                                if (iHashCode3 != 3005871) {
                                                                    if (iHashCode3 != 3387192) {
                                                                    }
                                                                    bVar = new y6.b(i14, 0, i10);
                                                                } else {
                                                                    str3.equals("auto");
                                                                }
                                                                bVar = new y6.b(i14, 0, i10);
                                                            } else {
                                                                r0VarB2 = s0.b(y6.b.f37084g, vVarH);
                                                                r0VarB3 = s0.b(y6.b.f37083f, vVarH);
                                                                if (r0VarB2.isEmpty()) {
                                                                    str = (String) w.a(r0VarB2, "filled");
                                                                    iHashCode = str.hashCode();
                                                                    if (iHashCode != -1274499742) {
                                                                        if (iHashCode != 3417674) {
                                                                        }
                                                                        str2 = (String) w.a(r0VarB3, "circle");
                                                                        iHashCode2 = str2.hashCode();
                                                                        if (iHashCode2 != -1360216880) {
                                                                            if (iHashCode2 != -905816648) {
                                                                                if (iHashCode2 == 99657) {
                                                                                    i11 = 2;
                                                                                }
                                                                            } else if (str2.equals("sesame")) {
                                                                                i11 = 3;
                                                                            }
                                                                            bVar = new y6.b(i11, i13, i10);
                                                                        } else {
                                                                            str2.equals("circle");
                                                                        }
                                                                        i11 = 1;
                                                                        bVar = new y6.b(i11, i13, i10);
                                                                    } else {
                                                                        str.equals("filled");
                                                                    }
                                                                    str2 = (String) w.a(r0VarB3, "circle");
                                                                    iHashCode2 = str2.hashCode();
                                                                    if (iHashCode2 != -1360216880) {
                                                                        if (iHashCode2 != -905816648) {
                                                                            if (iHashCode2 == 99657) {
                                                                                i11 = 2;
                                                                            }
                                                                        } else if (str2.equals("sesame")) {
                                                                            i11 = 3;
                                                                        }
                                                                        bVar = new y6.b(i11, i13, i10);
                                                                    } else {
                                                                        str2.equals("circle");
                                                                    }
                                                                    i11 = 1;
                                                                    bVar = new y6.b(i11, i13, i10);
                                                                } else {
                                                                    str = (String) w.a(r0VarB2, "filled");
                                                                    iHashCode = str.hashCode();
                                                                    if (iHashCode != -1274499742) {
                                                                        if (iHashCode != 3417674) {
                                                                        }
                                                                        str2 = (String) w.a(r0VarB3, "circle");
                                                                        iHashCode2 = str2.hashCode();
                                                                        if (iHashCode2 != -1360216880) {
                                                                            if (iHashCode2 != -905816648) {
                                                                                if (iHashCode2 == 99657) {
                                                                                    i11 = 2;
                                                                                }
                                                                            } else if (str2.equals("sesame")) {
                                                                                i11 = 3;
                                                                            }
                                                                            bVar = new y6.b(i11, i13, i10);
                                                                        } else {
                                                                            str2.equals("circle");
                                                                        }
                                                                        i11 = 1;
                                                                        bVar = new y6.b(i11, i13, i10);
                                                                    } else {
                                                                        str.equals("filled");
                                                                    }
                                                                    str2 = (String) w.a(r0VarB3, "circle");
                                                                    iHashCode2 = str2.hashCode();
                                                                    if (iHashCode2 != -1360216880) {
                                                                        if (iHashCode2 != -905816648) {
                                                                            if (iHashCode2 == 99657) {
                                                                                i11 = 2;
                                                                            }
                                                                        } else if (str2.equals("sesame")) {
                                                                            i11 = 3;
                                                                        }
                                                                        bVar = new y6.b(i11, i13, i10);
                                                                    } else {
                                                                        str2.equals("circle");
                                                                    }
                                                                    i11 = 1;
                                                                    bVar = new y6.b(i11, i13, i10);
                                                                }
                                                            }
                                                        }
                                                    }
                                                    fVarC.f37141r = bVar;
                                                    break;
                                                case 12:
                                                    String strU6 = cd.f.u(attributeValue);
                                                    strU6.getClass();
                                                    if (strU6.equals("before")) {
                                                        fVarC = c(fVarC);
                                                        fVarC.f37137n = 1;
                                                    } else if (strU6.equals("after")) {
                                                        fVarC = c(fVarC);
                                                        fVarC.f37137n = 2;
                                                    }
                                                    break;
                                                case 13:
                                                    fVarC = c(fVarC);
                                                    try {
                                                        fVarC.f37128d = d7.d.a(attributeValue, false);
                                                        fVarC.f37129e = true;
                                                    } catch (IllegalArgumentException unused3) {
                                                        a0.f.c("Failed parsing background value: ", attributeValue, "TtmlDecoder");
                                                    }
                                                    break;
                                                case 14:
                                                    fVarC = c(fVarC);
                                                    String strU7 = cd.f.u(attributeValue);
                                                    strU7.getClass();
                                                    switch (strU7) {
                                                        case "center":
                                                            alignment = Layout.Alignment.ALIGN_CENTER;
                                                            break;
                                                        case "end":
                                                        case "right":
                                                            alignment = Layout.Alignment.ALIGN_OPPOSITE;
                                                            break;
                                                        case "left":
                                                        case "start":
                                                            alignment = Layout.Alignment.ALIGN_NORMAL;
                                                            break;
                                                    }
                                                    fVarC.f37139p = alignment;
                                                    break;
                                            }
                                        }
                                        return fVarC;
                                    }

                                    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
                                    /* JADX WARN: Code duplicated, block: B:21:0x00a5  */
                                    public static long k(String str, b bVar) throws r6.f {
                                        double d10;
                                        double d11;
                                        Matcher matcher = f37089c.matcher(str);
                                        if (matcher.matches()) {
                                            String strGroup = matcher.group(1);
                                            strGroup.getClass();
                                            double d12 = Long.parseLong(strGroup) * 3600;
                                            String strGroup2 = matcher.group(2);
                                            strGroup2.getClass();
                                            double d13 = d12 + (Long.parseLong(strGroup2) * 60);
                                            String strGroup3 = matcher.group(3);
                                            strGroup3.getClass();
                                            double d14 = d13 + Long.parseLong(strGroup3);
                                            String strGroup4 = matcher.group(4);
                                            double d15 = d14 + (strGroup4 != null ? Double.parseDouble(strGroup4) : 0.0d);
                                            String strGroup5 = matcher.group(5);
                                            double d16 = d15 + (strGroup5 != null ? Long.parseLong(strGroup5) / bVar.f37099a : 0.0d);
                                            String strGroup6 = matcher.group(6);
                                            return (long) ((d16 + (strGroup6 != null ? (Long.parseLong(strGroup6) / ((double) bVar.f37100b)) / ((double) bVar.f37099a) : 0.0d)) * 1000000.0d);
                                        }
                                        Matcher matcher2 = f37090d.matcher(str);
                                        if (!matcher2.matches()) {
                                            throw new r6.f(y.e("Malformed time expression: ", str));
                                        }
                                        String strGroup7 = matcher2.group(1);
                                        strGroup7.getClass();
                                        double d17 = Double.parseDouble(strGroup7);
                                        String strGroup8 = matcher2.group(2);
                                        strGroup8.getClass();
                                        switch (strGroup8) {
                                            case "f":
                                                d10 = bVar.f37099a;
                                                d17 /= d10;
                                                return (long) (d17 * 1000000.0d);
                                            case "h":
                                                d11 = 3600.0d;
                                                break;
                                            case "m":
                                                d11 = 60.0d;
                                                break;
                                            case "t":
                                                d10 = bVar.f37101c;
                                                d17 /= d10;
                                                return (long) (d17 * 1000000.0d);
                                            case "ms":
                                                d10 = 1000.0d;
                                                d17 /= d10;
                                                return (long) (d17 * 1000000.0d);
                                            default:
                                                return (long) (d17 * 1000000.0d);
                                        }
                                        d17 *= d11;
                                        return (long) (d17 * 1000000.0d);
                                    }

                                    public static C0395c l(XmlPullParser xmlPullParser) {
                                        String strC = d7.c.c(xmlPullParser, "extent");
                                        if (strC == null) {
                                            return null;
                                        }
                                        Matcher matcher = f37094h.matcher(strC);
                                        if (!matcher.matches()) {
                                            p.f("TtmlDecoder", "Ignoring non-pixel tts extent: ".concat(strC));
                                            return null;
                                        }
                                        try {
                                            String strGroup = matcher.group(1);
                                            strGroup.getClass();
                                            int i10 = Integer.parseInt(strGroup);
                                            String strGroup2 = matcher.group(2);
                                            strGroup2.getClass();
                                            return new C0395c(i10, Integer.parseInt(strGroup2));
                                        } catch (NumberFormatException unused) {
                                            p.f("TtmlDecoder", "Ignoring malformed tts extent: ".concat(strC));
                                            return null;
                                        }
                                    }

                                    @Override // r6.b
                                    public final r6.d b(int i10, boolean z10, byte[] bArr) throws r6.f {
                                        try {
                                            XmlPullParser xmlPullParserNewPullParser = this.f37097b.newPullParser();
                                            HashMap map = new HashMap();
                                            HashMap map2 = new HashMap();
                                            HashMap map3 = new HashMap();
                                            map2.put("", new e("", -3.4028235E38f, -3.4028235E38f, Integer.MIN_VALUE, Integer.MIN_VALUE, -3.4028235E38f, -3.4028235E38f, Integer.MIN_VALUE, -3.4028235E38f, Integer.MIN_VALUE));
                                            C0395c c0395cL = null;
                                            xmlPullParserNewPullParser.setInput(new ByteArrayInputStream(bArr, 0, i10), null);
                                            ArrayDeque arrayDeque = new ArrayDeque();
                                            b bVar = j;
                                            a aVar = f37096k;
                                            g gVar = null;
                                            b bVarG = bVar;
                                            a aVarE = aVar;
                                            int i11 = 0;
                                            for (int eventType = xmlPullParserNewPullParser.getEventType(); eventType != 1; eventType = xmlPullParserNewPullParser.getEventType()) {
                                                d dVar = (d) arrayDeque.peek();
                                                if (i11 == 0) {
                                                    String name = xmlPullParserNewPullParser.getName();
                                                    if (eventType == 2) {
                                                        if ("tt".equals(name)) {
                                                            bVarG = g(xmlPullParserNewPullParser);
                                                            aVarE = e(xmlPullParserNewPullParser, aVar);
                                                            c0395cL = l(xmlPullParserNewPullParser);
                                                        }
                                                        b bVar2 = bVarG;
                                                        a aVar2 = aVarE;
                                                        if (d(name)) {
                                                            if ("head".equals(name)) {
                                                                h(xmlPullParserNewPullParser, map, aVar2, c0395cL, map2, map3);
                                                            } else {
                                                                try {
                                                                    d dVarI = i(xmlPullParserNewPullParser, dVar, map2, bVar2);
                                                                    arrayDeque.push(dVarI);
                                                                    if (dVar != null) {
                                                                        if (dVar.f37115m == null) {
                                                                            dVar.f37115m = new ArrayList();
                                                                        }
                                                                        dVar.f37115m.add(dVarI);
                                                                    }
                                                                } catch (r6.f e10) {
                                                                    p.e(e10, "TtmlDecoder", "Suppressing parser error");
                                                                    i11++;
                                                                }
                                                            }
                                                            aVarE = aVar2;
                                                            bVarG = bVar2;
                                                        } else {
                                                            p.d("TtmlDecoder", "Ignoring unsupported tag: " + xmlPullParserNewPullParser.getName());
                                                        }
                                                        i11++;
                                                        aVarE = aVar2;
                                                        bVarG = bVar2;
                                                    } else if (eventType == 4) {
                                                        dVar.getClass();
                                                        d dVarA = d.a(xmlPullParserNewPullParser.getText());
                                                        if (dVar.f37115m == null) {
                                                            dVar.f37115m = new ArrayList();
                                                        }
                                                        dVar.f37115m.add(dVarA);
                                                    } else if (eventType == 3) {
                                                        if (xmlPullParserNewPullParser.getName().equals("tt")) {
                                                            d dVar2 = (d) arrayDeque.peek();
                                                            dVar2.getClass();
                                                            gVar = new g(dVar2, map, map2, map3);
                                                        }
                                                        arrayDeque.pop();
                                                    }
                                                } else if (eventType == 2) {
                                                    i11++;
                                                } else if (eventType == 3) {
                                                    i11--;
                                                }
                                                xmlPullParserNewPullParser.next();
                                            }
                                            if (gVar != null) {
                                                return gVar;
                                            }
                                            throw new r6.f("No TTML subtitles found");
                                        } catch (IOException e11) {
                                            throw new IllegalStateException("Unexpected error when reading input.", e11);
                                        } catch (XmlPullParserException e12) {
                                            throw new r6.f("Unable to decode source", e12);
                                        }
                                    }
                                }
