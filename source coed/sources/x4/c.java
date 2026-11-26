package x4;

import a0.g;
import android.text.Layout;
import android.util.Log;
import android.util.Pair;
import androidx.appcompat.widget.y;
import b5.n;
import b5.r;
import c4.b0;
import com.huawei.openalliance.ad.ppskit.constant.di;
import com.huawei.openalliance.ad.ppskit.db.bean.TemplateStyleRecord;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedList;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import org.xmlpull.v1.XmlPullParserFactory;

/* JADX INFO: loaded from: classes.dex */
public final class c implements u4.f {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Pattern f36679b = Pattern.compile("^([0-9][0-9]+):([0-9][0-9]):([0-9][0-9])(?:(\\.[0-9]+)|:([0-9][0-9])(?:\\.([0-9]+))?)?$");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Pattern f36680c = Pattern.compile("^([0-9]+(?:\\.[0-9]+)?)(h|m|s|ms|f|t)$");

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Pattern f36681d = Pattern.compile("^(([0-9]*.)?[0-9]+)(px|em|%)$");

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Pattern f36682e = Pattern.compile("^(\\d+\\.?\\d*?)% (\\d+\\.?\\d*?)%$");

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final a f36683f = new a(1, 30.0f, 1);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final XmlPullParserFactory f36684a;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final float f36685a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f36686b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f36687c;

