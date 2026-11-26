package g4;

import a5.s;
import android.text.TextUtils;
import android.util.Base64;
import android.util.Log;
import android.util.Pair;
import b5.n;
import b5.r;
import c4.b0;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import com.unity3d.ads.core.data.datasource.AndroidDynamicDeviceInfoDataSource;
import com.unity3d.ads.core.data.model.exception.GatewayException;
import com.unity3d.services.core.device.MimeTypes;
import e4.o;
import java.io.IOException;
import java.text.ParseException;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.UUID;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.xml.sax.helpers.DefaultHandler;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import org.xmlpull.v1.XmlPullParserFactory;

/* JADX INFO: loaded from: classes.dex */
public final class e extends DefaultHandler implements s.a<d> {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Pattern f23127b = Pattern.compile("(\\d+)(?:/(\\d+))?");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final XmlPullParserFactory f23128a;

    public static final class a implements Comparator<b> {
        public static void a(ArrayList arrayList, b bVar) {
            if (arrayList.contains(bVar)) {
                return;
            }
            for (int i10 = 0; i10 < arrayList.size(); i10++) {
                a1.h.f(!((b) arrayList.get(i10)).f23114a.equals(bVar.f23114a));
            }
            arrayList.add(bVar);
        }
    }

    public e() {
        try {
            this.f23128a = XmlPullParserFactory.newInstance();
        } catch (XmlPullParserException e10) {
            throw new RuntimeException("Couldn't create XmlPullParserFactory instance", e10);
        }
    }

    public static int b(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        String attributeValue;
        String attributeValue2 = xmlPullParser.getAttributeValue(null, "schemeIdUri");
        if (attributeValue2 == null) {
            attributeValue2 = null;
        }
        int i10 = -1;
        if ("urn:mpeg:dash:23003:3:audio_channel_configuration:2011".equals(attributeValue2) && (attributeValue = xmlPullParser.getAttributeValue(null, "value")) != null) {
            i10 = Integer.parseInt(attributeValue);
        }
        do {
            xmlPullParser.next();
        } while (!n.b(xmlPullParser, "AudioChannelConfiguration"));
        return i10;
    }

    public static b c(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        String attributeValue = xmlPullParser.getAttributeValue(null, "schemeIdUri");
        UUID uuid = null;
        h4.a.b bVar = null;
        boolean z10 = false;
        do {
            xmlPullParser.next();
            if (n.c(xmlPullParser, "cenc:pssh") && xmlPullParser.next() == 4) {
                byte[] bArrDecode = Base64.decode(xmlPullParser.getText(), 0);
                bVar = new h4.a.b("video/mp4", bArrDecode);
                Pair pairP = cd.f.p(bArrDecode);
                uuid = pairP == null ? null : (UUID) pairP.first;
                z10 = true;
            }
        } while (!n.b(xmlPullParser, "ContentProtection"));
        if (!z10 || uuid != null) {
            return new b(attributeValue, uuid, bVar);
        }
        Log.w("MPDParser", "Skipped unsupported ContentProtection element");
        return null;
    }

    public static int d(XmlPullParser xmlPullParser) {
        String attributeValue = xmlPullParser.getAttributeValue(null, "contentType");
        if (TextUtils.isEmpty(attributeValue)) {
            return -1;
        }
        if (MimeTypes.BASE_TYPE_AUDIO.equals(attributeValue)) {
            return 1;
        }
        if (MimeTypes.BASE_TYPE_VIDEO.equals(attributeValue)) {
            return 0;
        }
        return "text".equals(attributeValue) ? 2 : -1;
    }

    public static long e(XmlPullParser xmlPullParser, String str, long j) {
        String attributeValue = xmlPullParser.getAttributeValue(null, str);
        if (attributeValue == null) {
            return j;
        }
        Matcher matcher = r.f4544f.matcher(attributeValue);
        if (!matcher.matches()) {
            return (long) (Double.parseDouble(attributeValue) * 3600.0d * 1000.0d);
        }
        boolean zIsEmpty = TextUtils.isEmpty(matcher.group(1));
        String strGroup = matcher.group(3);
        double d10 = strGroup != null ? Double.parseDouble(strGroup) * 3.1556908E7d : 0.0d;
        String strGroup2 = matcher.group(5);
        double d11 = d10 + (strGroup2 != null ? Double.parseDouble(strGroup2) * 2629739.0d : 0.0d);
        String strGroup3 = matcher.group(7);
        double d12 = d11 + (strGroup3 != null ? Double.parseDouble(strGroup3) * 86400.0d : 0.0d);
        String strGroup4 = matcher.group(10);
        double d13 = d12 + (strGroup4 != null ? Double.parseDouble(strGroup4) * 3600.0d : 0.0d);
        String strGroup5 = matcher.group(12);
        double d14 = d13 + (strGroup5 != null ? Double.parseDouble(strGroup5) * 60.0d : 0.0d);
        String strGroup6 = matcher.group(14);
        long j10 = (long) ((d14 + (strGroup6 != null ? Double.parseDouble(strGroup6) : 0.0d)) * 1000.0d);
        return !zIsEmpty ? -j10 : j10;
    }

