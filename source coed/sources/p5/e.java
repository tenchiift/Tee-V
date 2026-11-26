package p5;

import a1.h;
import c5.c1;
import java.io.IOException;
import java.io.StringReader;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import org.xmlpull.v1.XmlPullParserFactory;
import q9.l0;
import q9.r;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String[] f30870a = {"Camera:MotionPhoto", "GCamera:MotionPhoto", "Camera:MicroVideo", "GCamera:MicroVideo"};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String[] f30871b = {"Camera:MotionPhotoPresentationTimestampUs", "GCamera:MotionPhotoPresentationTimestampUs", "Camera:MicroVideoPresentationTimestampUs", "GCamera:MicroVideoPresentationTimestampUs"};

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final String[] f30872c = {"Camera:MicroVideoOffset", "GCamera:MicroVideoOffset"};

    public static b a(String str) throws XmlPullParserException, IOException {
        XmlPullParser xmlPullParserNewPullParser = XmlPullParserFactory.newInstance().newPullParser();
        xmlPullParserNewPullParser.setInput(new StringReader(str));
        xmlPullParserNewPullParser.next();
        if (!d7.c.e(xmlPullParserNewPullParser, "x:xmpmeta")) {
            throw c1.a(null, "Couldn't find xmp metadata");
        }
        r.b bVar = r.f31581b;
        l0 l0VarB = l0.f31543e;
        long j = -9223372036854775807L;
        loop0: do {
            xmlPullParserNewPullParser.next();
            if (d7.c.e(xmlPullParserNewPullParser, "rdf:Description")) {
                for (int i10 = 0; i10 < 4; i10++) {
                    String strC = d7.c.c(xmlPullParserNewPullParser, f30870a[i10]);
                    if (strC != null) {
                        if (Integer.parseInt(strC) != 1) {
                            break loop0;
                        }
                        int i11 = 0;
                        while (true) {
                            if (i11 < 4) {
                                String strC2 = d7.c.c(xmlPullParserNewPullParser, f30871b[i11]);
                                if (strC2 != null) {
                                    j = Long.parseLong(strC2);
                                    if (j != -1) {
                                        break;
                                    }
                                    break;
                                }
                                i11++;
                            }
                            j = -9223372036854775807L;
                            break;
                        }
                        int i12 = 0;
                        while (true) {
                            if (i12 >= 2) {
                                r.b bVar2 = r.f31581b;
                                l0VarB = l0.f31543e;
                                break;
                            }
                            String strC3 = d7.c.c(xmlPullParserNewPullParser, f30872c[i12]);
                            if (strC3 != null) {
                                Object[] objArr = {new b.a("image/jpeg", 0L, 0L), new b.a("video/mp4", Long.parseLong(strC3), 0L)};
                                h.e(objArr);
                                l0VarB = r.G(2, objArr);
                                break;
                            }
                            i12++;
                        }
                    }
                }
                return null;
            }
            if (d7.c.e(xmlPullParserNewPullParser, "Container:Directory")) {
                l0VarB = b(xmlPullParserNewPullParser, "Container", "Item");
            } else if (d7.c.e(xmlPullParserNewPullParser, "GContainer:Directory")) {
                l0VarB = b(xmlPullParserNewPullParser, "GContainer", "GContainerItem");
            }
        } while (!d7.c.d(xmlPullParserNewPullParser, "x:xmpmeta"));
        if (l0VarB.isEmpty()) {
            break loop0;
        }
        return new b(j, l0VarB);
        return null;
    }

    public static l0 b(XmlPullParser xmlPullParser, String str, String str2) throws XmlPullParserException, IOException {
        r.b bVar = r.f31581b;
        r.a aVar = new r.a();
        String strConcat = str.concat(":Item");
        String strConcat2 = str.concat(":Directory");
        do {
            xmlPullParser.next();
            if (d7.c.e(xmlPullParser, strConcat)) {
                String strConcat3 = str2.concat(":Mime");
                String strConcat4 = str2.concat(":Semantic");
                String strConcat5 = str2.concat(":Length");
                String strConcat6 = str2.concat(":Padding");
                String strC = d7.c.c(xmlPullParser, strConcat3);
                String strC2 = d7.c.c(xmlPullParser, strConcat4);
                String strC3 = d7.c.c(xmlPullParser, strConcat5);
                String strC4 = d7.c.c(xmlPullParser, strConcat6);
                if (strC == null || strC2 == null) {
                    return l0.f31543e;
                }
                aVar.b(new b.a(strC, strC3 != null ? Long.parseLong(strC3) : 0L, strC4 != null ? Long.parseLong(strC4) : 0L));
            }
        } while (!d7.c.d(xmlPullParser, strConcat2));
        return aVar.c();
    }
}