        public a(int i10, float f10, int i11) {
            this.f36685a = f10;
            this.f36686b = i10;
            this.f36687c = i11;
        }
    }

    public c() {
        try {
            XmlPullParserFactory xmlPullParserFactoryNewInstance = XmlPullParserFactory.newInstance();
            this.f36684a = xmlPullParserFactoryNewInstance;
            xmlPullParserFactoryNewInstance.setNamespaceAware(true);
        } catch (XmlPullParserException e10) {
            throw new RuntimeException("Couldn't create XmlPullParserFactory instance", e10);
        }
    }

    public static e c(e eVar) {
        return eVar == null ? new e() : eVar;
    }

    public static boolean d(String str) {
        return str.equals("tt") || str.equals("head") || str.equals(di.aq) || str.equals("div") || str.equals("p") || str.equals("span") || str.equals("br") || str.equals(TemplateStyleRecord.STYLE) || str.equals("styling") || str.equals("layout") || str.equals("region") || str.equals("metadata") || str.equals("smpte:image") || str.equals("smpte:data") || str.equals("smpte:information");
    }

    public static void e(String str, e eVar) throws b0 {
        Matcher matcher;
        String[] strArrSplit = str.split("\\s+");
        int length = strArrSplit.length;
        Pattern pattern = f36681d;
        if (length == 1) {
            matcher = pattern.matcher(str);
        } else {
            if (strArrSplit.length != 2) {
                throw new b0(g.c(new StringBuilder("Invalid number of entries for fontSize: "), strArrSplit.length, "."));
            }
            matcher = pattern.matcher(strArrSplit[1]);
            Log.w("TtmlParser", "Multiple values in fontSize attribute. Picking the second value for vertical font size and ignoring the first.");
        }
        if (!matcher.matches()) {
            throw new b0(a0.a.b("Invalid expression for fontSize: '", str, "'."));
        }
        String strGroup = matcher.group(3);
        strGroup.getClass();
        switch (strGroup) {
            case "%":
                eVar.j = 3;
                break;
            case "em":
                eVar.j = 2;
                break;
            case "px":
                eVar.j = 1;
                break;
            default:
                throw new b0(a0.a.b("Invalid unit for fontSize: '", strGroup, "'."));
        }
        eVar.f36701k = Float.valueOf(matcher.group(1)).floatValue();
    }

    public static a f(XmlPullParser xmlPullParser) throws b0 {
        float f10;
        String attributeValue = xmlPullParser.getAttributeValue("http://www.w3.org/ns/ttml#parameter", "frameRate");
        int i10 = attributeValue != null ? Integer.parseInt(attributeValue) : 30;
        String attributeValue2 = xmlPullParser.getAttributeValue("http://www.w3.org/ns/ttml#parameter", "frameRateMultiplier");
        if (attributeValue2 != null) {
            String[] strArrSplit = attributeValue2.split(" ");
            if (strArrSplit.length != 2) {
                throw new b0("frameRateMultiplier doesn't have 2 parts");
            }
            f10 = Integer.parseInt(strArrSplit[0]) / Integer.parseInt(strArrSplit[1]);
        } else {
            f10 = 1.0f;
        }
        a aVar = f36683f;
        int i11 = aVar.f36686b;
        String attributeValue3 = xmlPullParser.getAttributeValue("http://www.w3.org/ns/ttml#parameter", "subFrameRate");
        if (attributeValue3 != null) {
            i11 = Integer.parseInt(attributeValue3);
        }
        int i12 = aVar.f36687c;
        String attributeValue4 = xmlPullParser.getAttributeValue("http://www.w3.org/ns/ttml#parameter", "tickRate");
        if (attributeValue4 != null) {
            i12 = Integer.parseInt(attributeValue4);
        }
        return new a(i11, i10 * f10, i12);
    }

    /* JADX WARN: Code duplicated, block: B:35:0x00cd  */
    public static void g(XmlPullParser xmlPullParser, HashMap map, HashMap map2) throws XmlPullParserException, IOException {
        float f10;
        float f11;
        float f12;
        do {
            xmlPullParser.next();
            if (n.c(xmlPullParser, TemplateStyleRecord.STYLE)) {
                String strA = n.a(xmlPullParser, TemplateStyleRecord.STYLE);
                e eVarI = i(xmlPullParser, new e());
                if (strA != null) {
                    for (String str : strA.split("\\s+")) {
                        eVarI.a((e) map.get(str));
                    }
                }
                String str2 = eVarI.f36702l;
                if (str2 != null) {
                    map.put(str2, eVarI);
                }
            } else if (n.c(xmlPullParser, "region")) {
                String strA2 = n.a(xmlPullParser, "id");
                String strA3 = n.a(xmlPullParser, "origin");
                String strA4 = n.a(xmlPullParser, "extent");
                Pair pair = null;
                if (strA3 != null && strA2 != null) {
                    Pattern pattern = f36682e;
                    Matcher matcher = pattern.matcher(strA3);
                    if (matcher.matches()) {
                        try {
                            f10 = Float.parseFloat(matcher.group(1)) / 100.0f;
                            f11 = Float.parseFloat(matcher.group(2)) / 100.0f;
                        } catch (NumberFormatException e10) {
                            Log.w("TtmlParser", "Ignoring region with malformed origin: '" + strA3 + "'", e10);
                            f11 = Float.MIN_VALUE;
                            f10 = Float.MIN_VALUE;
                        }
                    } else {
                        f11 = Float.MIN_VALUE;
                        f10 = Float.MIN_VALUE;
                    }
                    if (strA4 != null) {
                        Matcher matcher2 = pattern.matcher(strA4);
                        if (matcher2.matches()) {
                            try {
                                f12 = Float.parseFloat(matcher2.group(1)) / 100.0f;
                            } catch (NumberFormatException e11) {
                                Log.w("TtmlParser", "Ignoring malformed region extent: '" + strA4 + "'", e11);
                                f12 = Float.MIN_VALUE;
                            }
                        } else {
                            f12 = Float.MIN_VALUE;
                        }
                    } else {
                        f12 = Float.MIN_VALUE;
                    }
                    if (f10 != Float.MIN_VALUE) {
                        pair = new Pair(strA2, new d(f10, f11, f12, 0));
                    }
                }
                if (pair != null) {
                    map2.put(pair.first, pair.second);
                }
            }
        } while (!n.b(xmlPullParser, "head"));
    }

    public static b h(XmlPullParser xmlPullParser, b bVar, HashMap map, a aVar) throws b0 {
        long j;
        int attributeCount = xmlPullParser.getAttributeCount();
        e eVarI = i(xmlPullParser, null);
        String[] strArr = null;
        long j10 = 0;
        long j11 = -1;
        long j12 = -1;
        String str = "";
        for (int i10 = 0; i10 < attributeCount; i10++) {
            String attributeName = xmlPullParser.getAttributeName(i10);
            String attributeValue = xmlPullParser.getAttributeValue(i10);
            if ("begin".equals(attributeName)) {
                j11 = j(attributeValue, aVar);
            } else if ("end".equals(attributeName)) {
                j12 = j(attributeValue, aVar);
            } else if ("dur".equals(attributeName)) {
                j10 = j(attributeValue, aVar);
            } else if (TemplateStyleRecord.STYLE.equals(attributeName)) {
                String[] strArrSplit = attributeValue.split("\\s+");
                if (strArrSplit.length > 0) {
                    strArr = strArrSplit;
                }
            } else {
                if ("region".equals(attributeName)) {
                    if (map.containsKey(attributeValue)) {
                        str = attributeValue;
                    }
                }
            }
        }
        if (bVar != null) {
            long j13 = bVar.f36672d;
            if (j13 != -1) {
                if (j11 != -1) {
                    j11 += j13;
                }
                if (j12 != -1) {
                    j12 += j13;
                }
            }
        }
        if (j12 != -1) {
            j = j12;
        } else {
            if (j10 > 0) {
                j12 = j11 + j10;
            } else if (bVar != null) {
                long j14 = bVar.f36673e;
                if (j14 != -1) {
                    j = j14;
                }
            }
            j = j12;
        }
        return new b(xmlPullParser.getName(), null, j11, j, eVarI, strArr, str);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:67:0x012e  */
    /* JADX WARN: Code duplicated, block: B:6:0x001f  */
    /* JADX WARN: Code duplicated, block: B:95:0x0193  */
    public static e i(XmlPullParser xmlPullParser, e eVar) {
        byte b10;
        String lowerCase;
        int attributeCount = xmlPullParser.getAttributeCount();
        for (int i10 = 0; i10 < attributeCount; i10++) {
            String attributeValue = xmlPullParser.getAttributeValue(i10);
            String attributeName = xmlPullParser.getAttributeName(i10);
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
                case "color":
                    b10 = 6;
                    break;
                case "fontSize":
                    b10 = 7;
                    break;
                case "backgroundColor":
                    b10 = 8;
                    break;
                default:
                    b10 = -1;
                    break;
            }
            switch (b10) {
                case 0:
                    eVar = c(eVar);
                    eVar.f36700i = "italic".equalsIgnoreCase(attributeValue) ? 2 : 0;
                    break;
                case 1:
                    eVar = c(eVar);
                    eVar.f36692a = attributeValue;
                    break;
                case 2:
                    int i11 = r.f4539a;
                    lowerCase = attributeValue != null ? attributeValue.toLowerCase(Locale.US) : null;
                    lowerCase.getClass();
                    switch (lowerCase) {
                        case "center":
                            eVar = c(eVar);
                            eVar.f36703m = Layout.Alignment.ALIGN_CENTER;
                            break;
                        case "end":
                            eVar = c(eVar);
                            eVar.f36703m = Layout.Alignment.ALIGN_OPPOSITE;
                            break;
                        case "left":
                            eVar = c(eVar);
                            eVar.f36703m = Layout.Alignment.ALIGN_NORMAL;
                            break;
                        case "right":
                            eVar = c(eVar);
                            eVar.f36703m = Layout.Alignment.ALIGN_OPPOSITE;
                            break;
                        case "start":
                            eVar = c(eVar);
                            eVar.f36703m = Layout.Alignment.ALIGN_NORMAL;
                            break;
                    }
                    break;
                case 3:
                    int i12 = r.f4539a;
                    lowerCase = attributeValue != null ? attributeValue.toLowerCase(Locale.US) : null;
                    lowerCase.getClass();
                    switch (lowerCase) {
                        case "nounderline":
                            eVar = c(eVar);
                            eVar.f36698g = 0;
                            break;
                        case "underline":
                            eVar = c(eVar);
                            eVar.f36698g = 1;
                            break;
                        case "nolinethrough":
                            eVar = c(eVar);
                            eVar.f36697f = 0;
                            break;
                        case "linethrough":
                            eVar = c(eVar);
                            eVar.f36697f = 1;
                            break;
                    }
                    break;
                case 4:
                    eVar = c(eVar);
                    eVar.f36699h = "bold".equalsIgnoreCase(attributeValue) ? 1 : 0;
                    break;
                case 5:
                    if (TemplateStyleRecord.STYLE.equals(xmlPullParser.getName())) {
                        eVar = c(eVar);
                        eVar.f36702l = attributeValue;
                    }
                    break;
                case 6:
                    eVar = c(eVar);
                    try {
                        eVar.f36693b = x4.a.a(attributeValue);
                        eVar.f36694c = true;
                    } catch (IllegalArgumentException unused) {
                        Log.w("TtmlParser", "failed parsing color value: '" + attributeValue + "'");
                    }
                    break;
                case 7:
                    try {
                        eVar = c(eVar);
                        e(attributeValue, eVar);
                    } catch (b0 unused2) {
                        Log.w("TtmlParser", "failed parsing fontSize value: '" + attributeValue + "'");
                    }
                    break;
                case 8:
                    eVar = c(eVar);
                    try {
                        eVar.f36695d = x4.a.a(attributeValue);
                        eVar.f36696e = true;
                    } catch (IllegalArgumentException unused3) {
                        Log.w("TtmlParser", "failed parsing background value: '" + attributeValue + "'");
                    }
                    break;
            }
        }
        return eVar;
    }

    public static long j(String str, a aVar) throws b0 {
        double d10;
        double d11;
        double d12;
        Matcher matcher = f36679b.matcher(str);
        if (matcher.matches()) {
            double d13 = (Long.parseLong(matcher.group(1)) * 3600) + (Long.parseLong(matcher.group(2)) * 60) + Long.parseLong(matcher.group(3));
            String strGroup = matcher.group(4);
            double d14 = d13 + (strGroup != null ? Double.parseDouble(strGroup) : 0.0d);
            String strGroup2 = matcher.group(5);
            double d15 = d14 + (strGroup2 != null ? Long.parseLong(strGroup2) / aVar.f36685a : 0.0d);
            String strGroup3 = matcher.group(6);
            d10 = d15 + (strGroup3 != null ? (Long.parseLong(strGroup3) / ((double) aVar.f36686b)) / ((double) aVar.f36685a) : 0.0d);
        } else {
            Matcher matcher2 = f36680c.matcher(str);
            if (!matcher2.matches()) {
                throw new b0(y.e("Malformed time expression: ", str));
            }
            d10 = Double.parseDouble(matcher2.group(1));
            String strGroup4 = matcher2.group(2);
            if (strGroup4.equals("h")) {
                d12 = 3600.0d;
            } else if (strGroup4.equals("m")) {
                d12 = 60.0d;
            } else if (!strGroup4.equals("s")) {
                if (strGroup4.equals("ms")) {
                    d11 = 1000.0d;
                } else if (strGroup4.equals("f")) {
                    d11 = aVar.f36685a;
                } else if (strGroup4.equals("t")) {
                    d11 = aVar.f36687c;
                }
                d10 /= d11;
            }
            d10 *= d12;
        }
        return (long) (d10 * 1000000.0d);
    }

    @Override // u4.f
    public final boolean a(String str) {
        return "application/ttml+xml".equals(str);
    }

    @Override // u4.f
    public final u4.e b(int i10, byte[] bArr) throws b0 {
        try {
            XmlPullParser xmlPullParserNewPullParser = this.f36684a.newPullParser();
            HashMap map = new HashMap();
            HashMap map2 = new HashMap();
            map2.put("", new d());
            int i11 = 0;
            ByteArrayInputStream byteArrayInputStream = new ByteArrayInputStream(bArr, 0, i10);
            f fVar = null;
            xmlPullParserNewPullParser.setInput(byteArrayInputStream, null);
            LinkedList linkedList = new LinkedList();
            a aVarF = f36683f;
            for (int eventType = xmlPullParserNewPullParser.getEventType(); eventType != 1; eventType = xmlPullParserNewPullParser.getEventType()) {
                b bVar = (b) linkedList.peekLast();
                if (i11 == 0) {
                    String name = xmlPullParserNewPullParser.getName();
                    if (eventType == 2) {
                        if ("tt".equals(name)) {
                            aVarF = f(xmlPullParserNewPullParser);
                        }
                        if (!d(name)) {
                            Log.i("TtmlParser", "Ignoring unsupported tag: " + xmlPullParserNewPullParser.getName());
                        } else if ("head".equals(name)) {
                            g(xmlPullParserNewPullParser, map, map2);
                        } else {
                            try {
                                b bVarH = h(xmlPullParserNewPullParser, bVar, map2, aVarF);
                                linkedList.addLast(bVarH);
                                if (bVar != null) {
                                    if (bVar.f36678k == null) {
                                        bVar.f36678k = new ArrayList();
                                    }
                                    bVar.f36678k.add(bVarH);
                                }
                            } catch (b0 e10) {
                                Log.w("TtmlParser", "Suppressing parser error", e10);
                                i11++;
                            }
                        }
                        i11++;
                    } else if (eventType == 4) {
                        b bVarA = b.a(xmlPullParserNewPullParser.getText());
                        if (bVar.f36678k == null) {
                            bVar.f36678k = new ArrayList();
                        }
                        bVar.f36678k.add(bVarA);
                    } else if (eventType == 3) {
                        if (xmlPullParserNewPullParser.getName().equals("tt")) {
                            fVar = new f((b) linkedList.getLast(), map, map2);
                        }
                        linkedList.removeLast();
                    }
                } else if (eventType == 2) {
                    i11++;
                } else if (eventType == 3) {
                    i11--;
                }
                xmlPullParserNewPullParser.next();
            }
            return fVar;
        } catch (IOException e11) {
            throw new IllegalStateException("Unexpected error when reading input.", e11);
        } catch (XmlPullParserException e12) {
            throw new b0("Unable to parse source", e12);
        }
    }
}