    public static float f(XmlPullParser xmlPullParser, float f10) {
        String attributeValue = xmlPullParser.getAttributeValue(null, "frameRate");
        if (attributeValue != null) {
            Matcher matcher = f23127b.matcher(attributeValue);
            if (matcher.matches()) {
                int i10 = Integer.parseInt(matcher.group(1));
                String strGroup = matcher.group(2);
                return !TextUtils.isEmpty(strGroup) ? i10 / Integer.parseInt(strGroup) : i10;
            }
        }
        return f10;
    }

    /* JADX WARN: Code duplicated, block: B:167:0x03f8  */
    /* JADX WARN: Code duplicated, block: B:236:0x054b A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:237:0x054d A[EDGE_INSN: B:237:0x054d->B:250:0x05b7 BREAK  A[LOOP:1: B:37:0x00fa->B:247:0x0591]] */
    /* JADX WARN: Code duplicated, block: B:240:0x0571  */
    /* JADX WARN: Code duplicated, block: B:242:0x057f  */
    /* JADX WARN: Code duplicated, block: B:244:0x0584  */
    /* JADX WARN: Code duplicated, block: B:247:0x0591 A[LOOP:1: B:37:0x00fa->B:247:0x0591, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:270:0x0559 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:272:0x0530 A[SYNTHETIC] */
    public static d g(XmlPullParser xmlPullParser, String str) throws XmlPullParserException, IOException, ParseException {
        String str2;
        String str3;
        boolean z10;
        ArrayList arrayList;
        Object objK;
        String str4;
        boolean z11;
        b bVarC;
        String strN;
        Object eVar;
        h aVar;
        int i10;
        Pair pairCreate;
        f fVar;
        long jLongValue;
        long j;
        String str5 = null;
        String attributeValue = xmlPullParser.getAttributeValue(null, "availabilityStartTime");
        long jL = attributeValue == null ? -1L : r.l(attributeValue);
        long jE = e(xmlPullParser, "mediaPresentationDuration", -1L);
        e(xmlPullParser, "minBufferTime", -1L);
        String attributeValue2 = xmlPullParser.getAttributeValue(null, "type");
        boolean zEquals = attributeValue2 != null ? attributeValue2.equals("dynamic") : false;
        long jE2 = zEquals ? e(xmlPullParser, "minimumUpdatePeriod", -1L) : -1L;
        long jE3 = zEquals ? e(xmlPullParser, "timeShiftBufferDepth", -1L) : -1L;
        ArrayList arrayList2 = new ArrayList();
        k kVar = null;
        String strNextText = null;
        long j10 = jL;
        long j11 = zEquals ? -1L : 0L;
        boolean z12 = false;
        boolean z13 = false;
        String strN2 = str;
        while (true) {
            xmlPullParser.next();
            if (!n.c(xmlPullParser, "BaseURL")) {
                if (n.c(xmlPullParser, "UTCTiming")) {
                    kVar = new k(xmlPullParser.getAttributeValue(str5, "schemeIdUri"), xmlPullParser.getAttributeValue(str5, "value"), 0);
                } else if (n.c(xmlPullParser, "Location")) {
                    strNextText = xmlPullParser.nextText();
                } else {
                    String str6 = "Period";
                    if (!n.c(xmlPullParser, "Period") || z13) {
                        str2 = null;
                        j11 = j11;
                        strN2 = strN2;
                        z12 = z12;
                        break;
                    }
                    String str7 = "id";
                    xmlPullParser.getAttributeValue(null, "id");
                    jE = jE;
                    long jE4 = e(xmlPullParser, "start", j11);
                    long j12 = j11;
                    long jE5 = e(xmlPullParser, fv.f15045o, -1L);
                    ArrayList arrayList3 = new ArrayList();
                    String strN3 = strN2;
                    boolean z14 = false;
                    Object obj = null;
                    while (true) {
                        xmlPullParser.next();
                        if (n.c(xmlPullParser, "BaseURL")) {
                            if (z14) {
                                str7 = str7;
                                arrayList = arrayList3;
                                str3 = strN3;
                                z10 = z14;
                                strN2 = strN2;
                                z12 = z12;
                            } else {
                                xmlPullParser.next();
                                strN3 = a4.c.n(strN3, xmlPullParser.getText());
                                arrayList2 = arrayList2;
                                str7 = str7;
                                jE4 = jE4;
                                arrayList = arrayList3;
                                strN2 = strN2;
                                z12 = z12;
                                zEquals = zEquals;
                                jE2 = jE2;
                                jE3 = jE3;
                                str2 = null;
                                z14 = true;
                            }
                            if (n.b(xmlPullParser, str6)) {
                                pairCreate = Pair.create(new f(jE4, arrayList), Long.valueOf(jE5));
                                fVar = (f) pairCreate.first;
                                if (fVar.f23129a != -1) {
                                    jLongValue = ((Long) pairCreate.second).longValue();
                                    if (jLongValue == -1) {
                                        j11 = -1;
                                    } else {
                                        j11 = jLongValue + fVar.f23129a;
                                    }
                                    arrayList2 = arrayList2;
                                    arrayList2.add(fVar);
                                    strN2 = strN2;
                                    z12 = z12;
                                    break;
                                }
                                if (!zEquals) {
                                    throw new b0("Unable to determine start of period " + arrayList2.size());
                                }
                                j11 = j12;
                                strN2 = strN2;
                                z12 = z12;
                                arrayList2 = arrayList2;
                                z13 = true;
                                break;
                            }
                            arrayList3 = arrayList;
                            zEquals = zEquals;
                            strN2 = strN2;
                            z12 = z12;
                            jE2 = jE2;
                            jE3 = jE3;
                            arrayList2 = arrayList2;
                            jE4 = jE4;
                            str7 = str7;
                        } else {
                            str3 = strN3;
                            z10 = z14;
                            strN2 = strN2;
                            z12 = z12;
                            String str8 = "SegmentTemplate";
                            if (n.c(xmlPullParser, "AdaptationSet")) {
                                String attributeValue3 = xmlPullParser.getAttributeValue(null, str7);
                                if (attributeValue3 != null) {
                                    Integer.parseInt(attributeValue3);
                                }
                                int iD = d(xmlPullParser);
                                String str9 = "mimeType";
                                String attributeValue4 = xmlPullParser.getAttributeValue(null, "mimeType");
                                String attributeValue5 = xmlPullParser.getAttributeValue(null, "codecs");
                                String attributeValue6 = xmlPullParser.getAttributeValue(null, "width");
                                int i11 = attributeValue6 == null ? -1 : Integer.parseInt(attributeValue6);
                                String str10 = "height";
                                String attributeValue7 = xmlPullParser.getAttributeValue(null, "height");
                                int i12 = attributeValue7 == null ? -1 : Integer.parseInt(attributeValue7);
                                float f10 = f(xmlPullParser, -1.0f);
                                String str11 = "audioSamplingRate";
                                String attributeValue8 = xmlPullParser.getAttributeValue(null, "audioSamplingRate");
                                int i13 = attributeValue8 == null ? -1 : Integer.parseInt(attributeValue8);
                                String str12 = "lang";
                                String attributeValue9 = xmlPullParser.getAttributeValue(null, "lang");
                                ArrayList arrayList4 = new ArrayList();
                                Object obj2 = "AdaptationSet";
                                Object objK2 = obj;
                                String strN4 = str3;
                                String str13 = attributeValue9;
                                boolean z15 = false;
                                int iB = -1;
                                boolean z16 = false;
                                ArrayList arrayList5 = arrayList3;
                                int i14 = iD;
                                ArrayList arrayList6 = null;
                                while (true) {
                                    xmlPullParser.next();
                                    if (!n.c(xmlPullParser, "BaseURL")) {
                                        String str14 = str8;
                                        if (n.c(xmlPullParser, "ContentProtection")) {
                                            b bVarC2 = c(xmlPullParser);
                                            if (bVarC2 != null) {
                                                if (arrayList6 == null) {
                                                    arrayList6 = new ArrayList();
                                                }
                                                ArrayList arrayList7 = arrayList6;
                                                a.a(arrayList7, bVarC2);
                                                arrayList6 = arrayList7;
                                            }
                                            str4 = str14;
                                            strN4 = strN4;
                                        } else {
                                            strN4 = strN4;
                                            if (n.c(xmlPullParser, "ContentComponent")) {
                                                String attributeValue10 = xmlPullParser.getAttributeValue(null, str12);
                                                if (str13 == null) {
                                                    str13 = attributeValue10;
                                                } else if (attributeValue10 != null) {
                                                    a1.h.f(str13.equals(attributeValue10));
                                                }
                                                int iD2 = d(xmlPullParser);
                                                if (i14 == -1) {
                                                    i14 = iD2;
                                                } else if (iD2 != -1) {
                                                    a1.h.f(i14 == iD2);
                                                }
                                                str12 = str12;
                                                f10 = f10;
                                                str7 = str7;
                                                str11 = str11;
                                                str13 = str13;
                                                str10 = str10;
                                                str9 = str9;
                                                arrayList4 = arrayList4;
                                                str4 = str14;
                                                strN4 = strN4;
                                            } else {
                                                str12 = str12;
                                                if (n.c(xmlPullParser, "Representation")) {
                                                    str13 = str13;
                                                    String attributeValue11 = xmlPullParser.getAttributeValue(null, str7);
                                                    str7 = str7;
                                                    String attributeValue12 = xmlPullParser.getAttributeValue(null, "bandwidth");
                                                    int i15 = attributeValue12 == null ? -1 : Integer.parseInt(attributeValue12);
                                                    String attributeValue13 = xmlPullParser.getAttributeValue(null, str9);
                                                    String str15 = attributeValue13 == null ? attributeValue4 : attributeValue13;
                                                    String attributeValue14 = xmlPullParser.getAttributeValue(null, "codecs");
                                                    String str16 = attributeValue14 == null ? attributeValue5 : attributeValue14;
                                                    String attributeValue15 = xmlPullParser.getAttributeValue(null, "width");
                                                    int i16 = attributeValue15 == null ? i11 : Integer.parseInt(attributeValue15);
                                                    String attributeValue16 = xmlPullParser.getAttributeValue(null, str10);
                                                    int i17 = attributeValue16 == null ? i12 : Integer.parseInt(attributeValue16);
                                                    float f11 = f(xmlPullParser, f10);
                                                    String attributeValue17 = xmlPullParser.getAttributeValue(null, str11);
                                                    int i18 = attributeValue17 == null ? i13 : Integer.parseInt(attributeValue17);
                                                    int iB2 = iB;
                                                    Object objK3 = objK2;
                                                    String str17 = strN4;
                                                    boolean z17 = false;
                                                    while (true) {
                                                        xmlPullParser.next();
                                                        if (!n.c(xmlPullParser, "BaseURL")) {
                                                            if (n.c(xmlPullParser, "AudioChannelConfiguration")) {
                                                                iB2 = b(xmlPullParser);
                                                                f10 = f10;
                                                            } else if (n.c(xmlPullParser, "SegmentBase")) {
                                                                f10 = f10;
                                                                objK3 = i(xmlPullParser, (i.e) objK3);
                                                            } else {
                                                                f10 = f10;
                                                                if (n.c(xmlPullParser, "SegmentList")) {
                                                                    objK3 = j(xmlPullParser, (i.b) objK3);
                                                                } else {
                                                                    str4 = str14;
                                                                    if (n.c(xmlPullParser, str4)) {
                                                                        z11 = z17;
                                                                        objK3 = k(xmlPullParser, (i.c) objK3);
                                                                    } else {
                                                                        z11 = z17;
                                                                        if (n.c(xmlPullParser, "ContentProtection") && (bVarC = c(xmlPullParser)) != null) {
                                                                            if (arrayList6 == null) {
                                                                                arrayList6 = new ArrayList();
                                                                            }
                                                                            ArrayList arrayList8 = arrayList6;
                                                                            a.a(arrayList8, bVarC);
                                                                            arrayList6 = arrayList8;
                                                                        }
                                                                        strN = str17;
                                                                        eVar = objK3;
                                                                        z17 = z11;
                                                                    }
                                                                    strN = str17;
                                                                    eVar = objK3;
                                                                    z17 = z11;
                                                                }
                                                            }
                                                            str11 = str11;
                                                            strN = str17;
                                                            eVar = objK3;
                                                            str4 = str14;
                                                        } else if (z17) {
                                                            f10 = f10;
                                                            str4 = str14;
                                                            z11 = z17;
                                                            strN = str17;
                                                            eVar = objK3;
                                                            z17 = z11;
                                                        } else {
                                                            xmlPullParser.next();
                                                            f10 = f10;
                                                            str11 = str11;
                                                            strN = a4.c.n(str17, xmlPullParser.getText());
                                                            eVar = objK3;
                                                            str4 = str14;
                                                            z17 = true;
                                                        }
                                                        if (n.b(xmlPullParser, "Representation")) {
                                                            break;
                                                        }
                                                        str14 = str4;
                                                        objK3 = eVar;
                                                        f10 = f10;
                                                        str11 = str11;
                                                        str17 = strN;
                                                    }
                                                    o oVar = new o(attributeValue11, str15, i16, i17, f11, iB2, i18, i15, str13, str16);
                                                    if (eVar == null) {
                                                        eVar = new i.e();
                                                    }
                                                    str10 = str10;
                                                    str9 = str9;
                                                    long j13 = -1;
                                                    if (eVar instanceof i.e) {
                                                        aVar = new h.b(j13, oVar, (i.e) eVar, strN);
                                                    } else {
                                                        if (!(eVar instanceof i.a)) {
                                                            throw new IllegalArgumentException("segmentBase must be of type SingleSegmentBase or MultiSegmentBase");
                                                        }
                                                        aVar = new h.a(j13, oVar, (i.a) eVar, strN);
                                                    }
                                                    h hVar = aVar;
                                                    if (!z16) {
                                                        z16 = true;
                                                    }
                                                    o oVar2 = hVar.f23135a;
                                                    String str18 = oVar2.f22103b;
                                                    if (TextUtils.isEmpty(str18)) {
                                                        i10 = -1;
                                                    } else if (b5.i.d(str18).equals(MimeTypes.BASE_TYPE_VIDEO)) {
                                                        i10 = 0;
                                                    } else if (b5.i.d(str18).equals(MimeTypes.BASE_TYPE_AUDIO)) {
                                                        i10 = 1;
                                                    } else {
                                                        i10 = 2;
                                                        if (!b5.i.d(str18).equals("text") && !"application/ttml+xml".equals(str18)) {
                                                            if ("application/mp4".equals(str18)) {
                                                                String str19 = oVar2.f22110i;
                                                                if (!"stpp".equals(str19) && !"wvtt".equals(str19)) {
                                                                    i10 = -1;
                                                                }
                                                            } else {
                                                                i10 = -1;
                                                            }
                                                        }
                                                    }
                                                    if (i14 == -1) {
                                                        i14 = i10;
                                                    } else if (i10 != -1) {
                                                        a1.h.f(i14 == i10);
                                                    }
                                                    arrayList4 = arrayList4;
                                                    arrayList4.add(hVar);
                                                } else {
                                                    f10 = f10;
                                                    str7 = str7;
                                                    str11 = str11;
                                                    str13 = str13;
                                                    str10 = str10;
                                                    str9 = str9;
                                                    arrayList4 = arrayList4;
                                                    str4 = str14;
                                                    if (n.c(xmlPullParser, "AudioChannelConfiguration")) {
                                                        iB = b(xmlPullParser);
                                                    } else if (n.c(xmlPullParser, "SegmentBase")) {
                                                        objK2 = i(xmlPullParser, (i.e) objK2);
                                                    } else if (n.c(xmlPullParser, "SegmentList")) {
                                                        objK2 = j(xmlPullParser, (i.b) objK2);
                                                    } else if (n.c(xmlPullParser, str4)) {
                                                        objK2 = k(xmlPullParser, (i.c) objK2);
                                                    } else {
                                                        xmlPullParser.getEventType();
                                                    }
                                                }
                                                strN4 = strN4;
                                            }
                                        }
                                    } else if (z15) {
                                        strN4 = strN4;
                                        str4 = str8;
                                        strN4 = strN4;
                                    } else {
                                        xmlPullParser.next();
                                        strN4 = a4.c.n(strN4, xmlPullParser.getText());
                                        str12 = str12;
                                        f10 = f10;
                                        str7 = str7;
                                        str11 = str11;
                                        str13 = str13;
                                        str10 = str10;
                                        str9 = str9;
                                        arrayList4 = arrayList4;
                                        str4 = str8;
                                        z15 = true;
                                    }
                                    if (n.b(xmlPullParser, obj2)) {
                                        arrayList = arrayList5;
                                        arrayList.add(new g4.a(i14, arrayList4, arrayList6 == null ? null : arrayList6));
                                        break;
                                    }
                                    obj2 = obj2;
                                    str8 = str4;
                                    arrayList4 = arrayList4;
                                    str10 = str10;
                                    str12 = str12;
                                    str7 = str7;
                                    f10 = f10;
                                    str11 = str11;
                                    str9 = str9;
                                    str13 = str13;
                                }
                            } else {
                                str6 = str6;
                                arrayList2 = arrayList2;
                                str7 = str7;
                                jE4 = jE4;
                                arrayList = arrayList3;
                                zEquals = zEquals;
                                jE2 = jE2;
                                jE3 = jE3;
                                if (n.c(xmlPullParser, "SegmentBase")) {
                                    str2 = null;
                                    objK = i(xmlPullParser, null);
                                } else {
                                    str2 = null;
                                    if (n.c(xmlPullParser, "SegmentList")) {
                                        objK = j(xmlPullParser, null);
                                    } else if (n.c(xmlPullParser, "SegmentTemplate")) {
                                        objK = k(xmlPullParser, null);
                                    }
                                }
                                obj = objK;
                            }
                            strN3 = str3;
                            z14 = z10;
                            str6 = str6;
                            if (n.b(xmlPullParser, str6)) {
                                pairCreate = Pair.create(new f(jE4, arrayList), Long.valueOf(jE5));
                                fVar = (f) pairCreate.first;
                                if (fVar.f23129a != -1) {
                                    jLongValue = ((Long) pairCreate.second).longValue();
                                    if (jLongValue == -1) {
                                        j11 = -1;
                                    } else {
                                        j11 = jLongValue + fVar.f23129a;
                                    }
                                    arrayList2 = arrayList2;
                                    arrayList2.add(fVar);
                                    strN2 = strN2;
                                    z12 = z12;
                                    break;
                                }
                                if (!zEquals) {
                                    throw new b0("Unable to determine start of period " + arrayList2.size());
                                }
                                j11 = j12;
                                strN2 = strN2;
                                z12 = z12;
                                arrayList2 = arrayList2;
                                z13 = true;
                                break;
                            }
                            arrayList3 = arrayList;
                            zEquals = zEquals;
                            strN2 = strN2;
                            z12 = z12;
                            jE2 = jE2;
                            jE3 = jE3;
                            arrayList2 = arrayList2;
                            jE4 = jE4;
                            str7 = str7;
                        }
                        str2 = null;
                        strN3 = str3;
                        z14 = z10;
                        str6 = str6;
                        if (n.b(xmlPullParser, str6)) {
                            pairCreate = Pair.create(new f(jE4, arrayList), Long.valueOf(jE5));
                            fVar = (f) pairCreate.first;
                            if (fVar.f23129a != -1) {
                                jLongValue = ((Long) pairCreate.second).longValue();
                                if (jLongValue == -1) {
                                    j11 = -1;
                                } else {
                                    j11 = jLongValue + fVar.f23129a;
                                }
                                arrayList2 = arrayList2;
                                arrayList2.add(fVar);
                                strN2 = strN2;
                                z12 = z12;
                                break;
                            }
                            if (!zEquals) {
                                throw new b0("Unable to determine start of period " + arrayList2.size());
                            }
                            j11 = j12;
                            strN2 = strN2;
                            z12 = z12;
                            arrayList2 = arrayList2;
                            z13 = true;
                            break;
                        }
                        arrayList3 = arrayList;
                        zEquals = zEquals;
                        strN2 = strN2;
                        z12 = z12;
                        jE2 = jE2;
                        jE3 = jE3;
                        arrayList2 = arrayList2;
                        jE4 = jE4;
                        str7 = str7;
                    }
                }
                zEquals = zEquals;
                jE2 = jE2;
                jE3 = jE3;
                str2 = null;
            } else {
                if (z12) {
                    str2 = str5;
                    j11 = j11;
                    strN2 = strN2;
                    z12 = z12;
                    break;
                }
                xmlPullParser.next();
                arrayList2 = arrayList2;
                jE = jE;
                strN2 = a4.c.n(strN2, xmlPullParser.getText());
                zEquals = zEquals;
                jE2 = jE2;
                jE3 = jE3;
                z12 = true;
                str2 = str5;
            }
            if (n.b(xmlPullParser, "MPD")) {
                if (jE != -1) {
                    j = jE;
                } else if (j11 != -1) {
                    j = j11;
                } else {
                    if (!zEquals) {
                        throw new b0("Unable to determine duration of static manifest.");
                    }
                    j = jE;
                }
                if (arrayList2.isEmpty()) {
                    throw new b0("No periods found.");
                }
                return new d(j10, j, zEquals, jE2, jE3, kVar, strNextText, arrayList2);
            }
            str5 = str2;
            jE = jE;
            zEquals = zEquals;
            jE2 = jE2;
            jE3 = jE3;
            arrayList2 = arrayList2;
            j10 = j10;
        }
    }

