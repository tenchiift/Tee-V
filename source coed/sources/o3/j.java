package o3;

import android.graphics.Matrix;
import android.util.Log;
import android.util.Xml;
import androidx.appcompat.view.menu.r;
import androidx.appcompat.widget.x;
import androidx.appcompat.widget.y;
import com.applovin.impl.v8;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype;
import com.huawei.openalliance.ad.constant.w;
import com.huawei.openalliance.ad.ppskit.am;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import com.huawei.openalliance.ad.ppskit.db.bean.TemplateStyleRecord;
import com.unity3d.ads.core.data.datasource.AndroidDynamicDeviceInfoDataSource;
import java.io.BufferedInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Locale;
import java.util.zip.GZIPInputStream;
import javax.xml.parsers.ParserConfigurationException;
import javax.xml.parsers.SAXParserFactory;
import org.iq80.snappy.SnappyFramed;
import org.xml.sax.Attributes;
import org.xml.sax.InputSource;
import org.xml.sax.SAXException;
import org.xml.sax.XMLReader;
import org.xml.sax.ext.DefaultHandler2;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes.dex */
public final class j {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f29572d;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public o3.g f29569a = null;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public o3.g.i0 f29570b = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f29571c = false;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f29573e = false;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public g f29574f = null;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public StringBuilder f29575g = null;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f29576h = false;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public StringBuilder f29577i = null;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final HashMap f29578a;