    public static g h(XmlPullParser xmlPullParser, String str, String str2) {
        long j;
        long j10;
        String attributeValue = xmlPullParser.getAttributeValue(null, str);
        String attributeValue2 = xmlPullParser.getAttributeValue(null, str2);
        if (attributeValue2 != null) {
            String[] strArrSplit = attributeValue2.split(aw.ky);
            j = Long.parseLong(strArrSplit[0]);
            if (strArrSplit.length == 2) {
                j10 = (Long.parseLong(strArrSplit[1]) - j) + 1;
            }
            return new g(attributeValue, j, j10);
        }
        j = 0;
        j10 = -1;
        return new g(attributeValue, j, j10);
    }

    public static i.e i(XmlPullParser xmlPullParser, i.e eVar) throws XmlPullParserException, IOException {
        long j;
        long j10;
        long j11 = eVar != null ? eVar.f23144b : 1L;
        String attributeValue = xmlPullParser.getAttributeValue(null, "timescale");
        if (attributeValue != null) {
            j11 = Long.parseLong(attributeValue);
        }
        long j12 = j11;
        long j13 = eVar != null ? eVar.f23145c : 0L;
        String attributeValue2 = xmlPullParser.getAttributeValue(null, "presentationTimeOffset");
        if (attributeValue2 != null) {
            j13 = Long.parseLong(attributeValue2);
        }
        long j14 = j13;
        long j15 = eVar != null ? eVar.f23154d : 0L;
        long j16 = eVar != null ? eVar.f23155e : -1L;
        String attributeValue3 = xmlPullParser.getAttributeValue(null, "indexRange");
        if (attributeValue3 != null) {
            String[] strArrSplit = attributeValue3.split(aw.ky);
            long j17 = Long.parseLong(strArrSplit[0]);
            j10 = 1 + (Long.parseLong(strArrSplit[1]) - j17);
            j = j17;
        } else {
            j = j15;
            j10 = j16;
        }
        g gVarH = eVar != null ? eVar.f23143a : null;
        while (true) {
            xmlPullParser.next();
            if (n.c(xmlPullParser, "Initialization")) {
                gVarH = h(xmlPullParser, "sourceURL", "range");
            }
            g gVar = gVarH;
            if (n.b(xmlPullParser, "SegmentBase")) {
                return new i.e(gVar, j12, j14, j, j10);
            }
            gVarH = gVar;
        }
    }

    public static i.b j(XmlPullParser xmlPullParser, i.b bVar) throws XmlPullParserException, IOException {
        long j = bVar != null ? bVar.f23144b : 1L;
        List arrayList = null;
        String attributeValue = xmlPullParser.getAttributeValue(null, "timescale");
        if (attributeValue != null) {
            j = Long.parseLong(attributeValue);
        }
        long j10 = j;
        long j11 = bVar != null ? bVar.f23145c : 0L;
        String attributeValue2 = xmlPullParser.getAttributeValue(null, "presentationTimeOffset");
        if (attributeValue2 != null) {
            j11 = Long.parseLong(attributeValue2);
        }
        long j12 = j11;
        long j13 = bVar != null ? bVar.f23147e : -1L;
        String attributeValue3 = xmlPullParser.getAttributeValue(null, fv.f15045o);
        if (attributeValue3 != null) {
            j13 = Long.parseLong(attributeValue3);
        }
        long j14 = j13;
        int i10 = bVar != null ? bVar.f23146d : 1;
        String attributeValue4 = xmlPullParser.getAttributeValue(null, "startNumber");
        if (attributeValue4 != null) {
            i10 = Integer.parseInt(attributeValue4);
        }
        int i11 = i10;
        g gVarH = null;
        List listL = null;
        do {
            xmlPullParser.next();
            if (n.c(xmlPullParser, "Initialization")) {
                gVarH = h(xmlPullParser, "sourceURL", "range");
            } else if (n.c(xmlPullParser, "SegmentTimeline")) {
                listL = l(xmlPullParser);
            } else if (n.c(xmlPullParser, "SegmentURL")) {
                if (arrayList == null) {
                    arrayList = new ArrayList();
                }
                arrayList.add(h(xmlPullParser, "media", "mediaRange"));
            }
        } while (!n.b(xmlPullParser, "SegmentList"));
        if (bVar != null) {
            if (gVarH == null) {
                gVarH = bVar.f23143a;
            }
            if (listL == null) {
                listL = bVar.f23148f;
            }
            if (arrayList == null) {
                arrayList = bVar.f23149g;
            }
        }
        return new i.b(gVarH, j10, j12, i11, j14, listL, arrayList);
    }