        static {
            HashMap map = new HashMap(10);
            f29578a = map;
            map.put("none", o3.e.a.f29320a);
            map.put("xMinYMin", o3.e.a.f29321b);
            map.put("xMidYMin", o3.e.a.f29322c);
            map.put("xMaxYMin", o3.e.a.f29323d);
            map.put("xMinYMid", o3.e.a.f29324e);
            map.put("xMidYMid", o3.e.a.f29325f);
            map.put("xMaxYMid", o3.e.a.f29326g);
            map.put("xMinYMax", o3.e.a.f29327h);
            map.put("xMidYMax", o3.e.a.f29328i);
            map.put("xMaxYMax", o3.e.a.j);
        }
    }

    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final HashMap f29579a;

        static {
            HashMap map = new HashMap(47);
            f29579a = map;
            x.f(-984833, map, "aliceblue", -332841, "antiquewhite");
            y.i(map, "aqua", -16711681, -8388652, "aquamarine");
            x.f(-983041, map, "azure", -657956, "beige");
            x.f(-6972, map, "bisque", -16777216, "black");
            x.f(-5171, map, "blanchedalmond", -16776961, "blue");
            x.f(-7722014, map, "blueviolet", -5952982, "brown");
            x.f(-2180985, map, "burlywood", -10510688, "cadetblue");
            x.f(-8388864, map, "chartreuse", -2987746, "chocolate");
            x.f(-32944, map, "coral", -10185235, "cornflowerblue");
            x.f(-1828, map, "cornsilk", -2354116, "crimson");
            y.i(map, "cyan", -16711681, -16777077, "darkblue");
            x.f(-16741493, map, "darkcyan", -4684277, "darkgoldenrod");
            y.i(map, "darkgray", -5658199, -16751616, "darkgreen");
            y.i(map, "darkgrey", -5658199, -4343957, "darkkhaki");
            x.f(-7667573, map, "darkmagenta", -11179217, "darkolivegreen");
            x.f(-29696, map, "darkorange", -6737204, "darkorchid");
            x.f(-7667712, map, "darkred", -1468806, "darksalmon");
            x.f(-7357297, map, "darkseagreen", -12042869, "darkslateblue");
            map.put("darkslategray", -13676721);
            map.put("darkslategrey", -13676721);
            y.i(map, "darkturquoise", -16724271, -7077677, "darkviolet");
            x.f(-60269, map, "deeppink", -16728065, "deepskyblue");
            map.put("dimgray", -9868951);
            map.put("dimgrey", -9868951);
            y.i(map, "dodgerblue", -14774017, -5103070, "firebrick");
            x.f(-1296, map, "floralwhite", -14513374, "forestgreen");
            y.i(map, "fuchsia", -65281, -2302756, "gainsboro");
            x.f(-460545, map, "ghostwhite", -10496, "gold");
            map.put("goldenrod", -2448096);
            map.put("gray", -8355712);
            x.f(-16744448, map, "green", -5374161, "greenyellow");
            y.i(map, "grey", -8355712, -983056, "honeydew");
            x.f(-38476, map, "hotpink", -3318692, "indianred");
            x.f(-11861886, map, "indigo", -16, "ivory");
            x.f(-989556, map, "khaki", -1644806, "lavender");
            x.f(-3851, map, "lavenderblush", -8586240, "lawngreen");
            x.f(-1331, map, "lemonchiffon", -5383962, "lightblue");
            x.f(-1015680, map, "lightcoral", -2031617, "lightcyan");
            map.put("lightgoldenrodyellow", -329006);
            map.put("lightgray", -2894893);
            map.put("lightgreen", -7278960);
            map.put("lightgrey", -2894893);
            x.f(-18751, map, "lightpink", -24454, "lightsalmon");
            x.f(-14634326, map, "lightseagreen", -7876870, "lightskyblue");
            map.put("lightslategray", -8943463);
            map.put("lightslategrey", -8943463);
            y.i(map, "lightsteelblue", -5192482, -32, "lightyellow");
            x.f(-16711936, map, "lime", -13447886, "limegreen");
            map.put("linen", -331546);
            map.put("magenta", -65281);
            x.f(-8388608, map, "maroon", -10039894, "mediumaquamarine");
            x.f(-16777011, map, "mediumblue", -4565549, "mediumorchid");
            x.f(-7114533, map, "mediumpurple", -12799119, "mediumseagreen");
            x.f(-8689426, map, "mediumslateblue", -16713062, "mediumspringgreen");
            x.f(-12004916, map, "mediumturquoise", -3730043, "mediumvioletred");
            x.f(-15132304, map, "midnightblue", -655366, "mintcream");
            x.f(-6943, map, "mistyrose", -6987, "moccasin");
            x.f(-8531, map, "navajowhite", -16777088, "navy");
            x.f(-133658, map, "oldlace", -8355840, "olive");
            x.f(-9728477, map, "olivedrab", -23296, "orange");
            x.f(-47872, map, "orangered", -2461482, "orchid");
            x.f(-1120086, map, "palegoldenrod", -6751336, "palegreen");
            x.f(-5247250, map, "paleturquoise", -2396013, "palevioletred");
            x.f(-4139, map, "papayawhip", -9543, "peachpuff");
            x.f(-3308225, map, "peru", -16181, "pink");
            x.f(-2252579, map, "plum", -5185306, "powderblue");
            x.f(-8388480, map, "purple", -10079335, "rebeccapurple");
            x.f(-65536, map, "red", -4419697, "rosybrown");
            x.f(-12490271, map, "royalblue", -7650029, "saddlebrown");
            x.f(-360334, map, "salmon", -744352, "sandybrown");
            x.f(-13726889, map, "seagreen", -2578, "seashell");
            x.f(-6270419, map, "sienna", -4144960, "silver");
            x.f(-7876885, map, "skyblue", -9807155, "slateblue");
            map.put("slategray", -9404272);
            map.put("slategrey", -9404272);
            y.i(map, "snow", -1286, -16711809, "springgreen");
            x.f(-12156236, map, "steelblue", -2968436, "tan");
            x.f(-16744320, map, "teal", -2572328, "thistle");
            x.f(-40121, map, "tomato", -12525360, "turquoise");
            x.f(-1146130, map, "violet", -663885, "wheat");
            x.f(-1, map, "white", -657931, "whitesmoke");
            x.f(-256, map, "yellow", -6632142, "yellowgreen");
            map.put("transparent", 0);
        }
    }

    public static class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final HashMap f29580a;

        static {
            HashMap map = new HashMap(9);
            f29580a = map;
            o3.g.c1 c1Var = o3.g.c1.f29360d;
            map.put("xx-small", new o3.g.o(0.694f, c1Var));
            map.put("x-small", new o3.g.o(0.833f, c1Var));
            map.put("small", new o3.g.o(10.0f, c1Var));
            map.put("medium", new o3.g.o(12.0f, c1Var));
            map.put("large", new o3.g.o(14.4f, c1Var));
            map.put("x-large", new o3.g.o(17.3f, c1Var));
            map.put("xx-large", new o3.g.o(20.7f, c1Var));
            o3.g.c1 c1Var2 = o3.g.c1.f29361e;
            map.put("smaller", new o3.g.o(83.33f, c1Var2));
            map.put("larger", new o3.g.o(120.0f, c1Var2));
        }
    }

    public static class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final HashMap f29581a;

        static {
            HashMap map = new HashMap(13);
            f29581a = map;
            map.put(aw.hr, 400);
            map.put("bold", 700);
            x.f(1, map, "bolder", -1, "lighter");
            x.f(100, map, am.aK, 200, "200");
            map.put("300", 300);
            map.put("400", 400);
            x.f(500, map, "500", 600, "600");
            y.i(map, "700", 700, 800, "800");
            map.put("900", 900);
        }
    }

    public class e extends DefaultHandler2 {
        public e() {
        }

        @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
        public final void characters(char[] cArr, int i10, int i11) throws SAXException {
            j.this.G(new String(cArr, i10, i11));
        }

        @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
        public final void endDocument() throws SAXException {
            j.this.getClass();
        }

        @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
        public final void endElement(String str, String str2, String str3) throws SAXException {
            j.this.c(str, str2, str3);
        }

        @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
        public final void processingInstruction(String str, String str2) throws SAXException {
            j.z(new h(str2));
            str.equals("xml-stylesheet");
        }

        @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
        public final void startDocument() throws SAXException {
            j.this.f29569a = new o3.g();
        }

        @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
        public final void startElement(String str, String str2, String str3, Attributes attributes) throws SAXException {
            j.this.F(str, str2, str3, attributes);
        }
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final f f29583a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final f f29584b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final f f29585c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final f f29586d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final HashMap f29587e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public static final /* synthetic */ f[] f29588f;

        static {
            f fVar = new f("CLASS", 0);
            f29583a = fVar;
            f fVar2 = new f("clip", 1);
            f fVar3 = new f("clip_path", 2);
            f fVar4 = new f("clipPathUnits", 3);
            f fVar5 = new f("clip_rule", 4);
            f fVar6 = new f("color", 5);
            f fVar7 = new f("cx", 6);
            f fVar8 = new f("cy", 7);
            f fVar9 = new f("direction", 8);
            f fVar10 = new f("dx", 9);
            f fVar11 = new f("dy", 10);
            f fVar12 = new f("fx", 11);
            f fVar13 = new f("fy", 12);
            f fVar14 = new f("d", 13);
            f fVar15 = new f("display", 14);
            f fVar16 = new f("fill", 15);
            f fVar17 = new f("fill_rule", 16);
            f fVar18 = new f("fill_opacity", 17);
            f fVar19 = new f("font", 18);
            f fVar20 = new f("font_family", 19);
            f fVar21 = new f("font_size", 20);
            f fVar22 = new f("font_weight", 21);
            f fVar23 = new f("font_style", 22);
            f fVar24 = new f("gradientTransform", 23);
            f fVar25 = new f("gradientUnits", 24);
            f fVar26 = new f("height", 25);
            f fVar27 = new f("href", 26);
            f fVar28 = new f("image_rendering", 27);
            f fVar29 = new f("marker", 28);
            f fVar30 = new f("marker_start", 29);
            f fVar31 = new f("marker_mid", 30);
            f fVar32 = new f("marker_end", 31);
            f fVar33 = new f("markerHeight", 32);
            f fVar34 = new f("markerUnits", 33);
            f fVar35 = new f("markerWidth", 34);
            f fVar36 = new f("mask", 35);
            f fVar37 = new f("maskContentUnits", 36);
            f fVar38 = new f("maskUnits", 37);
            f fVar39 = new f("media", 38);
            f fVar40 = new f("offset", 39);
            f fVar41 = new f("opacity", 40);
            f fVar42 = new f("orient", 41);
            f fVar43 = new f("overflow", 42);
            f fVar44 = new f("pathLength", 43);
            f fVar45 = new f("patternContentUnits", 44);
            f fVar46 = new f("patternTransform", 45);
            f fVar47 = new f("patternUnits", 46);
            f fVar48 = new f("points", 47);
            f29584b = fVar48;
            f fVar49 = new f("preserveAspectRatio", 48);
            f fVar50 = new f(AndroidDynamicDeviceInfoDataSource.DIRECTORY_MODE_READ, 49);
            f fVar51 = new f("refX", 50);
            f fVar52 = new f("refY", 51);
            f fVar53 = new f("requiredFeatures", 52);
            f fVar54 = new f("requiredExtensions", 53);
            f fVar55 = new f("requiredFormats", 54);
            f fVar56 = new f("requiredFonts", 55);
            f fVar57 = new f("rx", 56);
            f fVar58 = new f("ry", 57);
            f fVar59 = new f("solid_color", 58);
            f fVar60 = new f("solid_opacity", 59);
            f fVar61 = new f("spreadMethod", 60);
            f fVar62 = new f("startOffset", 61);
            f fVar63 = new f("stop_color", 62);
            f fVar64 = new f("stop_opacity", 63);
            f fVar65 = new f("stroke", 64);
            f fVar66 = new f("stroke_dasharray", 65);
            f fVar67 = new f("stroke_dashoffset", 66);
            f fVar68 = new f("stroke_linecap", 67);
            f fVar69 = new f("stroke_linejoin", 68);
            f fVar70 = new f("stroke_miterlimit", 69);
            f fVar71 = new f("stroke_opacity", 70);
            f fVar72 = new f("stroke_width", 71);
            f fVar73 = new f(TemplateStyleRecord.STYLE, 72);
            f fVar74 = new f("systemLanguage", 73);
            f fVar75 = new f("text_anchor", 74);
            f fVar76 = new f("text_decoration", 75);
            f fVar77 = new f("transform", 76);
            f29585c = fVar77;
            f fVar78 = new f("type", 77);
            f fVar79 = new f("vector_effect", 78);
            f fVar80 = new f("version", 79);
            f fVar81 = new f("viewBox", 80);
            f fVar82 = new f("width", 81);
            f fVar83 = new f("x", 82);
            f fVar84 = new f("y", 83);
            f fVar85 = new f("x1", 84);
            f fVar86 = new f("y1", 85);
            f fVar87 = new f("x2", 86);
            f fVar88 = new f("y2", 87);
            f fVar89 = new f("viewport_fill", 88);
            f fVar90 = new f("viewport_fill_opacity", 89);
            f fVar91 = new f("visibility", 90);
            f fVar92 = new f("UNSUPPORTED", 91);
            f29586d = fVar92;
            f29588f = new f[]{fVar, fVar2, fVar3, fVar4, fVar5, fVar6, fVar7, fVar8, fVar9, fVar10, fVar11, fVar12, fVar13, fVar14, fVar15, fVar16, fVar17, fVar18, fVar19, fVar20, fVar21, fVar22, fVar23, fVar24, fVar25, fVar26, fVar27, fVar28, fVar29, fVar30, fVar31, fVar32, fVar33, fVar34, fVar35, fVar36, fVar37, fVar38, fVar39, fVar40, fVar41, fVar42, fVar43, fVar44, fVar45, fVar46, fVar47, fVar48, fVar49, fVar50, fVar51, fVar52, fVar53, fVar54, fVar55, fVar56, fVar57, fVar58, fVar59, fVar60, fVar61, fVar62, fVar63, fVar64, fVar65, fVar66, fVar67, fVar68, fVar69, fVar70, fVar71, fVar72, fVar73, fVar74, fVar75, fVar76, fVar77, fVar78, fVar79, fVar80, fVar81, fVar82, fVar83, fVar84, fVar85, fVar86, fVar87, fVar88, fVar89, fVar90, fVar91, fVar92};
            f29587e = new HashMap();
            for (f fVar93 : values()) {
                if (fVar93 == f29583a) {
                    f29587e.put("class", fVar93);
                } else {
                    if (fVar93 != f29586d) {
                        f29587e.put(fVar93.name().replace('_', '-'), fVar93);
                    }
                }
            }
        }

        public f() {
            throw null;
        }

        public static f a(String str) {
            f fVar = (f) f29587e.get(str);
            return fVar != null ? fVar : f29586d;
        }

        public static f valueOf(String str) {
            return (f) Enum.valueOf(f.class, str);
        }

        public static f[] values() {
            return (f[]) f29588f.clone();
        }
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class g {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final g f29589a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final g f29590b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final g f29591c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final g f29592d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final HashMap f29593e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public static final /* synthetic */ g[] f29594f;

        /* JADX INFO: Fake field, exist only in values array */
        g EF0;

        static {
            g gVar = new g("svg", 0);
            g gVar2 = new g("a", 1);
            g gVar3 = new g("circle", 2);
            g gVar4 = new g("clipPath", 3);
            g gVar5 = new g("defs", 4);
            g gVar6 = new g("desc", 5);
            f29589a = gVar6;
            g gVar7 = new g("ellipse", 6);
            g gVar8 = new g("g", 7);
            g gVar9 = new g("image", 8);
            g gVar10 = new g("line", 9);
            g gVar11 = new g("linearGradient", 10);
            g gVar12 = new g("marker", 11);
            g gVar13 = new g("mask", 12);
            g gVar14 = new g("path", 13);
            g gVar15 = new g(XSDatatype.FACET_PATTERN, 14);
            g gVar16 = new g("polygon", 15);
            g gVar17 = new g("polyline", 16);
            g gVar18 = new g("radialGradient", 17);
            g gVar19 = new g("rect", 18);
            g gVar20 = new g("solidColor", 19);
            g gVar21 = new g("stop", 20);
            g gVar22 = new g(TemplateStyleRecord.STYLE, 21);
            g gVar23 = new g("SWITCH", 22);
            f29590b = gVar23;
            g gVar24 = new g("symbol", 23);
            g gVar25 = new g("text", 24);
            g gVar26 = new g("textPath", 25);
            g gVar27 = new g(w.ck, 26);
            f29591c = gVar27;
            g gVar28 = new g("tref", 27);
            g gVar29 = new g("tspan", 28);
            g gVar30 = new g("use", 29);
            g gVar31 = new g("view", 30);
            g gVar32 = new g("UNSUPPORTED", 31);
            f29592d = gVar32;
            f29594f = new g[]{gVar, gVar2, gVar3, gVar4, gVar5, gVar6, gVar7, gVar8, gVar9, gVar10, gVar11, gVar12, gVar13, gVar14, gVar15, gVar16, gVar17, gVar18, gVar19, gVar20, gVar21, gVar22, gVar23, gVar24, gVar25, gVar26, gVar27, gVar28, gVar29, gVar30, gVar31, gVar32};
            f29593e = new HashMap();
            for (g gVar33 : values()) {
                if (gVar33 == f29590b) {
                    f29593e.put("switch", gVar33);
                } else if (gVar33 != f29592d) {
                    f29593e.put(gVar33.name(), gVar33);
                }
            }
        }

        public g() {
            throw null;
        }

        public static g valueOf(String str) {
            return (g) Enum.valueOf(g.class, str);
        }

        public static g[] values() {
            return (g[]) f29594f.clone();
        }
    }

    public static class h {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f29595a;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f29597c;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f29596b = 0;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final o3.d f29598d = new o3.d();

        public h(String str) {
            this.f29597c = 0;
            String strTrim = str.trim();
            this.f29595a = strTrim;
            this.f29597c = strTrim.length();
        }

        public static boolean g(int i10) {
            return i10 == 32 || i10 == 10 || i10 == 13 || i10 == 9;
        }

        public final int a() {
            int i10 = this.f29596b;
            int i11 = this.f29597c;
            if (i10 == i11) {
                return -1;
            }
            int i12 = i10 + 1;
            this.f29596b = i12;
            if (i12 < i11) {
                return this.f29595a.charAt(i12);
            }
            return -1;
        }

        public final Boolean b(Object obj) {
            if (obj == null) {
                return null;
            }
            p();
            int i10 = this.f29596b;
            if (i10 == this.f29597c) {
                return null;
            }
            char cCharAt = this.f29595a.charAt(i10);
            if (cCharAt != '0' && cCharAt != '1') {
                return null;
            }
            this.f29596b++;
            return Boolean.valueOf(cCharAt == '1');
        }

        public final float c(float f10) {
            if (Float.isNaN(f10)) {
                return Float.NaN;
            }
            p();
            return i();
        }

        public final boolean d(char c10) {
            int i10 = this.f29596b;
            boolean z10 = i10 < this.f29597c && this.f29595a.charAt(i10) == c10;
            if (z10) {
                this.f29596b++;
            }
            return z10;
        }

        public final boolean e(String str) {
            int length = str.length();
            int i10 = this.f29596b;
            boolean z10 = i10 <= this.f29597c - length && this.f29595a.substring(i10, i10 + length).equals(str);
            if (z10) {
                this.f29596b += length;
            }
            return z10;
        }

        public final boolean f() {
            return this.f29596b == this.f29597c;
        }

        public final Integer h() {
            int i10 = this.f29596b;
            if (i10 == this.f29597c) {
                return null;
            }
            this.f29596b = i10 + 1;
            return Integer.valueOf(this.f29595a.charAt(i10));
        }

        public final float i() {
            int i10 = this.f29596b;
            int i11 = this.f29597c;
            o3.d dVar = this.f29598d;
            float fA = dVar.a(i10, i11, this.f29595a);
            if (!Float.isNaN(fA)) {
                this.f29596b = dVar.f29315a;
            }
            return fA;
        }

        public final o3.g.o j() {
            float fI = i();
            if (Float.isNaN(fI)) {
                return null;
            }
            o3.g.c1 c1VarN = n();
            return c1VarN == null ? new o3.g.o(fI, o3.g.c1.f29357a) : new o3.g.o(fI, c1VarN);
        }

        public final String k() {
            if (f()) {
                return null;
            }
            int i10 = this.f29596b;
            String str = this.f29595a;
            char cCharAt = str.charAt(i10);
            if (cCharAt != '\'' && cCharAt != '\"') {
                return null;
            }
            int iA = a();
            while (iA != -1 && iA != cCharAt) {
                iA = a();
            }
            if (iA == -1) {
                this.f29596b = i10;
                return null;
            }
            int i11 = this.f29596b;
            this.f29596b = i11 + 1;
            return str.substring(i10 + 1, i11);
        }

        public final String l() {
            return m(' ', false);
        }

        public final String m(char c10, boolean z10) {
            if (f()) {
                return null;
            }
            int i10 = this.f29596b;
            String str = this.f29595a;
            char cCharAt = str.charAt(i10);
            if ((!z10 && g(cCharAt)) || cCharAt == c10) {
                return null;
            }
            int i11 = this.f29596b;
            int iA = a();
            while (iA != -1 && iA != c10 && (z10 || !g(iA))) {
                iA = a();
            }
            return str.substring(i11, this.f29596b);
        }

        public final o3.g.c1 n() {
            if (f()) {
                return null;
            }
            int i10 = this.f29596b;
            String str = this.f29595a;
            if (str.charAt(i10) == '%') {
                this.f29596b++;
                return o3.g.c1.f29361e;
            }
            int i11 = this.f29596b;
            if (i11 > this.f29597c - 2) {
                return null;
            }
            try {
                o3.g.c1 c1VarValueOf = o3.g.c1.valueOf(str.substring(i11, i11 + 2).toLowerCase(Locale.US));
                this.f29596b += 2;
                return c1VarValueOf;
            } catch (IllegalArgumentException unused) {
                return null;
            }
        }

        public final float o() {
            p();
            int i10 = this.f29596b;
            int i11 = this.f29597c;
            o3.d dVar = this.f29598d;
            float fA = dVar.a(i10, i11, this.f29595a);
            if (!Float.isNaN(fA)) {
                this.f29596b = dVar.f29315a;
            }
            return fA;
        }

        public final boolean p() {
            q();
            int i10 = this.f29596b;
            if (i10 == this.f29597c || this.f29595a.charAt(i10) != ',') {
                return false;
            }
            this.f29596b++;
            q();
            return true;
        }

        public final void q() {
            while (true) {
                int i10 = this.f29596b;
                if (i10 >= this.f29597c || !g(this.f29595a.charAt(i10))) {
                    return;
                } else {
                    this.f29596b++;
                }
            }
        }
    }

    public class i implements Attributes {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public XmlPullParser f29599a;

        @Override // org.xml.sax.Attributes
        public final int getIndex(String str) {
            return -1;
        }

        @Override // org.xml.sax.Attributes
        public final int getIndex(String str, String str2) {
            return -1;
        }

        @Override // org.xml.sax.Attributes
        public final int getLength() {
            return this.f29599a.getAttributeCount();
        }

        @Override // org.xml.sax.Attributes
        public final String getLocalName(int i10) {
            return this.f29599a.getAttributeName(i10);
        }

        @Override // org.xml.sax.Attributes
        public final String getQName(int i10) {
            XmlPullParser xmlPullParser = this.f29599a;
            String attributeName = xmlPullParser.getAttributeName(i10);
            if (xmlPullParser.getAttributePrefix(i10) == null) {
                return attributeName;
            }
            return xmlPullParser.getAttributePrefix(i10) + ':' + attributeName;
        }

        @Override // org.xml.sax.Attributes
        public final String getType(int i10) {
            return null;
        }

        @Override // org.xml.sax.Attributes
        public final String getType(String str) {
            return null;
        }

        @Override // org.xml.sax.Attributes
        public final String getType(String str, String str2) {
            return null;
        }

        @Override // org.xml.sax.Attributes
        public final String getURI(int i10) {
            return this.f29599a.getAttributeNamespace(i10);
        }

        @Override // org.xml.sax.Attributes
        public final String getValue(int i10) {
            return this.f29599a.getAttributeValue(i10);
        }

        @Override // org.xml.sax.Attributes
        public final String getValue(String str) {
            return null;
        }

        @Override // org.xml.sax.Attributes
        public final String getValue(String str, String str2) {
            return null;
        }
    }

    public static Matrix A(String str) throws o3.i {
        Matrix matrix = new Matrix();
        h hVar = new h(str);
        hVar.q();
        while (!hVar.f()) {
            String strSubstring = null;
            if (!hVar.f()) {
                int i10 = hVar.f29596b;
                String str2 = hVar.f29595a;
                int iCharAt = str2.charAt(i10);
                while (true) {
                    if ((iCharAt < 97 || iCharAt > 122) && (iCharAt < 65 || iCharAt > 90)) {
                        break;
                    }
                    iCharAt = hVar.a();
                }
                int i11 = hVar.f29596b;
                while (h.g(iCharAt)) {
                    iCharAt = hVar.a();
                }
                if (iCharAt == 40) {
                    hVar.f29596b++;
                    strSubstring = str2.substring(i10, i11);
                } else {
                    hVar.f29596b = i10;
                }
            }
            if (strSubstring == null) {
                throw new o3.i("Bad transform function encountered in transform list: ".concat(str));
            }
            switch (strSubstring) {
                case "matrix":
                    hVar.q();
                    float fI = hVar.i();
                    hVar.p();
                    float fI2 = hVar.i();
                    hVar.p();
                    float fI3 = hVar.i();
                    hVar.p();
                    float fI4 = hVar.i();
                    hVar.p();
                    float fI5 = hVar.i();
                    hVar.p();
                    float fI6 = hVar.i();
                    hVar.q();
                    if (!Float.isNaN(fI6) && hVar.d(')')) {
                        Matrix matrix2 = new Matrix();
                        matrix2.setValues(new float[]{fI, fI3, fI5, fI2, fI4, fI6, 0.0f, 0.0f, 1.0f});
                        matrix.preConcat(matrix2);
                        break;
                    } else {
                        throw new o3.i("Invalid transform list: ".concat(str));
                    }
                    break;
                case "rotate":
                    hVar.q();
                    float fI7 = hVar.i();
                    float fO = hVar.o();
                    float fO2 = hVar.o();
                    hVar.q();
                    if (Float.isNaN(fI7) || !hVar.d(')')) {
                        throw new o3.i("Invalid transform list: ".concat(str));
                    }
                    if (Float.isNaN(fO)) {
                        matrix.preRotate(fI7);
                        break;
                    } else if (!Float.isNaN(fO2)) {
                        matrix.preRotate(fI7, fO, fO2);
                        break;
                    } else {
                        throw new o3.i("Invalid transform list: ".concat(str));
                    }
                    break;
                case "scale":
                    hVar.q();
                    float fI8 = hVar.i();
                    float fO3 = hVar.o();
                    hVar.q();
                    if (!Float.isNaN(fI8) && hVar.d(')')) {
                        if (!Float.isNaN(fO3)) {
                            matrix.preScale(fI8, fO3);
                            break;
                        } else {
                            matrix.preScale(fI8, fI8);
                            break;
                        }
                    } else {
                        throw new o3.i("Invalid transform list: ".concat(str));
                    }
                    break;
                case "skewX":
                    hVar.q();
                    float fI9 = hVar.i();
                    hVar.q();
                    if (!Float.isNaN(fI9) && hVar.d(')')) {
                        matrix.preSkew((float) Math.tan(Math.toRadians(fI9)), 0.0f);
                        break;
                    } else {
                        throw new o3.i("Invalid transform list: ".concat(str));
                    }
                    break;
                case "skewY":
                    hVar.q();
                    float fI10 = hVar.i();
                    hVar.q();
                    if (!Float.isNaN(fI10) && hVar.d(')')) {
                        matrix.preSkew(0.0f, (float) Math.tan(Math.toRadians(fI10)));
                        break;
                    } else {
                        throw new o3.i("Invalid transform list: ".concat(str));
                    }
                    break;
                case "translate":
                    hVar.q();
                    float fI11 = hVar.i();
                    float fO4 = hVar.o();
                    hVar.q();
                    if (!Float.isNaN(fI11) && hVar.d(')')) {
                        if (!Float.isNaN(fO4)) {
                            matrix.preTranslate(fI11, fO4);
                            break;
                        } else {
                            matrix.preTranslate(fI11, 0.0f);
                            break;
                        }
                    } else {
                        throw new o3.i("Invalid transform list: ".concat(str));
                    }
                    break;
                default:
                    throw new o3.i(a0.a.b("Invalid transform list fn: ", strSubstring, ")"));
            }
            if (hVar.f()) {
                return matrix;
            }
            hVar.p();
        }
        return matrix;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:150:0x0283  */
    /* JADX WARN: Code duplicated, block: B:174:0x02c7  */
    /* JADX WARN: Code duplicated, block: B:236:0x0396  */
    /* JADX WARN: Code duplicated, block: B:311:0x04ab  */
    /* JADX WARN: Code duplicated, block: B:345:0x050a  */
    /* JADX WARN: Code duplicated, block: B:390:0x05a9  */
    /* JADX WARN: Code duplicated, block: B:445:0x0671  */
    public static void E(o3.g.d0 d0Var, String str, String str2) {
        o3.g.b bVar;
        Boolean bool;
        o3.g.d0.f fVar;
        o3.g.d0.EnumC0291g enumC0291g;
        String strM;
        o3.g.o oVarT;
        String strSubstring;
        o3.g.o oVarT2;
        o3.g.d0.b bVar2;
        o3.g.d0.e eVar;
        o3.g.o oVarJ;
        o3.g.o[] oVarArr;
        o3.g.d0.c cVar;
        o3.g.d0.d dVar;
        if (str2.length() == 0 || str2.equals("inherit")) {
            return;
        }
        int iOrdinal = f.a(str).ordinal();
        if (iOrdinal == 1) {
            if (!"auto".equals(str2) && str2.startsWith("rect(")) {
                h hVar = new h(str2.substring(5));
                hVar.q();
                o3.g.o oVarV = v(hVar);
                hVar.p();
                o3.g.o oVarV2 = v(hVar);
                hVar.p();
                o3.g.o oVarV3 = v(hVar);
                hVar.p();
                o3.g.o oVarV4 = v(hVar);
                hVar.q();
                if (hVar.d(')') || hVar.f()) {
                    bVar = new o3.g.b();
                    bVar.f29348a = oVarV;
                    bVar.f29349b = oVarV2;
                    bVar.f29350c = oVarV3;
                    bVar.f29351d = oVarV4;
                } else {
                    bVar = null;
                }
            } else {
                bVar = null;
            }
            d0Var.f29384w = bVar;
            if (bVar != null) {
                d0Var.f29364a |= 1048576;
                return;
            }
            return;
        }
        if (iOrdinal == 2) {
            d0Var.E = s(str2);
            d0Var.f29364a |= 268435456;
            return;
        }
        o3.g.d0.a aVar = o3.g.d0.a.f29389b;
        o3.g.d0.a aVar2 = o3.g.d0.a.f29388a;
        if (iOrdinal == 4) {
            d0Var.F = "nonzero".equals(str2) ? aVar2 : "evenodd".equals(str2) ? aVar : null;
            d0Var.f29364a |= 536870912;
        }
        try {
            if (iOrdinal == 5) {
                d0Var.f29376n = o(str2);
                d0Var.f29364a |= 4096;
                return;
            }
            if (iOrdinal == 8) {
                o3.g.d0.h hVar2 = str2.equals("ltr") ? o3.g.d0.h.f29417a : !str2.equals("rtl") ? null : o3.g.d0.h.f29418b;
                d0Var.f29382t = hVar2;
                if (hVar2 != null) {
                    d0Var.f29364a |= 68719476736L;
                    return;
                }
                return;
            }
            if (iOrdinal == 35) {
                d0Var.G = s(str2);
                d0Var.f29364a |= aw.cN;
                return;
            }
            if (iOrdinal == 40) {
                d0Var.f29375m = w(str2);
                d0Var.f29364a |= 2048;
                return;
            }
            if (iOrdinal == 42) {
                switch (str2) {
                    case "hidden":
                    case "scroll":
                        bool = Boolean.FALSE;
                        break;
                    case "auto":
                    case "visible":
                        bool = Boolean.TRUE;
                        break;
                    default:
                        bool = null;
                        break;
                }
                d0Var.f29383v = bool;
                if (bool != null) {
                    d0Var.f29364a |= 524288;
                    return;
                }
                return;
            }
            if (iOrdinal == 78) {
                o3.g.d0.i iVar = str2.equals("none") ? o3.g.d0.i.f29420a : !str2.equals("non-scaling-stroke") ? null : o3.g.d0.i.f29421b;
                d0Var.L = iVar;
                if (iVar != null) {
                    d0Var.f29364a |= 34359738368L;
                    return;
                }
                return;
            }
            o3.g.f fVar2 = o3.g.f.f29435a;
            if (iOrdinal == 58) {
                if (str2.equals("currentColor")) {
                    d0Var.H = fVar2;
                } else {
                    try {
                        d0Var.H = o(str2);
                    } catch (o3.i e10) {
                        Log.w("SVGParser", e10.getMessage());
                        return;
                    }
                }
                d0Var.f29364a |= 2147483648L;
                return;
            }
            if (iOrdinal == 59) {
                d0Var.I = w(str2);
                d0Var.f29364a |= 4294967296L;
                return;
            }
            if (iOrdinal == 74) {
                switch (str2) {
                    case "middle":
                        fVar = o3.g.d0.f.f29408b;
                        break;
                    case "end":
                        fVar = o3.g.d0.f.f29409c;
                        break;
                    case "start":
                        fVar = o3.g.d0.f.f29407a;
                        break;
                    default:
                        fVar = null;
                        break;
                }
                d0Var.u = fVar;
                if (fVar != null) {
                    d0Var.f29364a |= 262144;
                    return;
                }
                return;
            }
            if (iOrdinal == 75) {
                switch (str2) {
                    case "line-through":
                        enumC0291g = o3.g.d0.EnumC0291g.f29414d;
                        break;
                    case "underline":
                        enumC0291g = o3.g.d0.EnumC0291g.f29412b;
                        break;
                    case "none":
                        enumC0291g = o3.g.d0.EnumC0291g.f29411a;
                        break;
                    case "blink":
                        enumC0291g = o3.g.d0.EnumC0291g.f29415e;
                        break;
                    case "overline":
                        enumC0291g = o3.g.d0.EnumC0291g.f29413c;
                        break;
                    default:
                        enumC0291g = null;
                        break;
                }
                d0Var.f29381s = enumC0291g;
                if (enumC0291g != null) {
                    d0Var.f29364a |= 131072;
                    return;
                }
                return;
            }
            o3.g.d0.b bVar3 = o3.g.d0.b.f29393c;
            o3.g.d0.b bVar4 = o3.g.d0.b.f29392b;
            o3.g.d0.b bVar5 = o3.g.d0.b.f29391a;
            switch (iOrdinal) {
                case 14:
                    if (str2.indexOf(124) < 0) {
                        if ("|inline|block|list-item|run-in|compact|marker|table|inline-table|table-row-group|table-header-group|table-footer-group|table-row|table-column-group|table-column|table-cell|table-caption|none|".contains(aw.aI + str2 + '|')) {
                            d0Var.A = Boolean.valueOf(!str2.equals("none"));
                            d0Var.f29364a |= 16777216;
                            break;
                        }
                    }
                    break;
                case 15:
                    o3.g.n0 n0VarX = x(str2);
                    d0Var.f29365b = n0VarX;
                    if (n0VarX != null) {
                        d0Var.f29364a |= 1;
                    }
                    break;
                case 16:
                    o3.g.d0.a aVar3 = "nonzero".equals(str2) ? aVar2 : "evenodd".equals(str2) ? aVar : null;
                    d0Var.f29366c = aVar3;
                    if (aVar3 != null) {
                        d0Var.f29364a |= 2;
                    }
                    break;
                case 17:
                    Float fW = w(str2);
                    d0Var.f29367d = fW;
                    if (fW != null) {
                        d0Var.f29364a |= 4;
                    }
                    break;
                case 18:
                    if ("|caption|icon|menu|message-box|small-caption|status-bar|".contains(aw.aI + str2 + '|')) {
                        h hVar3 = new h(str2);
                        Integer num = null;
                        o3.g.d0.b bVar6 = null;
                        String str3 = null;
                        while (true) {
                            strM = hVar3.m('/', false);
                            hVar3.q();
                            if (strM == null) {
                                break;
                            } else {
                                if (num != null && bVar6 != null) {
                                    break;
                                }
                                if (!strM.equals(aw.hr) && (num != null || (num = (Integer) d.f29581a.get(strM)) == null)) {
                                    if (bVar6 == null) {
                                        switch (strM) {
                                            case "oblique":
                                                bVar6 = bVar3;
                                                break;
                                            case "italic":
                                                bVar6 = bVar4;
                                                break;
                                            case "normal":
                                                bVar6 = bVar5;
                                                break;
                                            default:
                                                bVar6 = null;
                                                break;
                                        }
                                        if (bVar6 != null) {
                                            continue;
                                        }
                                    }
                                    if (str3 == null && strM.equals("small-caps")) {
                                        str3 = strM;
                                    }
                                }
                            }
                        }
                        try {
                            oVarT = (o3.g.o) c.f29580a.get(strM);
                            if (oVarT == null) {
                                oVarT = t(strM);
                            }
                        } catch (o3.i unused) {
                            oVarT = null;
                        }
                        if (hVar3.d('/')) {
                            hVar3.q();
                            String strL = hVar3.l();
                            if (strL != null) {
                                t(strL);
                            }
                            hVar3.q();
                        }
                        if (hVar3.f()) {
                            strSubstring = null;
                        } else {
                            int i10 = hVar3.f29596b;
                            hVar3.f29596b = hVar3.f29597c;
                            strSubstring = hVar3.f29595a.substring(i10);
                        }
                        d0Var.f29377o = r(strSubstring);
                        d0Var.f29378p = oVarT;
                        d0Var.f29379q = Integer.valueOf(num == null ? 400 : num.intValue());
                        if (bVar6 == null) {
                            bVar6 = bVar5;
                        }
                        d0Var.f29380r = bVar6;
                        d0Var.f29364a |= 122880;
                        break;
                    }
                    break;
                case 19:
                    ArrayList arrayListR = r(str2);
                    d0Var.f29377o = arrayListR;
                    if (arrayListR != null) {
                        d0Var.f29364a |= 8192;
                    }
                    break;
                case 20:
                    try {
                        o3.g.o oVar = (o3.g.o) c.f29580a.get(str2);
                        oVarT2 = oVar == null ? t(str2) : oVar;
                    } catch (o3.i unused2) {
                        oVarT2 = null;
                    }
                    d0Var.f29378p = oVarT2;
                    if (oVarT2 != null) {
                        d0Var.f29364a |= 16384;
                    }
                    break;
                case 21:
                    Integer num2 = (Integer) d.f29581a.get(str2);
                    d0Var.f29379q = num2;
                    if (num2 != null) {
                        d0Var.f29364a |= 32768;
                    }
                    break;
                case 22:
                    switch (str2) {
                        case "oblique":
                            bVar2 = bVar3;
                            break;
                        case "italic":
                            bVar2 = bVar4;
                            break;
                        case "normal":
                            bVar2 = bVar5;
                            break;
                        default:
                            bVar2 = null;
                            break;
                    }
                    d0Var.f29380r = bVar2;
                    if (bVar2 != null) {
                        d0Var.f29364a |= 65536;
                    }
                    break;
                default:
                    switch (iOrdinal) {
                        case 27:
                            switch (str2) {
                                case "optimizeQuality":
                                    eVar = o3.g.d0.e.f29404b;
                                    break;
                                case "auto":
                                    eVar = o3.g.d0.e.f29403a;
                                    break;
                                case "optimizeSpeed":
                                    eVar = o3.g.d0.e.f29405c;
                                    break;
                                default:
                                    eVar = null;
                                    break;
                            }
                            d0Var.M = eVar;
                            if (eVar != null) {
                                d0Var.f29364a |= 137438953472L;
                            }
                            break;
                        case 28:
                            String strS = s(str2);
                            d0Var.f29385x = strS;
                            d0Var.f29386y = strS;
                            d0Var.f29387z = strS;
                            d0Var.f29364a |= 14680064;
                            break;
                        case 29:
                            d0Var.f29385x = s(str2);
                            d0Var.f29364a |= 2097152;
                            break;
                        case 30:
                            d0Var.f29386y = s(str2);
                            d0Var.f29364a |= 4194304;
                            break;
                        case 31:
                            d0Var.f29387z = s(str2);
                            d0Var.f29364a |= 8388608;
                            break;
                        default:
                            switch (iOrdinal) {
                                case 62:
                                    if (str2.equals("currentColor")) {
                                        d0Var.C = fVar2;
                                    } else {
                                        try {
                                            d0Var.C = o(str2);
                                        } catch (o3.i e11) {
                                            Log.w("SVGParser", e11.getMessage());
                                            return;
                                        }
                                    }
                                    d0Var.f29364a |= 67108864;
                                    break;
                                case 63:
                                    d0Var.D = w(str2);
                                    d0Var.f29364a |= 134217728;
                                    break;
                                case 64:
                                    o3.g.n0 n0VarX2 = x(str2);
                                    d0Var.f29368e = n0VarX2;
                                    if (n0VarX2 != null) {
                                        d0Var.f29364a |= 8;
                                    }
                                    break;
                                case 65:
                                    if (!"none".equals(str2)) {
                                        h hVar4 = new h(str2);
                                        hVar4.q();
                                        if (hVar4.f() || (oVarJ = hVar4.j()) == null || oVarJ.f()) {
                                            oVarArr = null;
                                        } else {
                                            float f10 = oVarJ.f29475a;
                                            ArrayList arrayList = new ArrayList();
                                            arrayList.add(oVarJ);
                                            while (true) {
                                                if (hVar4.f()) {
                                                    if (f10 != 0.0f) {
                                                        oVarArr = (o3.g.o[]) arrayList.toArray(new o3.g.o[arrayList.size()]);
                                                        break;
                                                    }
                                                } else {
                                                    hVar4.p();
                                                    o3.g.o oVarJ2 = hVar4.j();
                                                    if (oVarJ2 != null && !oVarJ2.f()) {
                                                        arrayList.add(oVarJ2);
                                                        f10 += oVarJ2.f29475a;
                                                    }
                                                }
                                                oVarArr = null;
                                            }
                                        }
                                        d0Var.f29373k = oVarArr;
                                        if (oVarArr != null) {
                                            d0Var.f29364a |= 512;
                                        }
                                    } else {
                                        d0Var.f29373k = null;
                                        d0Var.f29364a |= 512;
                                    }
                                    break;
                                case 66:
                                    d0Var.f29374l = t(str2);
                                    d0Var.f29364a |= 1024;
                                    break;
                                case 67:
                                    if ("butt".equals(str2)) {
                                        cVar = o3.g.d0.c.f29395a;
                                    } else if ("round".equals(str2)) {
                                        cVar = o3.g.d0.c.f29396b;
                                    } else {
                                        cVar = "square".equals(str2) ? o3.g.d0.c.f29397c : null;
                                    }
                                    d0Var.f29371h = cVar;
                                    if (cVar != null) {
                                        d0Var.f29364a |= 64;
                                    }
                                    break;
                                case 68:
                                    if ("miter".equals(str2)) {
                                        dVar = o3.g.d0.d.f29399a;
                                    } else if ("round".equals(str2)) {
                                        dVar = o3.g.d0.d.f29400b;
                                    } else {
                                        dVar = "bevel".equals(str2) ? o3.g.d0.d.f29401c : null;
                                    }
                                    d0Var.f29372i = dVar;
                                    if (dVar != null) {
                                        d0Var.f29364a |= 128;
                                    }
                                    break;
                                case 69:
                                    d0Var.j = Float.valueOf(q(str2));
                                    d0Var.f29364a |= 256;
                                    break;
                                case 70:
                                    Float fW2 = w(str2);
                                    d0Var.f29369f = fW2;
                                    if (fW2 != null) {
                                        d0Var.f29364a |= 16;
                                    }
                                    break;
                                case 71:
                                    d0Var.f29370g = t(str2);
                                    d0Var.f29364a |= 32;
                                    break;
                                default:
                                    switch (iOrdinal) {
                                        case 88:
                                            if (str2.equals("currentColor")) {
                                                d0Var.J = fVar2;
                                            } else {
                                                try {
                                                    d0Var.J = o(str2);
                                                } catch (o3.i e12) {
                                                    Log.w("SVGParser", e12.getMessage());
                                                    return;
                                                }
                                            }
                                            d0Var.f29364a |= 8589934592L;
                                            break;
                                        case 89:
                                            d0Var.K = w(str2);
                                            d0Var.f29364a |= 17179869184L;
                                            break;
                                        case 90:
                                            if (str2.indexOf(124) < 0) {
                                                if ("|visible|hidden|collapse|".contains(aw.aI + str2 + '|')) {
                                                    d0Var.B = Boolean.valueOf(str2.equals("visible"));
                                                    d0Var.f29364a |= 33554432;
                                                    break;
                                                }
                                            }
                                            break;
                                    }
                                    break;
                            }
                            break;
                    }
                    break;
            }
        } catch (o3.i unused3) {
        }
    }

    public static int b(float f10) {
        if (f10 < 0.0f) {
            return 0;
        }
        return f10 > 255.0f ? SnappyFramed.STREAM_IDENTIFIER_FLAG : Math.round(f10);
    }

    public static int d(float f10, float f11, float f12) {
        float f13 = 0.0f;
        float f14 = f10 % 360.0f;
        if (f10 < 0.0f) {
            f14 += 360.0f;
        }
        float f15 = f14 / 60.0f;
        float f16 = f11 / 100.0f;
        float f17 = f12 / 100.0f;
        if (f16 < 0.0f) {
            f16 = 0.0f;
        } else if (f16 > 1.0f) {
            f16 = 1.0f;
        }
        if (f17 >= 0.0f) {
            f13 = f17 > 1.0f ? 1.0f : f17;
        }
        float f18 = f13 <= 0.5f ? (f16 + 1.0f) * f13 : (f13 + f16) - (f16 * f13);
        float f19 = (f13 * 2.0f) - f18;
        float fE = e(f19, f18, f15 + 2.0f);
        float fE2 = e(f19, f18, f15);
        return b(e(f19, f18, f15 - 2.0f) * 256.0f) | (b(fE * 256.0f) << 16) | (b(fE2 * 256.0f) << 8);
    }

    public static float e(float f10, float f11, float f12) {
        if (f12 < 0.0f) {
            f12 += 6.0f;
        }
        if (f12 >= 6.0f) {
            f12 -= 6.0f;
        }
        if (f12 < 1.0f) {
            return r.d(f11, f10, f12, f10);
        }
        if (f12 < 3.0f) {
            return f11;
        }
        return f12 < 4.0f ? r.d(4.0f, f12, f11 - f10, f10) : f10;
    }

    public static void g(o3.g.f0 f0Var, Attributes attributes) throws o3.i {
        for (int i10 = 0; i10 < attributes.getLength(); i10++) {
            String strTrim = attributes.getValue(i10).trim();
            int iB = v8.b(attributes, i10);
            if (iB != 73) {
                switch (iB) {
                    case 52:
                        h hVar = new h(strTrim);
                        HashSet hashSet = new HashSet();
                        while (!hVar.f()) {
                            String strL = hVar.l();
                            if (strL.startsWith("http://www.w3.org/TR/SVG11/feature#")) {
                                hashSet.add(strL.substring(35));
                            } else {
                                hashSet.add("UNSUPPORTED");
                            }
                            hVar.q();
                        }
                        f0Var.e(hashSet);
                        break;
                    case 53:
                        f0Var.j(strTrim);
                        break;
                    case 54:
                        h hVar2 = new h(strTrim);
                        HashSet hashSet2 = new HashSet();
                        while (!hVar2.f()) {
                            hashSet2.add(hVar2.l());
                            hVar2.q();
                        }
                        f0Var.k(hashSet2);
                        break;
                    case 55:
                        ArrayList arrayListR = r(strTrim);
                        f0Var.i(arrayListR != null ? new HashSet(arrayListR) : new HashSet(0));
                        break;
                }
            } else {
                h hVar3 = new h(strTrim);
                HashSet hashSet3 = new HashSet();
                while (!hVar3.f()) {
                    String strL2 = hVar3.l();
                    int iIndexOf = strL2.indexOf(45);
                    if (iIndexOf != -1) {
                        strL2 = strL2.substring(0, iIndexOf);
                    }
                    hashSet3.add(new Locale(strL2, "", "").getLanguage());
                    hVar3.q();
                }
                f0Var.g(hashSet3);
            }
        }
    }

    public static void h(o3.g.k0 k0Var, Attributes attributes) throws o3.i {
        for (int i10 = 0; i10 < attributes.getLength(); i10++) {
            String qName = attributes.getQName(i10);
            if (qName.equals("id") || qName.equals("xml:id")) {
                k0Var.f29457c = attributes.getValue(i10).trim();
                return;
            }
            if (qName.equals("xml:space")) {
                String strTrim = attributes.getValue(i10).trim();
                if ("default".equals(strTrim)) {
                    k0Var.f29458d = Boolean.FALSE;
                    return;
                } else {
                    if (!"preserve".equals(strTrim)) {
                        throw new o3.i(y.e("Invalid value for \"xml:space\" attribute: ", strTrim));
                    }
                    k0Var.f29458d = Boolean.TRUE;
                    return;
                }
            }
        }
    }

    public static void i(o3.g.i iVar, Attributes attributes) throws o3.i {
        for (int i10 = 0; i10 < attributes.getLength(); i10++) {
            String strTrim = attributes.getValue(i10).trim();
            int iB = v8.b(attributes, i10);
            if (iB == 23) {
                iVar.j = A(strTrim);
            } else if (iB != 24) {
                if (iB != 26) {
                    if (iB != 60) {
                        continue;
                    } else {
                        try {
                            iVar.f29450k = o3.g.j.valueOf(strTrim);
                        } catch (IllegalArgumentException unused) {
                            throw new o3.i(a0.a.b("Invalid spreadMethod attribute. \"", strTrim, "\" is not a valid value."));
                        }
                    }
                } else if ("".equals(attributes.getURI(i10)) || "http://www.w3.org/1999/xlink".equals(attributes.getURI(i10))) {
                    iVar.f29451l = strTrim;
                }
            } else if ("objectBoundingBox".equals(strTrim)) {
                iVar.f29449i = Boolean.FALSE;
            } else {
                if (!"userSpaceOnUse".equals(strTrim)) {
                    throw new o3.i("Invalid value for attribute gradientUnits");
                }
                iVar.f29449i = Boolean.TRUE;
            }
        }
    }

    public static void j(o3.g.y yVar, Attributes attributes, String str) throws o3.i {
        for (int i10 = 0; i10 < attributes.getLength(); i10++) {
            if (f.a(attributes.getLocalName(i10)) == f.f29584b) {
                h hVar = new h(attributes.getValue(i10));
                ArrayList arrayList = new ArrayList();
                hVar.q();
                while (!hVar.f()) {
                    float fI = hVar.i();
                    if (Float.isNaN(fI)) {
                        throw new o3.i(a0.a.b("Invalid <", str, "> points attribute. Non-coordinate content found in list."));
                    }
                    hVar.p();
                    float fI2 = hVar.i();
                    if (Float.isNaN(fI2)) {
                        throw new o3.i(a0.a.b("Invalid <", str, "> points attribute. There should be an even number of coordinates."));
                    }
                    hVar.p();
                    arrayList.add(Float.valueOf(fI));
                    arrayList.add(Float.valueOf(fI2));
                }
                yVar.f29515o = new float[arrayList.size()];
                int size = arrayList.size();
                int i11 = 0;
                int i12 = 0;
                while (i12 < size) {
                    Object obj = arrayList.get(i12);
                    i12++;
                    yVar.f29515o[i11] = ((Float) obj).floatValue();
                    i11++;
                }
            }
        }
    }

    public static void k(o3.g.k0 k0Var, Attributes attributes) throws o3.i {
        for (int i10 = 0; i10 < attributes.getLength(); i10++) {
            String strTrim = attributes.getValue(i10).trim();
            if (strTrim.length() != 0) {
                int iB = v8.b(attributes, i10);
                if (iB == 0) {
                    o3.b.c cVar = new o3.b.c(strTrim);
                    ArrayList arrayList = null;
                    while (!cVar.f()) {
                        String strL = cVar.l();
                        if (strL != null) {
                            if (arrayList == null) {
                                arrayList = new ArrayList();
                            }
                            arrayList.add(strL);
                            cVar.q();
                        }
                    }
                    k0Var.f29461g = arrayList;
                } else if (iB != 72) {
                    if (k0Var.f29459e == null) {
                        k0Var.f29459e = new o3.g.d0();
                    }
                    E(k0Var.f29459e, attributes.getLocalName(i10), attributes.getValue(i10).trim());
                } else {
                    h hVar = new h(strTrim.replaceAll("/\\*.*?\\*/", ""));
                    while (true) {
                        String strM = hVar.m(':', false);
                        hVar.q();
                        if (!hVar.d(':')) {
                            break;
                        }
                        hVar.q();
                        String strM2 = hVar.m(';', true);
                        if (strM2 == null) {
                            break;
                        }
                        hVar.q();
                        if (hVar.f() || hVar.d(';')) {
                            if (k0Var.f29460f == null) {
                                k0Var.f29460f = new o3.g.d0();
                            }
                            E(k0Var.f29460f, strM, strM2);
                            hVar.q();
                        }
                    }
                }
            }
        }
    }

    public static void l(o3.g.z0 z0Var, Attributes attributes) throws o3.i {
        for (int i10 = 0; i10 < attributes.getLength(); i10++) {
            String strTrim = attributes.getValue(i10).trim();
            int iB = v8.b(attributes, i10);
            if (iB == 9) {
                z0Var.f29521p = u(strTrim);
            } else if (iB == 10) {
                z0Var.f29522q = u(strTrim);
            } else if (iB == 82) {
                z0Var.f29519n = u(strTrim);
            } else if (iB == 83) {
                z0Var.f29520o = u(strTrim);
            }
        }
    }

    public static void m(o3.g.m mVar, Attributes attributes) throws o3.i {
        for (int i10 = 0; i10 < attributes.getLength(); i10++) {
            if (f.a(attributes.getLocalName(i10)) == f.f29585c) {
                mVar.l(A(attributes.getValue(i10)));
            }
        }
    }

    public static void n(o3.g.q0 q0Var, Attributes attributes) throws o3.i {
        for (int i10 = 0; i10 < attributes.getLength(); i10++) {
            String strTrim = attributes.getValue(i10).trim();
            int iB = v8.b(attributes, i10);
            if (iB == 48) {
                y(q0Var, strTrim);
            } else if (iB != 80) {
                continue;
            } else {
                h hVar = new h(strTrim);
                hVar.q();
                float fI = hVar.i();
                hVar.p();
                float fI2 = hVar.i();
                hVar.p();
                float fI3 = hVar.i();
                hVar.p();
                float fI4 = hVar.i();
                if (Float.isNaN(fI) || Float.isNaN(fI2) || Float.isNaN(fI3) || Float.isNaN(fI4)) {
                    throw new o3.i("Invalid viewBox definition - should have four numbers");
                }
                if (fI3 < 0.0f) {
                    throw new o3.i("Invalid viewBox. width cannot be negative");
                }
                if (fI4 < 0.0f) {
                    throw new o3.i("Invalid viewBox. height cannot be negative");
                }
                q0Var.f29492o = new o3.g.a(fI, fI2, fI3, fI4);
            }
        }
    }

    public static o3.g.e o(String str) throws o3.i {
        long j;
        int i10;
        if (str.charAt(0) == '#') {
            int length = str.length();
            o3.c cVar = null;
            if (1 < length) {
                long j10 = 0;
                int i11 = 1;
                while (true) {
                    if (i11 < length) {
                        char cCharAt = str.charAt(i11);
                        if (cCharAt < '0' || cCharAt > '9') {
                            if (cCharAt >= 'A' && cCharAt <= 'F') {
                                j = j10 * 16;
                                i10 = cCharAt - 'A';
                            } else if (cCharAt >= 'a' && cCharAt <= 'f') {
                                j = j10 * 16;
                                i10 = cCharAt - 'a';
                            }
                            j10 = j + ((long) i10) + 10;
                        } else {
                            j10 = (j10 * 16) + ((long) (cCharAt - '0'));
                        }
                        if (j10 <= 4294967295L) {
                            i11++;
                        }
                    }
                    if (i11 != 1) {
                        cVar = new o3.c(i11, j10);
                    }
                }
            }
            if (cVar == null) {
                throw new o3.i("Bad hex colour value: ".concat(str));
            }
            long j11 = cVar.f29312b;
            int i12 = cVar.f29311a;
            if (i12 == 4) {
                int i13 = (int) j11;
                int i14 = i13 & 3840;
                int i15 = i13 & ct.f14579i;
                int i16 = i13 & 15;
                return new o3.g.e(i16 | (i14 << 8) | (-16777216) | (i14 << 12) | (i15 << 8) | (i15 << 4) | (i16 << 4));
            }
            if (i12 != 5) {
                if (i12 == 7) {
                    return new o3.g.e(((int) j11) | (-16777216));
                }
                if (i12 != 9) {
                    throw new o3.i("Bad hex colour value: ".concat(str));
                }
                int i17 = (int) j11;
                return new o3.g.e((i17 >>> 8) | (i17 << 24));
            }
            int i18 = (int) j11;
            int i19 = 61440 & i18;
            int i20 = i18 & 3840;
            int i21 = i18 & ct.f14579i;
            int i22 = i18 & 15;
            return new o3.g.e((i22 << 24) | (i22 << 28) | (i19 << 8) | (i19 << 4) | (i20 << 4) | i20 | i21 | (i21 >> 4));
        }
        String lowerCase = str.toLowerCase(Locale.US);
        boolean zStartsWith = lowerCase.startsWith("rgba(");
        if (zStartsWith || lowerCase.startsWith("rgb(")) {
            h hVar = new h(str.substring(zStartsWith ? 5 : 4));
            hVar.q();
            float fI = hVar.i();
            if (!Float.isNaN(fI) && hVar.d('%')) {
                fI = (fI * 256.0f) / 100.0f;
            }
            float fC = hVar.c(fI);
            if (!Float.isNaN(fC) && hVar.d('%')) {
                fC = (fC * 256.0f) / 100.0f;
            }
            float fC2 = hVar.c(fC);
            if (!Float.isNaN(fC2) && hVar.d('%')) {
                fC2 = (fC2 * 256.0f) / 100.0f;
            }
            if (!zStartsWith) {
                hVar.q();
                if (Float.isNaN(fC2) || !hVar.d(')')) {
                    throw new o3.i("Bad rgb() colour value: ".concat(str));
                }
                return new o3.g.e((b(fI) << 16) | (-16777216) | (b(fC) << 8) | b(fC2));
            }
            float fC3 = hVar.c(fC2);
            hVar.q();
            if (Float.isNaN(fC3) || !hVar.d(')')) {
                throw new o3.i("Bad rgba() colour value: ".concat(str));
            }
            return new o3.g.e((b(fC3 * 256.0f) << 24) | (b(fI) << 16) | (b(fC) << 8) | b(fC2));
        }
        boolean zStartsWith2 = lowerCase.startsWith("hsla(");
        if (!zStartsWith2 && !lowerCase.startsWith("hsl(")) {
            Integer num = (Integer) b.f29579a.get(lowerCase);
            if (num != null) {
                return new o3.g.e(num.intValue());
            }
            throw new o3.i("Invalid colour keyword: ".concat(lowerCase));
        }
        h hVar2 = new h(str.substring(zStartsWith2 ? 5 : 4));
        hVar2.q();
        float fI2 = hVar2.i();
        float fC4 = hVar2.c(fI2);
        if (!Float.isNaN(fC4)) {
            hVar2.d('%');
        }
        float fC5 = hVar2.c(fC4);
        if (!Float.isNaN(fC5)) {
            hVar2.d('%');
        }
        if (!zStartsWith2) {
            hVar2.q();
            if (Float.isNaN(fC5) || !hVar2.d(')')) {
                throw new o3.i("Bad hsl() colour value: ".concat(str));
            }
            return new o3.g.e(d(fI2, fC4, fC5) | (-16777216));
        }
        float fC6 = hVar2.c(fC5);
        hVar2.q();
        if (Float.isNaN(fC6) || !hVar2.d(')')) {
            throw new o3.i("Bad hsla() colour value: ".concat(str));
        }
        return new o3.g.e((b(fC6 * 256.0f) << 24) | d(fI2, fC4, fC5));
    }

    public static float p(int i10, String str) throws o3.i {
        float fA = new o3.d().a(0, i10, str);
        if (Float.isNaN(fA)) {
            throw new o3.i(y.e("Invalid float value: ", str));
        }
        return fA;
    }

    public static float q(String str) throws o3.i {
        int length = str.length();
        if (length != 0) {
            return p(length, str);
        }
        throw new o3.i("Invalid float value (empty string)");
    }

    public static ArrayList r(String str) {
        h hVar = new h(str);
        ArrayList arrayList = null;
        do {
            String strK = hVar.k();
            if (strK == null) {
                strK = hVar.m(',', true);
            }
            if (strK == null) {
                return arrayList;
            }
            if (arrayList == null) {
                arrayList = new ArrayList();
            }
            arrayList.add(strK);
            hVar.p();
        } while (!hVar.f());
        return arrayList;
    }

    public static String s(String str) {
        if (!str.equals("none") && str.startsWith("url(")) {
            return str.endsWith(")") ? str.substring(4, str.length() - 1).trim() : str.substring(4).trim();
        }
        return null;
    }

    public static o3.g.o t(String str) throws o3.i {
        o3.g.c1 c1VarValueOf;
        if (str.length() == 0) {
            throw new o3.i("Invalid length value (empty string)");
        }
        int length = str.length();
        char cCharAt = str.charAt(length - 1);
        if (cCharAt == '%') {
            length--;
            c1VarValueOf = o3.g.c1.f29361e;
        } else if (length > 2 && Character.isLetter(cCharAt) && Character.isLetter(str.charAt(length - 2))) {
            length -= 2;
            try {
                c1VarValueOf = o3.g.c1.valueOf(str.substring(length).toLowerCase(Locale.US));
            } catch (IllegalArgumentException unused) {
                throw new o3.i("Invalid length unit specifier: ".concat(str));
            }
        } else {
            c1VarValueOf = o3.g.c1.f29357a;
        }
        try {
            return new o3.g.o(p(length, str), c1VarValueOf);
        } catch (NumberFormatException e10) {
            throw new o3.i("Invalid length value: ".concat(str), e10);
        }
    }

    public static ArrayList u(String str) throws o3.i {
        String str2;
        if (str.length() == 0) {
            throw new o3.i("Invalid length list (empty string)");
        }
        ArrayList arrayList = new ArrayList(1);
        h hVar = new h(str);
        hVar.q();
        while (!hVar.f()) {
            float fI = hVar.i();
            if (Float.isNaN(fI)) {
                StringBuilder sb2 = new StringBuilder("Invalid length list value: ");
                int i10 = hVar.f29596b;
                while (true) {
                    boolean zF = hVar.f();
                    str2 = hVar.f29595a;
                    if (zF || h.g(str2.charAt(hVar.f29596b))) {
                        break;
                    }
                    hVar.f29596b++;
                }
                String strSubstring = str2.substring(i10, hVar.f29596b);
                hVar.f29596b = i10;
                sb2.append(strSubstring);
                throw new o3.i(sb2.toString());
            }
            o3.g.c1 c1VarN = hVar.n();
            if (c1VarN == null) {
                c1VarN = o3.g.c1.f29357a;
            }
            arrayList.add(new o3.g.o(fI, c1VarN));
            hVar.p();
        }
        return arrayList;
    }

    public static o3.g.o v(h hVar) {
        return hVar.e("auto") ? new o3.g.o(0.0f) : hVar.j();
    }

    public static Float w(String str) {
        try {
            float fQ = q(str);
            if (fQ < 0.0f) {
                fQ = 0.0f;
            } else if (fQ > 1.0f) {
                fQ = 1.0f;
            }
            return Float.valueOf(fQ);
        } catch (o3.i unused) {
            return null;
        }
    }

    public static o3.g.n0 x(String str) {
        boolean zStartsWith = str.startsWith("url(");
        o3.g.n0 n0VarO = o3.g.e.f29429c;
        o3.g.f fVar = o3.g.f.f29435a;
        o3.g.n0 n0Var = null;
        if (!zStartsWith) {
            if (str.equals("none")) {
                return n0VarO;
            }
            if (str.equals("currentColor")) {
                return fVar;
            }
            try {
                return o(str);
            } catch (o3.i unused) {
                return null;
            }
        }
        int iIndexOf = str.indexOf(")");
        if (iIndexOf == -1) {
            return new o3.g.t(str.substring(4).trim(), null);
        }
        String strTrim = str.substring(4, iIndexOf).trim();
        String strTrim2 = str.substring(iIndexOf + 1).trim();
        if (strTrim2.length() > 0) {
            if (!strTrim2.equals("none")) {
                if (strTrim2.equals("currentColor")) {
                    n0VarO = fVar;
                } else {
                    try {
                        n0VarO = o(strTrim2);
                    } catch (o3.i unused2) {
                        n0VarO = null;
                    }
                }
            }
            n0Var = n0VarO;
        }
        return new o3.g.t(strTrim, n0Var);
    }

    public static void y(o3.g.o0 o0Var, String str) throws o3.i {
        o3.e.b bVar;
        h hVar = new h(str);
        hVar.q();
        String strL = hVar.l();
        if ("defer".equals(strL)) {
            hVar.q();
            strL = hVar.l();
        }
        o3.e.a aVar = (o3.e.a) a.f29578a.get(strL);
        hVar.q();
        if (hVar.f()) {
            bVar = null;
        } else {
            String strL2 = hVar.l();
            strL2.getClass();
            if (strL2.equals("meet")) {
                bVar = o3.e.b.f29330a;
            } else {
                if (!strL2.equals("slice")) {
                    throw new o3.i("Invalid preserveAspectRatio definition: ".concat(str));
                }
                bVar = o3.e.b.f29331b;
            }
        }
        o0Var.f29477n = new o3.e(aVar, bVar);
    }

    public static HashMap z(h hVar) {
        HashMap map = new HashMap();
        hVar.q();
        String strM = hVar.m('=', false);
        while (strM != null) {
            hVar.d('=');
            map.put(strM, hVar.k());
            hVar.q();
            strM = hVar.m('=', false);
        }
        return map;
    }

    public final void B(InputStream inputStream) throws o3.i {
        try {
            SAXParserFactory sAXParserFactoryNewInstance = SAXParserFactory.newInstance();
            sAXParserFactoryNewInstance.setFeature("http://xml.org/sax/features/external-general-entities", false);
            sAXParserFactoryNewInstance.setFeature("http://xml.org/sax/features/external-parameter-entities", false);
            XMLReader xMLReader = sAXParserFactoryNewInstance.newSAXParser().getXMLReader();
            e eVar = new e();
            xMLReader.setContentHandler(eVar);
            xMLReader.setProperty("http://xml.org/sax/properties/lexical-handler", eVar);
            xMLReader.parse(new InputSource(inputStream));
        } catch (IOException e10) {
            throw new o3.i("Stream error", e10);
        } catch (ParserConfigurationException e11) {
            throw new o3.i("XML parser problem", e11);
        } catch (SAXException e12) {
            throw new o3.i("SVG parse error", e12);
        }
    }

    public final void C(InputStream inputStream) throws o3.i {
        try {
            try {
                XmlPullParser xmlPullParserNewPullParser = Xml.newPullParser();
                i iVar = new i();
                iVar.f29599a = xmlPullParserNewPullParser;
                xmlPullParserNewPullParser.setFeature("http://xmlpull.org/v1/doc/features.html#process-docdecl", false);
                xmlPullParserNewPullParser.setFeature("http://xmlpull.org/v1/doc/features.html#process-namespaces", true);
                xmlPullParserNewPullParser.setInput(inputStream, null);
                for (int eventType = xmlPullParserNewPullParser.getEventType(); eventType != 1; eventType = xmlPullParserNewPullParser.nextToken()) {
                    if (eventType == 0) {
                        this.f29569a = new o3.g();
                    } else if (eventType == 8) {
                        xmlPullParserNewPullParser.getText();
                        h hVar = new h(xmlPullParserNewPullParser.getText());
                        String strL = hVar.l();
                        z(hVar);
                        strL.equals("xml-stylesheet");
                    } else if (eventType == 10) {
                        if (this.f29569a.f29335a == null && xmlPullParserNewPullParser.getText().contains("<!ENTITY ")) {
                            try {
                                inputStream.reset();
                                B(inputStream);
                                return;
                            } catch (IOException unused) {
                                Log.w("SVGParser", "Detected internal entity definitions, but could not parse them.");
                                return;
                            }
                        }
                    } else if (eventType == 2) {
                        String name = xmlPullParserNewPullParser.getName();
                        if (xmlPullParserNewPullParser.getPrefix() != null) {
                            name = xmlPullParserNewPullParser.getPrefix() + ':' + name;
                        }
                        F(xmlPullParserNewPullParser.getNamespace(), xmlPullParserNewPullParser.getName(), name, iVar);
                    } else if (eventType == 3) {
                        String name2 = xmlPullParserNewPullParser.getName();
                        if (xmlPullParserNewPullParser.getPrefix() != null) {
                            name2 = xmlPullParserNewPullParser.getPrefix() + ':' + name2;
                        }
                        c(xmlPullParserNewPullParser.getNamespace(), xmlPullParserNewPullParser.getName(), name2);
                    } else if (eventType == 4) {
                        int[] iArr = new int[2];
                        H(xmlPullParserNewPullParser.getTextCharacters(iArr), iArr[0], iArr[1]);
                    } else if (eventType == 5) {
                        G(xmlPullParserNewPullParser.getText());
                    }
                }
            } catch (IOException e10) {
                throw new o3.i("Stream error", e10);
            }
        } catch (XmlPullParserException e11) {
            throw new o3.i("XML parser problem", e11);
        }
    }

    /* JADX WARN: Code duplicated, block: B:113:0x030e  */
    /* JADX WARN: Code duplicated, block: B:116:0x0315  */
    /* JADX WARN: Code duplicated, block: B:149:0x0350 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:153:0x0333 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    public final void D(Attributes attributes) throws o3.i {
        int iIntValue;
        float fI;
        float f10;
        float f11;
        float f12;
        float f13;
        int i10;
        char cCharAt;
        Attributes attributes2 = attributes;
        if (this.f29570b == null) {
            throw new o3.i("Invalid document. Root element must be <svg>");
        }
        o3.g.u uVar = new o3.g.u();
        uVar.f29467a = this.f29569a;
        uVar.f29468b = this.f29570b;
        h(uVar, attributes2);
        k(uVar, attributes2);
        m(uVar, attributes2);
        g(uVar, attributes2);
        int i11 = 0;
        int i12 = 0;
        while (i12 < attributes2.getLength()) {
            String strTrim = attributes2.getValue(i12).trim();
            int iB = v8.b(attributes2, i12);
            if (iB == 13) {
                h hVar = new h(strTrim);
                o3.g.v vVar = new o3.g.v();
                vVar.f29504b = i11;
                vVar.f29506d = i11;
                vVar.f29503a = new byte[8];
                vVar.f29505c = new float[16];
                if (!hVar.f() && ((iIntValue = hVar.h().intValue()) == 77 || iIntValue == 109)) {
                    float f14 = 0.0f;
                    float f15 = 0.0f;
                    float f16 = 0.0f;
                    float f17 = 0.0f;
                    float f18 = 0.0f;
                    float f19 = 0.0f;
                    while (true) {
                        hVar.q();
                        switch (iIntValue) {
                            case 65:
                            case 97:
                                float fI2 = hVar.i();
                                float fC = hVar.c(fI2);
                                float f20 = f16;
                                float fC2 = hVar.c(fC);
                                Boolean boolB = hVar.b(Float.valueOf(fC2));
                                Boolean boolB2 = hVar.b(boolB);
                                if (boolB2 == null) {
                                    fI = Float.NaN;
                                } else {
                                    hVar.p();
                                    fI = hVar.i();
                                }
                                float fC3 = hVar.c(fI);
                                if (!Float.isNaN(fC3) && fI2 >= 0.0f && fC >= 0.0f) {
                                    float f21 = fI;
                                    if (iIntValue == 97) {
                                        f10 = f21 + f14;
                                        fC3 += f20;
                                    } else {
                                        f10 = f21;
                                    }
                                    boolean zBooleanValue = boolB.booleanValue();
                                    boolean zBooleanValue2 = boolB2.booleanValue();
                                    float f22 = f10;
                                    vVar.d(fI2, fC, fC2, zBooleanValue, zBooleanValue2, f22, fC3);
                                    f14 = f22;
                                    f15 = f14;
                                    f16 = fC3;
                                    f17 = f16;
                                    hVar.p();
                                    if (hVar.f()) {
                                        i10 = hVar.f29596b;
                                        if (i10 != hVar.f29597c && (((cCharAt = hVar.f29595a.charAt(i10)) >= 'a' && cCharAt <= 'z') || (cCharAt >= 'A' && cCharAt <= 'Z'))) {
                                            iIntValue = hVar.h().intValue();
                                        }
                                        i12 = i12;
                                    }
                                } else {
                                    Log.e("SVGParser", "Bad path coords for " + ((char) iIntValue) + " path segment");
                                }
                                break;
                            case 67:
                            case 99:
                                float fI3 = hVar.i();
                                float fC4 = hVar.c(fI3);
                                float fC5 = hVar.c(fC4);
                                float fC6 = hVar.c(fC5);
                                float fC7 = hVar.c(fC6);
                                float fC8 = hVar.c(fC7);
                                if (!Float.isNaN(fC8)) {
                                    if (iIntValue == 99) {
                                        fC7 += f14;
                                        fC8 += f16;
                                        fI3 += f14;
                                        fC4 += f16;
                                        fC5 += f14;
                                        fC6 += f16;
                                    }
                                    float f23 = fI3;
                                    f11 = fC5;
                                    f12 = fC8;
                                    f17 = fC6;
                                    float f24 = fC4;
                                    f13 = fC7;
                                    vVar.c(f23, f24, f11, f17, f13, f12);
                                    f15 = f11;
                                    f14 = f13;
                                    f16 = f12;
                                    i12 = i12;
                                    hVar.p();
                                    if (hVar.f()) {
                                        i10 = hVar.f29596b;
                                        if (i10 != hVar.f29597c) {
                                            iIntValue = hVar.h().intValue();
                                        }
                                        i12 = i12;
                                    }
                                } else {
                                    Log.e("SVGParser", "Bad path coords for " + ((char) iIntValue) + " path segment");
                                    i12 = i12;
                                }
                                break;
                            case 72:
                            case 104:
                                float fI4 = hVar.i();
                                if (!Float.isNaN(fI4)) {
                                    if (iIntValue == 104) {
                                        fI4 += f14;
                                    }
                                    f14 = fI4;
                                    vVar.e(f14, f16);
                                    i12 = i12;
                                    f15 = f14;
                                    hVar.p();
                                    if (hVar.f()) {
                                        i10 = hVar.f29596b;
                                        if (i10 != hVar.f29597c) {
                                            iIntValue = hVar.h().intValue();
                                        }
                                        i12 = i12;
                                    }
                                } else {
                                    Log.e("SVGParser", "Bad path coords for " + ((char) iIntValue) + " path segment");
                                    i12 = i12;
                                }
                                break;
                            case 76:
                            case 108:
                                float fI5 = hVar.i();
                                float fC9 = hVar.c(fI5);
                                if (!Float.isNaN(fC9)) {
                                    if (iIntValue == 108) {
                                        fI5 += f14;
                                        fC9 += f16;
                                    }
                                    f14 = fI5;
                                    f16 = fC9;
                                    vVar.e(f14, f16);
                                    f15 = f14;
                                    f17 = f16;
                                    hVar.p();
                                    if (hVar.f()) {
                                        i10 = hVar.f29596b;
                                        if (i10 != hVar.f29597c) {
                                            iIntValue = hVar.h().intValue();
                                        }
                                        i12 = i12;
                                    }
                                } else {
                                    Log.e("SVGParser", "Bad path coords for " + ((char) iIntValue) + " path segment");
                                    i12 = i12;
                                }
                                break;
                            case 77:
                            case 109:
                                float fI6 = hVar.i();
                                float fC10 = hVar.c(fI6);
                                if (!Float.isNaN(fC10)) {
                                    if (iIntValue == 109 && vVar.f29504b != 0) {
                                        fI6 += f14;
                                        fC10 += f16;
                                    }
                                    f14 = fI6;
                                    f16 = fC10;
                                    vVar.b(f14, f16);
                                    i12 = i12;
                                    f15 = f14;
                                    f18 = f15;
                                    f17 = f16;
                                    f19 = f17;
                                    iIntValue = iIntValue != 109 ? 76 : 108;
                                    hVar.p();
                                    if (hVar.f()) {
                                        i10 = hVar.f29596b;
                                        if (i10 != hVar.f29597c) {
                                            iIntValue = hVar.h().intValue();
                                        }
                                        i12 = i12;
                                    }
                                } else {
                                    Log.e("SVGParser", "Bad path coords for " + ((char) iIntValue) + " path segment");
                                    i12 = i12;
                                }
                                break;
                            case 81:
                            case 113:
                                float fI7 = hVar.i();
                                float fC11 = hVar.c(fI7);
                                float fC12 = hVar.c(fC11);
                                float fC13 = hVar.c(fC12);
                                if (!Float.isNaN(fC13)) {
                                    if (iIntValue == 113) {
                                        fC12 += f14;
                                        fC13 += f16;
                                        fI7 += f14;
                                        fC11 += f16;
                                    }
                                    f14 = fC12;
                                    f16 = fC13;
                                    vVar.a(fI7, fC11, f14, f16);
                                    i12 = i12;
                                    f15 = fI7;
                                    f17 = fC11;
                                    hVar.p();
                                    if (hVar.f()) {
                                        i10 = hVar.f29596b;
                                        if (i10 != hVar.f29597c) {
                                            iIntValue = hVar.h().intValue();
                                        }
                                        i12 = i12;
                                    }
                                } else {
                                    Log.e("SVGParser", "Bad path coords for " + ((char) iIntValue) + " path segment");
                                    i12 = i12;
                                }
                                break;
                            case 83:
                            case 115:
                                float f25 = (f14 * 2.0f) - f15;
                                float f26 = (2.0f * f16) - f17;
                                float fI8 = hVar.i();
                                float fC14 = hVar.c(fI8);
                                float fC15 = hVar.c(fC14);
                                float fC16 = hVar.c(fC15);
                                if (!Float.isNaN(fC16)) {
                                    if (iIntValue == 115) {
                                        fC15 += f14;
                                        fC16 += f16;
                                        fI8 += f14;
                                        fC14 += f16;
                                    }
                                    f11 = fI8;
                                    f17 = fC14;
                                    f12 = fC16;
                                    f13 = fC15;
                                    vVar.c(f25, f26, f11, f17, f13, f12);
                                    f15 = f11;
                                    f14 = f13;
                                    f16 = f12;
                                    i12 = i12;
                                    hVar.p();
                                    if (hVar.f()) {
                                        i10 = hVar.f29596b;
                                        if (i10 != hVar.f29597c) {
                                            iIntValue = hVar.h().intValue();
                                        }
                                        i12 = i12;
                                    }
                                } else {
                                    Log.e("SVGParser", "Bad path coords for " + ((char) iIntValue) + " path segment");
                                    i12 = i12;
                                }
                                break;
                            case 84:
                            case 116:
                                f15 = (f14 * 2.0f) - f15;
                                f17 = (2.0f * f16) - f17;
                                float fI9 = hVar.i();
                                float fC17 = hVar.c(fI9);
                                if (!Float.isNaN(fC17)) {
                                    if (iIntValue == 116) {
                                        fI9 += f14;
                                        fC17 += f16;
                                    }
                                    f14 = fI9;
                                    f16 = fC17;
                                    vVar.a(f15, f17, f14, f16);
                                    i12 = i12;
                                    hVar.p();
                                    if (hVar.f()) {
                                        i10 = hVar.f29596b;
                                        if (i10 != hVar.f29597c) {
                                            iIntValue = hVar.h().intValue();
                                        }
                                        i12 = i12;
                                    }
                                } else {
                                    Log.e("SVGParser", "Bad path coords for " + ((char) iIntValue) + " path segment");
                                    i12 = i12;
                                }
                                break;
                            case 86:
                            case 118:
                                float fI10 = hVar.i();
                                if (!Float.isNaN(fI10)) {
                                    if (iIntValue == 118) {
                                        fI10 += f16;
                                    }
                                    f16 = fI10;
                                    vVar.e(f14, f16);
                                    f17 = f16;
                                    hVar.p();
                                    if (hVar.f()) {
                                        i10 = hVar.f29596b;
                                        if (i10 != hVar.f29597c) {
                                            iIntValue = hVar.h().intValue();
                                        }
                                        i12 = i12;
                                    }
                                } else {
                                    Log.e("SVGParser", "Bad path coords for " + ((char) iIntValue) + " path segment");
                                    i12 = i12;
                                }
                                break;
                            case 90:
                            case 122:
                                vVar.close();
                                f14 = f18;
                                f15 = f14;
                                f16 = f19;
                                f17 = f16;
                                hVar.p();
                                if (hVar.f()) {
                                    i10 = hVar.f29596b;
                                    if (i10 != hVar.f29597c) {
                                        iIntValue = hVar.h().intValue();
                                    }
                                    i12 = i12;
                                }
                                break;
                            default:
                                i12 = i12;
                                break;
                        }
                    }
                } else {
                    i12 = i12;
                }
                uVar.f29501o = vVar;
            } else {
                if (iB == 43 && q(strTrim) < 0.0f) {
                    throw new o3.i("Invalid <path> element. pathLength cannot be negative");
                }
                i12 = i12;
            }
            i12++;
            attributes2 = attributes;
            i11 = 0;
        }
        this.f29570b.h(uVar);
    }

    public final void F(String str, String str2, String str3, Attributes attributes) throws o3.i {
        boolean z10;
        if (this.f29571c) {
            this.f29572d++;
            return;
        }
        if ("http://www.w3.org/2000/svg".equals(str) || "".equals(str)) {
            g gVar = (g) g.f29593e.get(str2.length() > 0 ? str2 : str3);
            if (gVar == null) {
                gVar = g.f29592d;
            }
            switch (gVar.ordinal()) {
                case 0:
                    o3.g.e0 e0Var = new o3.g.e0();
                    e0Var.f29467a = this.f29569a;
                    e0Var.f29468b = this.f29570b;
                    h(e0Var, attributes);
                    k(e0Var, attributes);
                    g(e0Var, attributes);
                    n(e0Var, attributes);
                    int i10 = 0;
                    while (true) {
                        if (i10 >= attributes.getLength()) {
                            o3.g.i0 i0Var = this.f29570b;
                            if (i0Var == null) {
                                this.f29569a.f29335a = e0Var;
                            } else {
                                i0Var.h(e0Var);
                            }
                            this.f29570b = e0Var;
                            return;
                        }
                        String strTrim = attributes.getValue(i10).trim();
                        int iB = v8.b(attributes, i10);
                        if (iB == 25) {
                            o3.g.o oVarT = t(strTrim);
                            e0Var.f29434s = oVarT;
                            if (oVarT.f()) {
                                throw new o3.i("Invalid <svg> element. height cannot be negative");
                            }
                        } else if (iB != 79) {
                            switch (iB) {
                                case 81:
                                    o3.g.o oVarT2 = t(strTrim);
                                    e0Var.f29433r = oVarT2;
                                    if (oVarT2.f()) {
                                        throw new o3.i("Invalid <svg> element. width cannot be negative");
                                    }
                                    break;
                                    break;
                                case 82:
                                    e0Var.f29431p = t(strTrim);
                                    break;
                                case 83:
                                    e0Var.f29432q = t(strTrim);
                                    break;
                            }
                        } else {
                            continue;
                        }
                        i10++;
                    }
                    break;
                case 1:
                case 7:
                    if (this.f29570b == null) {
                        throw new o3.i("Invalid document. Root element must be <svg>");
                    }
                    o3.g.l lVar = new o3.g.l();
                    lVar.f29467a = this.f29569a;
                    lVar.f29468b = this.f29570b;
                    h(lVar, attributes);
                    k(lVar, attributes);
                    m(lVar, attributes);
                    g(lVar, attributes);
                    this.f29570b.h(lVar);
                    this.f29570b = lVar;
                    return;
                case 2:
                    if (this.f29570b == null) {
                        throw new o3.i("Invalid document. Root element must be <svg>");
                    }
                    o3.g.c cVar = new o3.g.c();
                    cVar.f29467a = this.f29569a;
                    cVar.f29468b = this.f29570b;
                    h(cVar, attributes);
                    k(cVar, attributes);
                    m(cVar, attributes);
                    g(cVar, attributes);
                    int i11 = 0;
                    while (true) {
                        if (i11 >= attributes.getLength()) {
                            this.f29570b.h(cVar);
                            return;
                        }
                        String strTrim2 = attributes.getValue(i11).trim();
                        int iB2 = v8.b(attributes, i11);
                        if (iB2 == 6) {
                            cVar.f29353o = t(strTrim2);
                        } else if (iB2 == 7) {
                            cVar.f29354p = t(strTrim2);
                        } else if (iB2 != 49) {
                            continue;
                        } else {
                            o3.g.o oVarT3 = t(strTrim2);
                            cVar.f29355q = oVarT3;
                            if (oVarT3.f()) {
                                throw new o3.i("Invalid <circle> element. r cannot be negative");
                            }
                        }
                        i11++;
                    }
                    break;
                case 3:
                    if (this.f29570b == null) {
                        throw new o3.i("Invalid document. Root element must be <svg>");
                    }
                    o3.g.d dVar = new o3.g.d();
                    dVar.f29467a = this.f29569a;
                    dVar.f29468b = this.f29570b;
                    h(dVar, attributes);
                    k(dVar, attributes);
                    m(dVar, attributes);
                    g(dVar, attributes);
                    int i12 = 0;
                    while (true) {
                        if (i12 >= attributes.getLength()) {
                            this.f29570b.h(dVar);
                            this.f29570b = dVar;
                            return;
                        }
                        String strTrim3 = attributes.getValue(i12).trim();
                        if (v8.b(attributes, i12) == 3) {
                            if ("objectBoundingBox".equals(strTrim3)) {
                                dVar.f29363o = Boolean.FALSE;
                            } else {
                                if (!"userSpaceOnUse".equals(strTrim3)) {
                                    throw new o3.i("Invalid value for attribute clipPathUnits");
                                }
                                dVar.f29363o = Boolean.TRUE;
                            }
                        }
                        i12++;
                    }
                    break;
                case 4:
                    if (this.f29570b == null) {
                        throw new o3.i("Invalid document. Root element must be <svg>");
                    }
                    o3.g.C0292g c0292g = new o3.g.C0292g();
                    c0292g.f29467a = this.f29569a;
                    c0292g.f29468b = this.f29570b;
                    h(c0292g, attributes);
                    k(c0292g, attributes);
                    m(c0292g, attributes);
                    this.f29570b.h(c0292g);
                    this.f29570b = c0292g;
                    return;
                case 5:
                case 26:
                    this.f29573e = true;
                    this.f29574f = gVar;
                    return;
                case 6:
                    if (this.f29570b == null) {
                        throw new o3.i("Invalid document. Root element must be <svg>");
                    }
                    o3.g.h hVar = new o3.g.h();
                    hVar.f29467a = this.f29569a;
                    hVar.f29468b = this.f29570b;
                    h(hVar, attributes);
                    k(hVar, attributes);
                    m(hVar, attributes);
                    g(hVar, attributes);
                    int i13 = 0;
                    while (true) {
                        if (i13 >= attributes.getLength()) {
                            this.f29570b.h(hVar);
                            return;
                        }
                        String strTrim4 = attributes.getValue(i13).trim();
                        int iB3 = v8.b(attributes, i13);
                        if (iB3 == 6) {
                            hVar.f29440o = t(strTrim4);
                        } else if (iB3 == 7) {
                            hVar.f29441p = t(strTrim4);
                        } else if (iB3 == 56) {
                            o3.g.o oVarT4 = t(strTrim4);
                            hVar.f29442q = oVarT4;
                            if (oVarT4.f()) {
                                throw new o3.i("Invalid <ellipse> element. rx cannot be negative");
                            }
                        } else if (iB3 != 57) {
                            continue;
                        } else {
                            o3.g.o oVarT5 = t(strTrim4);
                            hVar.f29443r = oVarT5;
                            if (oVarT5.f()) {
                                throw new o3.i("Invalid <ellipse> element. ry cannot be negative");
                            }
                        }
                        i13++;
                    }
                    break;
                case 8:
                    if (this.f29570b == null) {
                        throw new o3.i("Invalid document. Root element must be <svg>");
                    }
                    o3.g.n nVar = new o3.g.n();
                    nVar.f29467a = this.f29569a;
                    nVar.f29468b = this.f29570b;
                    h(nVar, attributes);
                    k(nVar, attributes);
                    m(nVar, attributes);
                    g(nVar, attributes);
                    int i14 = 0;
                    while (true) {
                        if (i14 >= attributes.getLength()) {
                            this.f29570b.h(nVar);
                            this.f29570b = nVar;
                            return;
                        }
                        String strTrim5 = attributes.getValue(i14).trim();
                        int iB4 = v8.b(attributes, i14);
                        if (iB4 == 25) {
                            o3.g.o oVarT6 = t(strTrim5);
                            nVar.f29473s = oVarT6;
                            if (oVarT6.f()) {
                                throw new o3.i("Invalid <use> element. height cannot be negative");
                            }
                        } else if (iB4 != 26) {
                            if (iB4 != 48) {
                                switch (iB4) {
                                    case 81:
                                        o3.g.o oVarT7 = t(strTrim5);
                                        nVar.f29472r = oVarT7;
                                        if (oVarT7.f()) {
                                            throw new o3.i("Invalid <use> element. width cannot be negative");
                                        }
                                        break;
                                        break;
                                    case 82:
                                        nVar.f29470p = t(strTrim5);
                                        break;
                                    case 83:
                                        nVar.f29471q = t(strTrim5);
                                        break;
                                }
                            } else {
                                y(nVar, strTrim5);
                            }
                        } else if ("".equals(attributes.getURI(i14)) || "http://www.w3.org/1999/xlink".equals(attributes.getURI(i14))) {
                            nVar.f29469o = strTrim5;
                        }
                        i14++;
                    }
                    break;
                case 9:
                    if (this.f29570b == null) {
                        throw new o3.i("Invalid document. Root element must be <svg>");
                    }
                    o3.g.p pVar = new o3.g.p();
                    pVar.f29467a = this.f29569a;
                    pVar.f29468b = this.f29570b;
                    h(pVar, attributes);
                    k(pVar, attributes);
                    m(pVar, attributes);
                    g(pVar, attributes);
                    for (int i15 = 0; i15 < attributes.getLength(); i15++) {
                        String strTrim6 = attributes.getValue(i15).trim();
                        switch (v8.b(attributes, i15)) {
                            case 84:
                                pVar.f29478o = t(strTrim6);
                                break;
                            case 85:
                                pVar.f29479p = t(strTrim6);
                                break;
                            case 86:
                                pVar.f29480q = t(strTrim6);
                                break;
                            case 87:
                                pVar.f29481r = t(strTrim6);
                                break;
                        }
                    }
                    this.f29570b.h(pVar);
                    return;
                case 10:
                    if (this.f29570b == null) {
                        throw new o3.i("Invalid document. Root element must be <svg>");
                    }
                    o3.g.l0 l0Var = new o3.g.l0();
                    l0Var.f29467a = this.f29569a;
                    l0Var.f29468b = this.f29570b;
                    h(l0Var, attributes);
                    k(l0Var, attributes);
                    i(l0Var, attributes);
                    for (int i16 = 0; i16 < attributes.getLength(); i16++) {
                        String strTrim7 = attributes.getValue(i16).trim();
                        switch (v8.b(attributes, i16)) {
                            case 84:
                                l0Var.f29463m = t(strTrim7);
                                break;
                            case 85:
                                l0Var.f29464n = t(strTrim7);
                                break;
                            case 86:
                                l0Var.f29465o = t(strTrim7);
                                break;
                            case 87:
                                l0Var.f29466p = t(strTrim7);
                                break;
                        }
                    }
                    this.f29570b.h(l0Var);
                    this.f29570b = l0Var;
                    return;
                case 11:
                    if (this.f29570b == null) {
                        throw new o3.i("Invalid document. Root element must be <svg>");
                    }
                    o3.g.q qVar = new o3.g.q();
                    qVar.f29467a = this.f29569a;
                    qVar.f29468b = this.f29570b;
                    h(qVar, attributes);
                    k(qVar, attributes);
                    g(qVar, attributes);
                    n(qVar, attributes);
                    int i17 = 0;
                    while (true) {
                        if (i17 >= attributes.getLength()) {
                            this.f29570b.h(qVar);
                            this.f29570b = qVar;
                            return;
                        }
                        String strTrim8 = attributes.getValue(i17).trim();
                        int iB5 = v8.b(attributes, i17);
                        if (iB5 != 41) {
                            if (iB5 == 50) {
                                qVar.f29488q = t(strTrim8);
                            } else if (iB5 != 51) {
                                switch (iB5) {
                                    case 32:
                                        o3.g.o oVarT8 = t(strTrim8);
                                        qVar.f29491t = oVarT8;
                                        if (oVarT8.f()) {
                                            throw new o3.i("Invalid <marker> element. markerHeight cannot be negative");
                                        }
                                        continue;
                                        break;
                                    case 33:
                                        if (!"strokeWidth".equals(strTrim8)) {
                                            if (!"userSpaceOnUse".equals(strTrim8)) {
                                                throw new o3.i("Invalid value for attribute markerUnits");
                                            }
                                            qVar.f29487p = true;
                                        } else {
                                            qVar.f29487p = false;
                                            continue;
                                        }
                                        break;
                                    case 34:
                                        o3.g.o oVarT9 = t(strTrim8);
                                        qVar.f29490s = oVarT9;
                                        if (oVarT9.f()) {
                                            throw new o3.i("Invalid <marker> element. markerWidth cannot be negative");
                                        }
                                        break;
                                }
                            } else {
                                qVar.f29489r = t(strTrim8);
                            }
                        } else if ("auto".equals(strTrim8)) {
                            qVar.u = Float.valueOf(Float.NaN);
                        } else {
                            qVar.u = Float.valueOf(q(strTrim8));
                        }
                        i17++;
                    }
                    break;
                case 12:
                    if (this.f29570b == null) {
                        throw new o3.i("Invalid document. Root element must be <svg>");
                    }
                    o3.g.r rVar = new o3.g.r();
                    rVar.f29467a = this.f29569a;
                    rVar.f29468b = this.f29570b;
                    h(rVar, attributes);
                    k(rVar, attributes);
                    g(rVar, attributes);
                    int i18 = 0;
                    while (true) {
                        if (i18 >= attributes.getLength()) {
                            this.f29570b.h(rVar);
                            this.f29570b = rVar;
                            return;
                        }
                        String strTrim9 = attributes.getValue(i18).trim();
                        int iB6 = v8.b(attributes, i18);
                        if (iB6 == 25) {
                            o3.g.o oVarT10 = t(strTrim9);
                            rVar.f29496q = oVarT10;
                            if (oVarT10.f()) {
                                throw new o3.i("Invalid <mask> element. height cannot be negative");
                            }
                        } else if (iB6 != 36) {
                            if (iB6 != 37) {
                                switch (iB6) {
                                    case 81:
                                        o3.g.o oVarT11 = t(strTrim9);
                                        rVar.f29495p = oVarT11;
                                        if (oVarT11.f()) {
                                            throw new o3.i("Invalid <mask> element. width cannot be negative");
                                        }
                                        break;
                                        break;
                                    case 82:
                                        t(strTrim9);
                                        break;
                                    case 83:
                                        t(strTrim9);
                                        break;
                                }
                            } else if ("objectBoundingBox".equals(strTrim9)) {
                                rVar.f29493n = Boolean.FALSE;
                            } else {
                                if (!"userSpaceOnUse".equals(strTrim9)) {
                                    throw new o3.i("Invalid value for attribute maskUnits");
                                }
                                rVar.f29493n = Boolean.TRUE;
                            }
                        } else if ("objectBoundingBox".equals(strTrim9)) {
                            rVar.f29494o = Boolean.FALSE;
                        } else {
                            if (!"userSpaceOnUse".equals(strTrim9)) {
                                throw new o3.i("Invalid value for attribute maskContentUnits");
                            }
                            rVar.f29494o = Boolean.TRUE;
                        }
                        i18++;
                    }
                    break;
                case 13:
                    D(attributes);
                    return;
                case 14:
                    if (this.f29570b == null) {
                        throw new o3.i("Invalid document. Root element must be <svg>");
                    }
                    o3.g.x xVar = new o3.g.x();
                    xVar.f29467a = this.f29569a;
                    xVar.f29468b = this.f29570b;
                    h(xVar, attributes);
                    k(xVar, attributes);
                    g(xVar, attributes);
                    n(xVar, attributes);
                    int i19 = 0;
                    while (true) {
                        if (i19 >= attributes.getLength()) {
                            this.f29570b.h(xVar);
                            this.f29570b = xVar;
                            return;
                        }
                        String strTrim10 = attributes.getValue(i19).trim();
                        int iB7 = v8.b(attributes, i19);
                        if (iB7 == 25) {
                            o3.g.o oVarT12 = t(strTrim10);
                            xVar.f29513v = oVarT12;
                            if (oVarT12.f()) {
                                throw new o3.i("Invalid <pattern> element. height cannot be negative");
                            }
                        } else if (iB7 != 26) {
                            switch (iB7) {
                                case 44:
                                    if (!"objectBoundingBox".equals(strTrim10)) {
                                        if (!"userSpaceOnUse".equals(strTrim10)) {
                                            throw new o3.i("Invalid value for attribute patternContentUnits");
                                        }
                                        xVar.f29509q = Boolean.TRUE;
                                    } else {
                                        xVar.f29509q = Boolean.FALSE;
                                    }
                                    break;
                                case 45:
                                    xVar.f29510r = A(strTrim10);
                                    break;
                                case 46:
                                    if (!"objectBoundingBox".equals(strTrim10)) {
                                        if (!"userSpaceOnUse".equals(strTrim10)) {
                                            throw new o3.i("Invalid value for attribute patternUnits");
                                        }
                                        xVar.f29508p = Boolean.TRUE;
                                    } else {
                                        xVar.f29508p = Boolean.FALSE;
                                    }
                                    break;
                                default:
                                    switch (iB7) {
                                        case 81:
                                            o3.g.o oVarT13 = t(strTrim10);
                                            xVar.u = oVarT13;
                                            if (oVarT13.f()) {
                                                throw new o3.i("Invalid <pattern> element. width cannot be negative");
                                            }
                                            break;
                                            break;
                                        case 82:
                                            xVar.f29511s = t(strTrim10);
                                            break;
                                        case 83:
                                            xVar.f29512t = t(strTrim10);
                                            break;
                                    }
                                    break;
                            }
                        } else if ("".equals(attributes.getURI(i19)) || "http://www.w3.org/1999/xlink".equals(attributes.getURI(i19))) {
                            xVar.f29514w = strTrim10;
                        }
                        i19++;
                    }
                    break;
                case 15:
                    if (this.f29570b == null) {
                        throw new o3.i("Invalid document. Root element must be <svg>");
                    }
                    o3.g.z zVar = new o3.g.z();
                    zVar.f29467a = this.f29569a;
                    zVar.f29468b = this.f29570b;
                    h(zVar, attributes);
                    k(zVar, attributes);
                    m(zVar, attributes);
                    g(zVar, attributes);
                    j(zVar, attributes, "polygon");
                    this.f29570b.h(zVar);
                    return;
                case 16:
                    if (this.f29570b == null) {
                        throw new o3.i("Invalid document. Root element must be <svg>");
                    }
                    o3.g.y yVar = new o3.g.y();
                    yVar.f29467a = this.f29569a;
                    yVar.f29468b = this.f29570b;
                    h(yVar, attributes);
                    k(yVar, attributes);
                    m(yVar, attributes);
                    g(yVar, attributes);
                    j(yVar, attributes, "polyline");
                    this.f29570b.h(yVar);
                    return;
                case 17:
                    if (this.f29570b == null) {
                        throw new o3.i("Invalid document. Root element must be <svg>");
                    }
                    o3.g.p0 p0Var = new o3.g.p0();
                    p0Var.f29467a = this.f29569a;
                    p0Var.f29468b = this.f29570b;
                    h(p0Var, attributes);
                    k(p0Var, attributes);
                    i(p0Var, attributes);
                    int i20 = 0;
                    while (true) {
                        if (i20 >= attributes.getLength()) {
                            this.f29570b.h(p0Var);
                            this.f29570b = p0Var;
                            return;
                        }
                        String strTrim11 = attributes.getValue(i20).trim();
                        int iB8 = v8.b(attributes, i20);
                        if (iB8 == 6) {
                            p0Var.f29482m = t(strTrim11);
                        } else if (iB8 == 7) {
                            p0Var.f29483n = t(strTrim11);
                        } else if (iB8 == 11) {
                            p0Var.f29485p = t(strTrim11);
                        } else if (iB8 == 12) {
                            p0Var.f29486q = t(strTrim11);
                        } else if (iB8 != 49) {
                            continue;
                        } else {
                            o3.g.o oVarT14 = t(strTrim11);
                            p0Var.f29484o = oVarT14;
                            if (oVarT14.f()) {
                                throw new o3.i("Invalid <radialGradient> element. r cannot be negative");
                            }
                        }
                        i20++;
                    }
                    break;
                case 18:
                    if (this.f29570b == null) {
                        throw new o3.i("Invalid document. Root element must be <svg>");
                    }
                    o3.g.a0 a0Var = new o3.g.a0();
                    a0Var.f29467a = this.f29569a;
                    a0Var.f29468b = this.f29570b;
                    h(a0Var, attributes);
                    k(a0Var, attributes);
                    m(a0Var, attributes);
                    g(a0Var, attributes);
                    int i21 = 0;
                    while (true) {
                        if (i21 >= attributes.getLength()) {
                            this.f29570b.h(a0Var);
                            return;
                        }
                        String strTrim12 = attributes.getValue(i21).trim();
                        int iB9 = v8.b(attributes, i21);
                        if (iB9 == 25) {
                            o3.g.o oVarT15 = t(strTrim12);
                            a0Var.f29345r = oVarT15;
                            if (oVarT15.f()) {
                                throw new o3.i("Invalid <rect> element. height cannot be negative");
                            }
                        } else if (iB9 == 56) {
                            o3.g.o oVarT16 = t(strTrim12);
                            a0Var.f29346s = oVarT16;
                            if (oVarT16.f()) {
                                throw new o3.i("Invalid <rect> element. rx cannot be negative");
                            }
                        } else if (iB9 != 57) {
                            switch (iB9) {
                                case 81:
                                    o3.g.o oVarT17 = t(strTrim12);
                                    a0Var.f29344q = oVarT17;
                                    if (oVarT17.f()) {
                                        throw new o3.i("Invalid <rect> element. width cannot be negative");
                                    }
                                    break;
                                    break;
                                case 82:
                                    a0Var.f29342o = t(strTrim12);
                                    break;
                                case 83:
                                    a0Var.f29343p = t(strTrim12);
                                    break;
                            }
                        } else {
                            o3.g.o oVarT18 = t(strTrim12);
                            a0Var.f29347t = oVarT18;
                            if (oVarT18.f()) {
                                throw new o3.i("Invalid <rect> element. ry cannot be negative");
                            }
                        }
                        i21++;
                    }
                    break;
                case 19:
                    if (this.f29570b == null) {
                        throw new o3.i("Invalid document. Root element must be <svg>");
                    }
                    o3.g.b0 b0Var = new o3.g.b0();
                    b0Var.f29467a = this.f29569a;
                    b0Var.f29468b = this.f29570b;
                    h(b0Var, attributes);
                    k(b0Var, attributes);
                    this.f29570b.h(b0Var);
                    this.f29570b = b0Var;
                    return;
                case 20:
                    o3.g.i0 i0Var2 = this.f29570b;
                    if (i0Var2 == null) {
                        throw new o3.i("Invalid document. Root element must be <svg>");
                    }
                    if (!(i0Var2 instanceof o3.g.i)) {
                        throw new o3.i("Invalid document. <stop> elements are only valid inside <linearGradient> or <radialGradient> elements.");
                    }
                    o3.g.c0 c0Var = new o3.g.c0();
                    c0Var.f29467a = this.f29569a;
                    c0Var.f29468b = this.f29570b;
                    h(c0Var, attributes);
                    k(c0Var, attributes);
                    int i22 = 0;
                    while (true) {
                        if (i22 >= attributes.getLength()) {
                            this.f29570b.h(c0Var);
                            this.f29570b = c0Var;
                            return;
                        }
                        String strTrim13 = attributes.getValue(i22).trim();
                        if (v8.b(attributes, i22) == 39) {
                            if (strTrim13.length() == 0) {
                                throw new o3.i("Invalid offset value in <stop> (empty string)");
                            }
                            int length = strTrim13.length();
                            if (strTrim13.charAt(strTrim13.length() - 1) == '%') {
                                length--;
                                z10 = true;
                            } else {
                                z10 = false;
                            }
                            try {
                                float fP = p(length, strTrim13);
                                float f10 = 100.0f;
                                if (z10) {
                                    fP /= 100.0f;
                                }
                                if (fP < 0.0f) {
                                    f10 = 0.0f;
                                } else if (fP <= 100.0f) {
                                    f10 = fP;
                                }
                                c0Var.f29356h = Float.valueOf(f10);
                            } catch (NumberFormatException e10) {
                                throw new o3.i("Invalid offset value in <stop>: ".concat(strTrim13), e10);
                            }
                        }
                        i22++;
                    }
                    break;
                case 21:
                    if (this.f29570b == null) {
                        throw new o3.i("Invalid document. Root element must be <svg>");
                    }
                    String str4 = "all";
                    boolean zEquals = true;
                    for (int i23 = 0; i23 < attributes.getLength(); i23++) {
                        String strTrim14 = attributes.getValue(i23).trim();
                        int iB10 = v8.b(attributes, i23);
                        if (iB10 == 38) {
                            str4 = strTrim14;
                        } else if (iB10 == 77) {
                            zEquals = strTrim14.equals("text/css");
                        }
                    }
                    if (zEquals) {
                        o3.b.c cVar2 = new o3.b.c(str4);
                        cVar2.q();
                        ArrayList arrayListC = o3.b.c(cVar2);
                        int size = arrayListC.size();
                        int i24 = 0;
                        while (true) {
                            if (i24 < size) {
                                Object obj = arrayListC.get(i24);
                                i24++;
                                o3.b.e eVar = (o3.b.e) obj;
                                if (eVar == o3.b.e.f29280a || eVar == o3.b.e.f29281b) {
                                    break;
                                }
                            }
                        }
                        this.f29576h = true;
                        return;
                    }
                    this.f29571c = true;
                    this.f29572d = 1;
                    return;
                case 22:
                    if (this.f29570b == null) {
                        throw new o3.i("Invalid document. Root element must be <svg>");
                    }
                    o3.g.r0 r0Var = new o3.g.r0();
                    r0Var.f29467a = this.f29569a;
                    r0Var.f29468b = this.f29570b;
                    h(r0Var, attributes);
                    k(r0Var, attributes);
                    m(r0Var, attributes);
                    g(r0Var, attributes);
                    this.f29570b.h(r0Var);
                    this.f29570b = r0Var;
                    return;
                case 23:
                    if (this.f29570b == null) {
                        throw new o3.i("Invalid document. Root element must be <svg>");
                    }
                    o3.g.s0 s0Var = new o3.g.s0();
                    s0Var.f29467a = this.f29569a;
                    s0Var.f29468b = this.f29570b;
                    h(s0Var, attributes);
                    k(s0Var, attributes);
                    g(s0Var, attributes);
                    n(s0Var, attributes);
                    this.f29570b.h(s0Var);
                    this.f29570b = s0Var;
                    return;
                case 24:
                    if (this.f29570b == null) {
                        throw new o3.i("Invalid document. Root element must be <svg>");
                    }
                    o3.g.v0 v0Var = new o3.g.v0();
                    v0Var.f29467a = this.f29569a;
                    v0Var.f29468b = this.f29570b;
                    h(v0Var, attributes);
                    k(v0Var, attributes);
                    m(v0Var, attributes);
                    g(v0Var, attributes);
                    l(v0Var, attributes);
                    this.f29570b.h(v0Var);
                    this.f29570b = v0Var;
                    return;
                case 25:
                    if (this.f29570b == null) {
                        throw new o3.i("Invalid document. Root element must be <svg>");
                    }
                    o3.g.y0 y0Var = new o3.g.y0();
                    y0Var.f29467a = this.f29569a;
                    y0Var.f29468b = this.f29570b;
                    h(y0Var, attributes);
                    k(y0Var, attributes);
                    g(y0Var, attributes);
                    for (int i25 = 0; i25 < attributes.getLength(); i25++) {
                        String strTrim15 = attributes.getValue(i25).trim();
                        int iB11 = v8.b(attributes, i25);
                        if (iB11 != 26) {
                            if (iB11 == 61) {
                                y0Var.f29517o = t(strTrim15);
                            }
                        } else if ("".equals(attributes.getURI(i25)) || "http://www.w3.org/1999/xlink".equals(attributes.getURI(i25))) {
                            y0Var.f29516n = strTrim15;
                        }
                    }
                    this.f29570b.h(y0Var);
                    this.f29570b = y0Var;
                    o3.g.i0 i0Var3 = y0Var.f29468b;
                    if (i0Var3 instanceof o3.g.a1) {
                        y0Var.f29518p = (o3.g.a1) i0Var3;
                        return;
                    } else {
                        y0Var.f29518p = ((o3.g.w0) i0Var3).d();
                        return;
                    }
                case 27:
                    o3.g.i0 i0Var4 = this.f29570b;
                    if (i0Var4 == null) {
                        throw new o3.i("Invalid document. Root element must be <svg>");
                    }
                    if (!(i0Var4 instanceof o3.g.x0)) {
                        throw new o3.i("Invalid document. <tref> elements are only valid inside <text> or <tspan> elements.");
                    }
                    o3.g.t0 t0Var = new o3.g.t0();
                    t0Var.f29467a = this.f29569a;
                    t0Var.f29468b = this.f29570b;
                    h(t0Var, attributes);
                    k(t0Var, attributes);
                    g(t0Var, attributes);
                    for (int i26 = 0; i26 < attributes.getLength(); i26++) {
                        String strTrim16 = attributes.getValue(i26).trim();
                        if (v8.b(attributes, i26) == 26 && ("".equals(attributes.getURI(i26)) || "http://www.w3.org/1999/xlink".equals(attributes.getURI(i26)))) {
                            t0Var.f29499n = strTrim16;
                        }
                    }
                    this.f29570b.h(t0Var);
                    o3.g.i0 i0Var5 = t0Var.f29468b;
                    if (i0Var5 instanceof o3.g.a1) {
                        t0Var.f29500o = (o3.g.a1) i0Var5;
                        return;
                    } else {
                        t0Var.f29500o = ((o3.g.w0) i0Var5).d();
                        return;
                    }
                case 28:
                    o3.g.i0 i0Var6 = this.f29570b;
                    if (i0Var6 == null) {
                        throw new o3.i("Invalid document. Root element must be <svg>");
                    }
                    if (!(i0Var6 instanceof o3.g.x0)) {
                        throw new o3.i("Invalid document. <tspan> elements are only valid inside <text> or other <tspan> elements.");
                    }
                    o3.g.u0 u0Var = new o3.g.u0();
                    u0Var.f29467a = this.f29569a;
                    u0Var.f29468b = this.f29570b;
                    h(u0Var, attributes);
                    k(u0Var, attributes);
                    g(u0Var, attributes);
                    l(u0Var, attributes);
                    this.f29570b.h(u0Var);
                    this.f29570b = u0Var;
                    o3.g.i0 i0Var7 = u0Var.f29468b;
                    if (i0Var7 instanceof o3.g.a1) {
                        u0Var.f29502r = (o3.g.a1) i0Var7;
                        return;
                    } else {
                        u0Var.f29502r = ((o3.g.w0) i0Var7).d();
                        return;
                    }
                case 29:
                    if (this.f29570b == null) {
                        throw new o3.i("Invalid document. Root element must be <svg>");
                    }
                    o3.g.d1 d1Var = new o3.g.d1();
                    d1Var.f29467a = this.f29569a;
                    d1Var.f29468b = this.f29570b;
                    h(d1Var, attributes);
                    k(d1Var, attributes);
                    m(d1Var, attributes);
                    g(d1Var, attributes);
                    int i27 = 0;
                    while (true) {
                        if (i27 >= attributes.getLength()) {
                            this.f29570b.h(d1Var);
                            this.f29570b = d1Var;
                            return;
                        }
                        String strTrim17 = attributes.getValue(i27).trim();
                        int iB12 = v8.b(attributes, i27);
                        if (iB12 == 25) {
                            o3.g.o oVarT19 = t(strTrim17);
                            d1Var.f29427s = oVarT19;
                            if (oVarT19.f()) {
                                throw new o3.i("Invalid <use> element. height cannot be negative");
                            }
                        } else if (iB12 != 26) {
                            switch (iB12) {
                                case 81:
                                    o3.g.o oVarT20 = t(strTrim17);
                                    d1Var.f29426r = oVarT20;
                                    if (oVarT20.f()) {
                                        throw new o3.i("Invalid <use> element. width cannot be negative");
                                    }
                                    break;
                                    break;
                                case 82:
                                    d1Var.f29424p = t(strTrim17);
                                    break;
                                case 83:
                                    d1Var.f29425q = t(strTrim17);
                                    break;
                            }
                        } else if ("".equals(attributes.getURI(i27)) || "http://www.w3.org/1999/xlink".equals(attributes.getURI(i27))) {
                            d1Var.f29423o = strTrim17;
                        }
                        i27++;
                    }
                    break;
                case 30:
                    if (this.f29570b == null) {
                        throw new o3.i("Invalid document. Root element must be <svg>");
                    }
                    o3.g.e1 e1Var = new o3.g.e1();
                    e1Var.f29467a = this.f29569a;
                    e1Var.f29468b = this.f29570b;
                    h(e1Var, attributes);
                    g(e1Var, attributes);
                    n(e1Var, attributes);
                    this.f29570b.h(e1Var);
                    this.f29570b = e1Var;
                    return;
                default:
                    this.f29571c = true;
                    this.f29572d = 1;
                    return;
            }
        }
    }

    public final void G(String str) throws o3.i {
        if (this.f29571c) {
            return;
        }
        if (this.f29573e) {
            if (this.f29575g == null) {
                this.f29575g = new StringBuilder(str.length());
            }
            this.f29575g.append(str);
        } else if (this.f29576h) {
            if (this.f29577i == null) {
                this.f29577i = new StringBuilder(str.length());
            }
            this.f29577i.append(str);
        } else if (this.f29570b instanceof o3.g.x0) {
            a(str);
        }
    }

    public final void H(char[] cArr, int i10, int i11) throws o3.i {
        if (this.f29571c) {
            return;
        }
        if (this.f29573e) {
            if (this.f29575g == null) {
                this.f29575g = new StringBuilder(i11);
            }
            this.f29575g.append(cArr, i10, i11);
        } else if (this.f29576h) {
            if (this.f29577i == null) {
                this.f29577i = new StringBuilder(i11);
            }
            this.f29577i.append(cArr, i10, i11);
        } else if (this.f29570b instanceof o3.g.x0) {
            a(new String(cArr, i10, i11));
        }
    }

    public final void a(String str) throws o3.i {
        o3.g.g0 g0Var = (o3.g.g0) this.f29570b;
        int size = g0Var.f29436i.size();
        o3.g.m0 m0Var = size == 0 ? null : g0Var.f29436i.get(size - 1);
        if (m0Var instanceof o3.g.b1) {
            o3.g.b1 b1Var = (o3.g.b1) m0Var;
            b1Var.f29352c = a0.a.c(new StringBuilder(), b1Var.f29352c, str);
        } else {
            o3.g.i0 i0Var = this.f29570b;
            o3.g.b1 b1Var2 = new o3.g.b1();
            b1Var2.f29352c = str;
            i0Var.h(b1Var2);
        }
    }

    public final void c(String str, String str2, String str3) throws o3.i {
        if (this.f29571c) {
            int i10 = this.f29572d - 1;
            this.f29572d = i10;
            if (i10 == 0) {
                this.f29571c = false;
            }
        }
        if ("http://www.w3.org/2000/svg".equals(str) || "".equals(str)) {
            if (str2.length() <= 0) {
                str2 = str3;
            }
            g gVar = (g) g.f29593e.get(str2);
            if (gVar == null) {
                gVar = g.f29592d;
            }
            switch (gVar.ordinal()) {
                case 0:
                case 3:
                case 4:
                case 7:
                case 8:
                case 10:
                case 11:
                case 12:
                case 14:
                case 17:
                case 19:
                case 20:
                case 22:
                case 23:
                case 24:
                case 25:
                case 28:
                case 29:
                case 30:
                    this.f29570b = ((o3.g.m0) this.f29570b).f29468b;
                    break;
                case 5:
                case 26:
                    this.f29573e = false;
                    if (this.f29575g != null) {
                        g gVar2 = this.f29574f;
                        if (gVar2 == g.f29591c || gVar2 == g.f29589a) {
                            this.f29569a.getClass();
                        }
                        this.f29575g.setLength(0);
                    }
                    break;
                case 21:
                    StringBuilder sb2 = this.f29577i;
                    if (sb2 != null) {
                        this.f29576h = false;
                        String string = sb2.toString();
                        o3.b bVar = new o3.b();
                        bVar.f29265c = false;
                        bVar.f29263a = o3.b.e.f29281b;
                        bVar.f29264b = o3.b.s.f29308a;
                        o3.g gVar3 = this.f29569a;
                        o3.b.c cVar = new o3.b.c(string);
                        cVar.q();
                        gVar3.f29336b.b(bVar.e(cVar));
                        this.f29577i.setLength(0);
                    }
                    break;
            }
        }
    }

    public final o3.g f(InputStream inputStream) throws o3.i {
        if (!inputStream.markSupported()) {
            inputStream = new BufferedInputStream(inputStream);
        }
        try {
            inputStream.mark(3);
            int i10 = inputStream.read() + (inputStream.read() << 8);
            inputStream.reset();
            if (i10 == 35615) {
                inputStream = new BufferedInputStream(new GZIPInputStream(inputStream));
            }
        } catch (IOException unused) {
        }
        try {
            inputStream.mark(4096);
            C(inputStream);
            return this.f29569a;
        } finally {
            try {
                inputStream.close();
            } catch (IOException unused2) {
                Log.e("SVGParser", "Exception thrown closing input stream");
            }
        }
    }
}