    public static i.c k(XmlPullParser xmlPullParser, i.c cVar) throws XmlPullParserException, IOException {
        long j = cVar != null ? cVar.f23144b : 1L;
        g gVarH = null;
        String attributeValue = xmlPullParser.getAttributeValue(null, "timescale");
        if (attributeValue != null) {
            j = Long.parseLong(attributeValue);
        }
        long j10 = j;
        long j11 = cVar != null ? cVar.f23145c : 0L;
        String attributeValue2 = xmlPullParser.getAttributeValue(null, "presentationTimeOffset");
        if (attributeValue2 != null) {
            j11 = Long.parseLong(attributeValue2);
        }
        long j12 = j11;
        long j13 = cVar != null ? cVar.f23147e : -1L;
        String attributeValue3 = xmlPullParser.getAttributeValue(null, fv.f15045o);
        if (attributeValue3 != null) {
            j13 = Long.parseLong(attributeValue3);
        }
        long j14 = j13;
        int i10 = cVar != null ? cVar.f23146d : 1;
        String attributeValue4 = xmlPullParser.getAttributeValue(null, "startNumber");
        if (attributeValue4 != null) {
            i10 = Integer.parseInt(attributeValue4);
        }
        int i11 = i10;
        j jVarM = m(xmlPullParser, "media", cVar != null ? cVar.f23151h : null);
        j jVarM2 = m(xmlPullParser, GatewayException.GATEWAY_RESPONSE_DEPTH_INITIALIZATION, cVar != null ? cVar.f23150g : null);
        List listL = null;
        do {
            xmlPullParser.next();
            if (n.c(xmlPullParser, "Initialization")) {
                gVarH = h(xmlPullParser, "sourceURL", "range");
            } else if (n.c(xmlPullParser, "SegmentTimeline")) {
                listL = l(xmlPullParser);
            }
        } while (!n.b(xmlPullParser, "SegmentTemplate"));
        if (cVar != null) {
            if (gVarH == null) {
                gVarH = cVar.f23143a;
            }
            if (listL == null) {
                listL = cVar.f23148f;
            }
        }
        return new i.c(gVarH, j10, j12, i11, j14, listL, jVarM2, jVarM);
    }

    public static ArrayList l(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        ArrayList arrayList = new ArrayList();
        long j = 0;
        do {
            xmlPullParser.next();
            if (n.c(xmlPullParser, "S")) {
                String attributeValue = xmlPullParser.getAttributeValue(null, "t");
                if (attributeValue != null) {
                    j = Long.parseLong(attributeValue);
                }
                String attributeValue2 = xmlPullParser.getAttributeValue(null, "d");
                long j10 = attributeValue2 == null ? -1L : Long.parseLong(attributeValue2);
                String attributeValue3 = xmlPullParser.getAttributeValue(null, AndroidDynamicDeviceInfoDataSource.DIRECTORY_MODE_READ);
                int i10 = (attributeValue3 == null ? 0 : Integer.parseInt(attributeValue3)) + 1;
                for (int i11 = 0; i11 < i10; i11++) {
                    i.d dVar = new i.d();
                    dVar.f23152a = j;
                    dVar.f23153b = j10;
                    arrayList.add(dVar);
                    j += j10;
                }
            }
        } while (!n.b(xmlPullParser, "SegmentTimeline"));
        return arrayList;
    }

    public static j m(XmlPullParser xmlPullParser, String str, j jVar) {
        String strSubstring;
        String attributeValue = xmlPullParser.getAttributeValue(null, str);
        if (attributeValue == null) {
            return jVar;
        }
        String[] strArr = new String[5];
        int[] iArr = new int[4];
        String[] strArr2 = new String[4];
        strArr[0] = "";
        int length = 0;
        int i10 = 0;
        while (length < attributeValue.length()) {
            int iIndexOf = attributeValue.indexOf("$", length);
            if (iIndexOf == -1) {
                strArr[i10] = strArr[i10] + attributeValue.substring(length);
                length = attributeValue.length();
            } else if (iIndexOf != length) {
                strArr[i10] = strArr[i10] + attributeValue.substring(length, iIndexOf);
                length = iIndexOf;
            } else if (attributeValue.startsWith("$$", length)) {
                strArr[i10] = a0.a.c(new StringBuilder(), strArr[i10], "$");
                length += 2;
            } else {
                int i11 = length + 1;
                int iIndexOf2 = attributeValue.indexOf("$", i11);
                String strSubstring2 = attributeValue.substring(i11, iIndexOf2);
                if (strSubstring2.equals("RepresentationID")) {
                    iArr[i10] = 1;
                } else {
                    int iIndexOf3 = strSubstring2.indexOf("%0");
                    if (iIndexOf3 != -1) {
                        strSubstring = strSubstring2.substring(iIndexOf3);
                        if (!strSubstring.endsWith("d")) {
                            strSubstring = strSubstring.concat("d");
                        }
                        strSubstring2 = strSubstring2.substring(0, iIndexOf3);
                    } else {
                        strSubstring = "%01d";
                    }
                    if (strSubstring2.equals("Number")) {
                        iArr[i10] = 2;
                    } else if (strSubstring2.equals("Bandwidth")) {
                        iArr[i10] = 3;
                    } else {
                        if (!strSubstring2.equals("Time")) {
                            throw new IllegalArgumentException("Invalid template: ".concat(attributeValue));
                        }
                        iArr[i10] = 4;
                    }
                    strArr2[i10] = strSubstring;
                }
                i10++;
                strArr[i10] = "";
                length = iIndexOf2 + 1;
            }
        }
        return new j(strArr, iArr, strArr2, i10);
    }

    @Override // a5.s.a
    public final Object a(String str, a5.f fVar) throws IOException {
        try {
            XmlPullParser xmlPullParserNewPullParser = this.f23128a.newPullParser();
            xmlPullParserNewPullParser.setInput(fVar, null);
            if (xmlPullParserNewPullParser.next() == 2 && "MPD".equals(xmlPullParserNewPullParser.getName())) {
                return g(xmlPullParserNewPullParser, str);
            }
            throw new b0("inputStream does not contain a valid media presentation description");
        } catch (ParseException e10) {
            throw new b0(e10);
        } catch (XmlPullParserException e11) {
            throw new b0(e11);
        }
    }
}
