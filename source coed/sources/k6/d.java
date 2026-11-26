package k6;

import android.net.Uri;
import android.text.TextUtils;
import android.util.Base64;
import android.util.Pair;
import android.util.Xml;
import androidx.appcompat.app.q;
import c5.c1;
import c7.z;
import com.applovin.sdk.AppLovinMediationProvider;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.drm.DrmInitData;
import com.google.android.exoplayer2.metadata.emsg.EventMessage;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import com.unity3d.ads.core.data.datasource.AndroidDynamicDeviceInfoDataSource;
import com.unity3d.ads.core.data.model.exception.GatewayException;
import com.unity3d.services.core.device.MimeTypes;
import d7.h0;
import d7.j0;
import d7.p;
import d7.s;
import d7.x;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.xml.sax.helpers.DefaultHandler;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import org.xmlpull.v1.XmlPullParserFactory;
import org.xmlpull.v1.XmlSerializer;
import q9.l0;
import q9.r;

/* JADX INFO: loaded from: classes.dex */
public class d extends DefaultHandler implements z.a<c> {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Pattern f26257b = Pattern.compile("(\\d+)(?:/(\\d+))?");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Pattern f26258c = Pattern.compile("CC([1-4])=.*");

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Pattern f26259d = Pattern.compile("([1-9]|[1-5][0-9]|6[0-3])=.*");

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final int[] f26260e = {-1, 1, 2, 3, 4, 5, 6, 8, 2, 3, 4, 7, 8, 24, 8, 12, 10, 12, 14, 12, 14};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final XmlPullParserFactory f26261a;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Format f26262a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final r<b> f26263b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final k f26264c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final String f26265d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final ArrayList<DrmInitData.SchemeData> f26266e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final ArrayList<e> f26267f;

        public a(Format format, ArrayList arrayList, k kVar, String str, ArrayList arrayList2, ArrayList arrayList3) {
            this.f26262a = format;
            this.f26263b = r.H(arrayList);
            this.f26264c = kVar;
            this.f26265d = str;
            this.f26266e = arrayList2;
            this.f26267f = arrayList3;
        }
    }

    public d() {
        try {
            this.f26261a = XmlPullParserFactory.newInstance();
        } catch (XmlPullParserException e10) {
            throw new RuntimeException("Couldn't create XmlPullParserFactory instance", e10);
        }
    }

    public static long b(ArrayList arrayList, long j, long j10, int i10, long j11) {
        int i11;
        if (i10 >= 0) {
            i11 = i10 + 1;
        } else {
            int i12 = j0.f21513a;
            i11 = (int) ((((j11 - j) + j10) - 1) / j10);
        }
        for (int i13 = 0; i13 < i11; i13++) {
            arrayList.add(new k.d(j, j10));
            j += j10;
        }
        return j;
    }

    public static void c(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        if (xmlPullParser.getEventType() == 2) {
            int i10 = 1;
            while (i10 != 0) {
                xmlPullParser.next();
                if (xmlPullParser.getEventType() == 2) {
                    i10++;
                } else if (xmlPullParser.getEventType() == 3) {
                    i10--;
                }
            }
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:37:0x0069  */
    /* JADX WARN: Code duplicated, block: B:40:0x0079  */
    /* JADX WARN: Code duplicated, block: B:7:0x0019  */
    public static int e(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        String attributeValue = xmlPullParser.getAttributeValue(null, "schemeIdUri");
        if (attributeValue == null) {
            attributeValue = null;
        }
        attributeValue.getClass();
        byte b10 = 3;
        int i10 = 2;
        int i11 = -1;
        switch (attributeValue) {
            case "urn:mpeg:dash:23003:3:audio_channel_configuration:2011":
                String attributeValue2 = xmlPullParser.getAttributeValue(null, "value");
                if (attributeValue2 != null) {
                    i11 = Integer.parseInt(attributeValue2);
                    break;
                }
                break;
            case "tag:dolby.com,2014:dash:audio_channel_configuration:2011":
            case "urn:dolby:dash:audio_channel_configuration:2011":
                String attributeValue3 = xmlPullParser.getAttributeValue(null, "value");
                if (attributeValue3 != null) {
                    String strU = cd.f.u(attributeValue3);
                    strU.getClass();
                    switch (strU.hashCode()) {
                        case 1596796:
                            if (!strU.equals("4000")) {
                                b10 = -1;
                            } else {
                                b10 = 0;
                            }
                            break;
                        case 2937391:
                            if (!strU.equals("a000")) {
                                b10 = -1;
                            } else {
                                b10 = 1;
                            }
                            break;
                        case 3094035:
                            if (!strU.equals("f801")) {
                                b10 = -1;
                            } else {
                                b10 = 2;
                            }
                            break;
                        case 3133436:
                            if (!strU.equals("fa01")) {
                                b10 = -1;
                            }
                            break;
                        default:
                            b10 = -1;
                            break;
                    }
                    switch (b10) {
                        case 0:
                            i10 = 1;
                            break;
                        case 1:
                            break;
                        case 2:
                            i10 = 6;
                            break;
                        case 3:
                            i10 = 8;
                            break;
                        default:
                            i10 = -1;
                            break;
                    }
                } else {
                    i10 = -1;
                }
                i11 = i10;
                break;
            case "urn:mpeg:mpegB:cicp:ChannelConfiguration":
                String attributeValue4 = xmlPullParser.getAttributeValue(null, "value");
                int i12 = attributeValue4 == null ? -1 : Integer.parseInt(attributeValue4);
                if (i12 >= 0) {
                    int[] iArr = f26260e;
                    if (i12 < iArr.length) {
                        i11 = iArr[i12];
                        break;
                    }
                }
                break;
        }
        do {
            xmlPullParser.next();
        } while (!d7.c.d(xmlPullParser, "AudioChannelConfiguration"));
        return i11;
    }

    public static long f(XmlPullParser xmlPullParser, long j) {
        String attributeValue = xmlPullParser.getAttributeValue(null, "availabilityTimeOffset");
        if (attributeValue == null) {
            return j;
        }
        if ("INF".equals(attributeValue)) {
            return Long.MAX_VALUE;
        }
        return (long) (Float.parseFloat(attributeValue) * 1000000.0f);
    }

    public static ArrayList g(XmlPullParser xmlPullParser, ArrayList arrayList) throws XmlPullParserException, IOException {
        String attributeValue = xmlPullParser.getAttributeValue(null, "dvb:priority");
        int i10 = attributeValue != null ? Integer.parseInt(attributeValue) : 1;
        String attributeValue2 = xmlPullParser.getAttributeValue(null, "dvb:weight");
        int i11 = attributeValue2 != null ? Integer.parseInt(attributeValue2) : 1;
        String attributeValue3 = xmlPullParser.getAttributeValue(null, "serviceLocation");
        String text = "";
        do {
            xmlPullParser.next();
            if (xmlPullParser.getEventType() == 4) {
                text = xmlPullParser.getText();
            } else {
                c(xmlPullParser);
            }
        } while (!d7.c.d(xmlPullParser, "BaseURL"));
        if (attributeValue3 == null) {
            attributeValue3 = text;
        }
        if (text != null && h0.a(text)[0] != -1) {
            return q9.z.a(new b(text, attributeValue3, i10, i11));
        }
        ArrayList arrayList2 = new ArrayList();
        for (int i12 = 0; i12 < arrayList.size(); i12++) {
            b bVar = (b) arrayList.get(i12);
            arrayList2.add(new b(h0.c(bVar.f26241a, text), bVar.f26242b, bVar.f26243c, bVar.f26244d));
        }
        return arrayList2;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:117:0x02c4  */
    /* JADX WARN: Code duplicated, block: B:119:0x02ca  */
    /* JADX WARN: Code duplicated, block: B:127:0x02e7 A[LOOP:2: B:56:0x00c6->B:127:0x02e7, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:131:0x02d9 A[EDGE_INSN: B:131:0x02d9->B:122:0x02d9 BREAK  A[LOOP:2: B:56:0x00c6->B:127:0x02e7], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:55:0x00c3  */
    /* JADX WARN: Code duplicated, block: B:6:0x0020  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v11 */
    /* JADX WARN: Type inference failed for: r10v12, types: [byte[]] */
    /* JADX WARN: Type inference failed for: r10v13 */
    /* JADX WARN: Type inference failed for: r10v2 */
    /* JADX WARN: Type inference failed for: r10v25 */
    /* JADX WARN: Type inference failed for: r10v26 */
    /* JADX WARN: Type inference failed for: r10v27 */
    /* JADX WARN: Type inference failed for: r10v28 */
    /* JADX WARN: Type inference failed for: r10v29 */
    /* JADX WARN: Type inference failed for: r10v3 */
    /* JADX WARN: Type inference failed for: r10v4 */
    /* JADX WARN: Type inference failed for: r10v7 */
    /* JADX WARN: Type inference failed for: r11v0 */
    /* JADX WARN: Type inference failed for: r11v1 */
    /* JADX WARN: Type inference failed for: r11v15 */
    /* JADX WARN: Type inference failed for: r11v16 */
    /* JADX WARN: Type inference failed for: r11v17 */
    /* JADX WARN: Type inference failed for: r11v18 */
    /* JADX WARN: Type inference failed for: r11v19 */
    /* JADX WARN: Type inference failed for: r11v2, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r11v20 */
    /* JADX WARN: Type inference failed for: r11v3, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r11v4 */
    /* JADX WARN: Type inference failed for: r11v9 */
    public static Pair h(XmlPullParser xmlPullParser, ArrayList arrayList) throws XmlPullParserException, IOException {
        String attributeValue;
        UUID uuid;
        UUID uuid2;
        ?? r11;
        ?? r10;
        String str;
        ?? r12;
        ?? attributeValue2;
        String attributeValue3;
        String str2 = null;
        String attributeValue4 = xmlPullParser.getAttributeValue(null, "schemeIdUri");
        int i10 = 2;
        int i11 = -1;
        int i12 = 58;
        int i13 = 0;
        if (attributeValue4 != null) {
            String strU = cd.f.u(attributeValue4);
            strU.getClass();
            switch (strU) {
                case "urn:uuid:e2719d58-a985-b3c9-781a-b030af78d30e":
                    uuid = c5.f.f4987c;
                    attributeValue = null;
                    uuid2 = null;
                    r11 = uuid2;
                    r10 = uuid2;
                    break;
                case "urn:uuid:9a04f079-9840-4286-ab92-e65be0885f95":
                    uuid = c5.f.f4989e;
                    attributeValue = null;
                    uuid2 = null;
                    r11 = uuid2;
                    r10 = uuid2;
                    break;
                case "urn:uuid:edef8ba9-79d6-4ace-a3c8-27dcd51d21ed":
                    uuid = c5.f.f4988d;
                    attributeValue = null;
                    uuid2 = null;
                    r11 = uuid2;
                    r10 = uuid2;
                    break;
                case "urn:mpeg:dash:mp4protection:2011":
                    attributeValue = xmlPullParser.getAttributeValue(null, "value");
                    int attributeCount = xmlPullParser.getAttributeCount();
                    int i14 = 0;
                    while (true) {
                        if (i14 >= attributeCount) {
                            attributeValue3 = null;
                            break;
                        }
                        String attributeName = xmlPullParser.getAttributeName(i14);
                        int iIndexOf = attributeName.indexOf(58);
                        if (iIndexOf != -1) {
                            attributeName = attributeName.substring(iIndexOf + 1);
                        }
                        if (attributeName.equals("default_KID")) {
                            attributeValue3 = xmlPullParser.getAttributeValue(i14);
                            break;
                        }
                        i14++;
                    }
                    if (!TextUtils.isEmpty(attributeValue3) && !aw.ex.equals(attributeValue3)) {
                        String[] strArrSplit = attributeValue3.split("\\s+");
                        UUID[] uuidArr = new UUID[strArrSplit.length];
                        for (int i15 = 0; i15 < strArrSplit.length; i15++) {
                            uuidArr[i15] = UUID.fromString(strArrSplit[i15]);
                        }
                        uuid = c5.f.f4986b;
                        byte[] bArrA = s5.g.a(uuid, uuidArr, null);
                        if (arrayList != null) {
                            arrayList.add(null);
                        }
                        r11 = 0;
                        r10 = bArrA;
                        break;
                    } else {
                        uuid = null;
                        uuid2 = uuid;
                        r11 = uuid2;
                        r10 = uuid2;
                        break;
                    }
                    break;
                default:
                    attributeValue = null;
                    uuid = null;
                    uuid2 = uuid;
                    r11 = uuid2;
                    r10 = uuid2;
                    break;
            }
        } else {
            attributeValue = null;
            uuid = null;
            uuid2 = uuid;
            r11 = uuid2;
            r10 = uuid2;
        }
        while (true) {
            xmlPullParser.next();
            xmlPullParser.getEventType();
            if (d7.c.e(xmlPullParser, "ms:laurl")) {
                str = str2;
                r12 = r10;
                attributeValue2 = xmlPullParser.getAttributeValue(str2, "licenseUrl");
            } else {
                String strSubstring = "";
                if (r10 == 0 && xmlPullParser.getEventType() == i10) {
                    String name = xmlPullParser.getName();
                    int iIndexOf2 = name.indexOf(i12);
                    if (iIndexOf2 != i11) {
                        name = name.substring(iIndexOf2 + 1);
                    }
                    if (name.equals("pssh") && xmlPullParser.next() == 4) {
                        byte[] bArrDecode = Base64.decode(xmlPullParser.getText(), i13);
                        s5.g.a aVarB = s5.g.b(bArrDecode);
                        UUID uuid3 = aVarB == null ? null : aVarB.f32499a;
                        if (uuid3 == null) {
                            p.f("MpdParser", "Skipping malformed cenc:pssh data");
                            uuid = uuid3;
                            str = null;
                            r12 = 0;
                            attributeValue2 = r11;
                        } else {
                            if (arrayList != null && arrayList.isEmpty()) {
                                for (byte b10 : bArrDecode) {
                                    StringBuilder sbD = q.d(strSubstring);
                                    Object[] objArr = new Object[1];
                                    objArr[i13] = Byte.valueOf(b10);
                                    sbD.append(String.format("%02x", objArr));
                                    strSubstring = sbD.toString();
                                }
                                while (strSubstring.length() > 32) {
                                    strSubstring = strSubstring.substring(1);
                                }
                                UUID[] uuidArr2 = new UUID[1];
                                uuidArr2[i13] = UUID.fromString(strSubstring.substring(i13, 8) + aw.ky + strSubstring.substring(8, 12) + aw.ky + strSubstring.substring(12, 16) + aw.ky + strSubstring.substring(16, 20) + aw.ky + strSubstring.substring(20));
                                UUID uuid4 = c5.f.f4986b;
                                arrayList.add(new DrmInitData.SchemeData(uuid4, r11, "video/mp4", s5.g.a(uuid4, uuidArr2, null)));
                            }
                            r12 = bArrDecode;
                            uuid = uuid3;
                            str = null;
                            attributeValue2 = r11;
                        }
                    }
                    if (d7.c.d(xmlPullParser, "ContentProtection")) {
                        break;
                    }
                    str2 = str;
                    i10 = 2;
                    i11 = -1;
                    i12 = 58;
                    i13 = 0;
                }
                if (r10 == 0) {
                    UUID uuid5 = c5.f.f4989e;
                    if (uuid5.equals(uuid) && d7.c.e(xmlPullParser, "mspr:pro") && xmlPullParser.next() == 4) {
                        byte[] bArrDecode2 = Base64.decode(xmlPullParser.getText(), i13);
                        byte[] bArrA2 = s5.g.a(uuid5, null, bArrDecode2);
                        if (arrayList == null || !arrayList.isEmpty() || bArrDecode2.length < 32) {
                            str = null;
                        } else {
                            x xVar = new x(bArrDecode2);
                            xVar.f();
                            xVar.g();
                            xVar.g();
                            String strO = xVar.o(xVar.g(), p9.c.f30914d);
                            String strSubstring2 = strO.contains("<KID>") ? strO.substring(strO.indexOf("<KID>") + 5, strO.indexOf("</KID>")) : null;
                            if (strSubstring2 != null) {
                                for (byte b11 : Base64.decode(strSubstring2, i13)) {
                                    StringBuilder sbD2 = q.d(strSubstring);
                                    sbD2.append(String.format("%02x", Byte.valueOf(b11)));
                                    strSubstring = sbD2.toString();
                                }
                                while (strSubstring.length() > 32) {
                                    strSubstring = strSubstring.substring(1);
                                }
                                UUID[] uuidArr3 = {UUID.fromString(strSubstring.substring(0, 8) + aw.ky + strSubstring.substring(8, 12) + aw.ky + strSubstring.substring(12, 16) + aw.ky + strSubstring.substring(16, 20) + aw.ky + strSubstring.substring(20))};
                                UUID uuid6 = c5.f.f4986b;
                                str = null;
                                arrayList.add(new DrmInitData.SchemeData(uuid6, r11, "video/mp4", s5.g.a(uuid6, uuidArr3, null)));
                            } else {
                                str = null;
                            }
                        }
                        r10 = bArrA2;
                        r11 = r11;
                    } else {
                        str = null;
                        c(xmlPullParser);
                        r10 = r10;
                        r11 = r11;
                    }
                } else {
                    str = null;
                    c(xmlPullParser);
                    r10 = r10;
                    r11 = r11;
                }
                if (d7.c.d(xmlPullParser, "ContentProtection")) {
                    break;
                    break;
                }
                str2 = str;
                i10 = 2;
                i11 = -1;
                i12 = 58;
                i13 = 0;
            }
            r10 = r12;
            r11 = attributeValue2;
            if (d7.c.d(xmlPullParser, "ContentProtection")) {
                break;
                break;
            }
            str2 = str;
            i10 = 2;
            i11 = -1;
            i12 = 58;
            i13 = 0;
        }
        return Pair.create(attributeValue, uuid != null ? new DrmInitData.SchemeData(uuid, r11, "video/mp4", r10) : str);
    }

    public static int i(XmlPullParser xmlPullParser) {
        String attributeValue = xmlPullParser.getAttributeValue(null, "contentType");
        if (TextUtils.isEmpty(attributeValue)) {
            return -1;
        }
        if (MimeTypes.BASE_TYPE_AUDIO.equals(attributeValue)) {
            return 1;
        }
        if (MimeTypes.BASE_TYPE_VIDEO.equals(attributeValue)) {
            return 2;
        }
        return "text".equals(attributeValue) ? 3 : -1;
    }

    public static e j(XmlPullParser xmlPullParser, String str) throws XmlPullParserException, IOException {
        String attributeValue = xmlPullParser.getAttributeValue(null, "schemeIdUri");
        if (attributeValue == null) {
            attributeValue = "";
        }
        String attributeValue2 = xmlPullParser.getAttributeValue(null, "value");
        if (attributeValue2 == null) {
            attributeValue2 = null;
        }
        String attributeValue3 = xmlPullParser.getAttributeValue(null, "id");
        String str2 = attributeValue3 != null ? attributeValue3 : null;
        do {
            xmlPullParser.next();
        } while (!d7.c.d(xmlPullParser, str));
        return new e(attributeValue, attributeValue2, str2);
    }

    public static long k(XmlPullParser xmlPullParser, String str, long j) {
        String attributeValue = xmlPullParser.getAttributeValue(null, str);
        if (attributeValue == null) {
            return j;
        }
        Matcher matcher = j0.f21520h.matcher(attributeValue);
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

    public static float l(XmlPullParser xmlPullParser, float f10) {
        String attributeValue = xmlPullParser.getAttributeValue(null, "frameRate");
        if (attributeValue != null) {
            Matcher matcher = f26257b.matcher(attributeValue);
            if (matcher.matches()) {
                int i10 = Integer.parseInt(matcher.group(1));
                String strGroup = matcher.group(2);
                return !TextUtils.isEmpty(strGroup) ? i10 / Integer.parseInt(strGroup) : i10;
            }
        }
        return f10;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:294:0x08b6 A[PHI: r5
      0x08b6: PHI (r5v38 java.lang.String) = (r5v37 java.lang.String), (r5v39 java.lang.String), (r5v39 java.lang.String) binds: [B:297:0x08c2, B:284:0x0898, B:699:0x08b6] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:303:0x08da  */
    /* JADX WARN: Code duplicated, block: B:306:0x08e5  */
    /* JADX WARN: Code duplicated, block: B:321:0x0925  */
    /* JADX WARN: Code duplicated, block: B:325:0x0932  */
    /* JADX WARN: Code duplicated, block: B:327:0x0948  */
    /* JADX WARN: Code duplicated, block: B:329:0x094c  */
    /* JADX WARN: Code duplicated, block: B:330:0x094e  */
    /* JADX WARN: Code duplicated, block: B:332:0x0956  */
    /* JADX WARN: Code duplicated, block: B:335:0x095f  */
    /* JADX WARN: Code duplicated, block: B:336:0x0961  */
    /* JADX WARN: Code duplicated, block: B:342:0x0976  */
    /* JADX WARN: Code duplicated, block: B:344:0x0986  */
    /* JADX WARN: Code duplicated, block: B:349:0x099b  */
    /* JADX WARN: Code duplicated, block: B:351:0x09b5  */
    /* JADX WARN: Code duplicated, block: B:353:0x09be  */
    /* JADX WARN: Code duplicated, block: B:355:0x09c8 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:356:0x09ca  */
    /* JADX WARN: Code duplicated, block: B:357:0x09cc  */
    /* JADX WARN: Code duplicated, block: B:359:0x09d3  */
    /* JADX WARN: Code duplicated, block: B:360:0x09d5  */
    /* JADX WARN: Code duplicated, block: B:363:0x09de  */
    /* JADX WARN: Code duplicated, block: B:364:0x09e0  */
    /* JADX WARN: Code duplicated, block: B:367:0x09e9  */
    /* JADX WARN: Code duplicated, block: B:368:0x09eb  */
    /* JADX WARN: Code duplicated, block: B:371:0x09f4  */
    /* JADX WARN: Code duplicated, block: B:372:0x09f6  */
    /* JADX WARN: Code duplicated, block: B:375:0x09ff  */
    /* JADX WARN: Code duplicated, block: B:376:0x0a01  */
    /* JADX WARN: Code duplicated, block: B:379:0x0a0a  */
    /* JADX WARN: Code duplicated, block: B:382:0x0a0f  */
    /* JADX WARN: Code duplicated, block: B:383:0x0a11  */
    /* JADX WARN: Code duplicated, block: B:384:0x0a14  */
    /* JADX WARN: Code duplicated, block: B:385:0x0a16  */
    /* JADX WARN: Code duplicated, block: B:386:0x0a19  */
    /* JADX WARN: Code duplicated, block: B:387:0x0a1c  */
    /* JADX WARN: Code duplicated, block: B:391:0x0a59  */
    /* JADX WARN: Code duplicated, block: B:393:0x0a68  */
    /* JADX WARN: Code duplicated, block: B:395:0x0a6e  */
    /* JADX WARN: Code duplicated, block: B:396:0x0a75  */
    /* JADX WARN: Code duplicated, block: B:398:0x0a7b  */
    /* JADX WARN: Code duplicated, block: B:400:0x0a85  */
    /* JADX WARN: Code duplicated, block: B:403:0x0a8c  */
    /* JADX WARN: Code duplicated, block: B:405:0x0a9e A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:410:0x0ac1  */
    /* JADX WARN: Code duplicated, block: B:413:0x0ac7  */
    /* JADX WARN: Code duplicated, block: B:415:0x0ad0  */
    /* JADX WARN: Code duplicated, block: B:418:0x0ad7  */
    /* JADX WARN: Code duplicated, block: B:420:0x0ae9 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:426:0x0b0c  */
    /* JADX WARN: Code duplicated, block: B:431:0x0b19  */
    /* JADX WARN: Code duplicated, block: B:434:0x0b27  */
    /* JADX WARN: Code duplicated, block: B:436:0x0b30  */
    /* JADX WARN: Code duplicated, block: B:439:0x0b45  */
    /* JADX WARN: Code duplicated, block: B:441:0x0b49  */
    /* JADX WARN: Code duplicated, block: B:443:0x0b4c A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:444:0x0b4e  */
    /* JADX WARN: Code duplicated, block: B:445:0x0b50  */
    /* JADX WARN: Code duplicated, block: B:448:0x0b76 A[LOOP:8: B:230:0x060a->B:448:0x0b76, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:484:0x0d24  */
    /* JADX WARN: Code duplicated, block: B:486:0x0d2d  */
    /* JADX WARN: Code duplicated, block: B:487:0x0d39  */
    /* JADX WARN: Code duplicated, block: B:488:0x0d3c  */
    /* JADX WARN: Code duplicated, block: B:492:0x0d4f  */
    /* JADX WARN: Code duplicated, block: B:494:0x0d5f  */
    /* JADX WARN: Code duplicated, block: B:497:0x0d65  */
    /* JADX WARN: Code duplicated, block: B:500:0x0d72  */
    /* JADX WARN: Code duplicated, block: B:502:0x0d7c  */
    /* JADX WARN: Code duplicated, block: B:504:0x0d8c  */
    /* JADX WARN: Code duplicated, block: B:505:0x0d8f  */
    /* JADX WARN: Code duplicated, block: B:508:0x0d98  */
    /* JADX WARN: Code duplicated, block: B:510:0x0da4  */
    /* JADX WARN: Code duplicated, block: B:519:0x0dcf  */
    /* JADX WARN: Code duplicated, block: B:522:0x0de7  */
    /* JADX WARN: Code duplicated, block: B:523:0x0def  */
    /* JADX WARN: Code duplicated, block: B:525:0x0df3  */
    /* JADX WARN: Code duplicated, block: B:530:0x0e2a A[LOOP:4: B:147:0x03a2->B:530:0x0e2a, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:621:0x113d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:622:0x113f  */
    /* JADX WARN: Code duplicated, block: B:625:0x115e  */
    /* JADX WARN: Code duplicated, block: B:627:0x116f  */
    /* JADX WARN: Code duplicated, block: B:629:0x1177  */
    /* JADX WARN: Code duplicated, block: B:632:0x1182 A[LOOP:3: B:116:0x0279->B:632:0x1182, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:638:0x11ca  */
    /* JADX WARN: Code duplicated, block: B:643:0x11d3  */
    /* JADX WARN: Code duplicated, block: B:645:0x11d7 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:647:0x11da  */
    /* JADX WARN: Code duplicated, block: B:651:0x11e8  */
    /* JADX WARN: Code duplicated, block: B:653:0x11f8  */
    /* JADX WARN: Code duplicated, block: B:655:0x11ff A[LOOP:0: B:29:0x0095->B:655:0x11ff, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:656:0x0e06 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:657:0x1146 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:658:0x11c6 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:661:0x111b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:662:0x0d1e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:663:0x0e0e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:671:0x0db5 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:674:0x0870 A[EDGE_INSN: B:674:0x0870->B:273:0x0870 BREAK  A[LOOP:8: B:230:0x060a->B:448:0x0b76], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:675:0x0918 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:682:0x0963 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:685:0x098e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:689:0x0ac5 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:693:0x0b0c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:696:0x0b09 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    public static c m(XmlPullParser xmlPullParser, b bVar) throws XmlPullParserException, IOException {
        String str;
        String str2;
        ArrayList arrayList;
        ArrayList arrayList2;
        long j;
        String str3;
        String str4;
        long j10;
        long j11;
        long j12;
        ByteArrayOutputStream byteArrayOutputStream;
        long j13;
        String str5;
        String str6;
        long j14;
        ArrayList arrayList3;
        String str7;
        int i10;
        ArrayList arrayList4;
        String str8;
        String str9;
        long j15;
        int i11;
        String str10;
        String str11;
        int i12;
        float f10;
        int i13;
        String str12;
        String str13;
        int i14;
        ArrayList arrayList5;
        long j16;
        long j17;
        ArrayList arrayList6;
        String str14;
        ArrayList arrayList7;
        ArrayList arrayList8;
        ArrayList arrayList9;
        ArrayList arrayList10;
        int i15;
        String str15;
        String strD;
        ArrayList arrayList11;
        String str16;
        int i16;
        int i17;
        ArrayList arrayList12;
        int i18;
        int iO;
        int i19;
        int i20;
        ArrayList arrayList13;
        Format.b bVar2;
        int i21;
        String str17;
        int i22;
        int i23;
        String str18;
        ArrayList arrayList14;
        int iH;
        int i24;
        boolean z10;
        e eVar;
        int i25;
        String str19;
        String str20;
        byte b10;
        int iO2;
        e eVar2;
        e eVar3;
        String str21;
        int i26;
        int i27;
        int i28;
        String str22;
        ArrayList arrayList15;
        ArrayList arrayList16;
        int i29;
        ArrayList arrayList17;
        Format.b bVarA;
        String str23;
        ArrayList<DrmInitData.SchemeData> arrayList18;
        ArrayList arrayList19;
        int i30;
        ArrayList arrayList20;
        ArrayList<e> arrayList21;
        Format format;
        r<b> rVar;
        k kVar;
        j aVar;
        int size;
        DrmInitData.SchemeData schemeData;
        ArrayList arrayList22;
        int i31;
        DrmInitData.SchemeData schemeData2;
        ArrayList arrayList23;
        Pair pairCreate;
        g gVar;
        long jLongValue;
        long j18;
        long j19;
        long j20;
        float f11;
        long j21;
        float f12;
        String str24;
        String str25;
        String str26;
        String str27 = null;
        String attributeValue = xmlPullParser.getAttributeValue(null, "availabilityStartTime");
        long j22 = -9223372036854775807L;
        long jH = attributeValue == null ? -9223372036854775807L : j0.H(attributeValue);
        long jK = k(xmlPullParser, "mediaPresentationDuration", -9223372036854775807L);
        long jK2 = k(xmlPullParser, "minBufferTime", -9223372036854775807L);
        boolean zEquals = "dynamic".equals(xmlPullParser.getAttributeValue(null, "type"));
        long jK3 = zEquals ? k(xmlPullParser, "minimumUpdatePeriod", -9223372036854775807L) : -9223372036854775807L;
        long jK4 = zEquals ? k(xmlPullParser, "timeShiftBufferDepth", -9223372036854775807L) : -9223372036854775807L;
        long jK5 = zEquals ? k(xmlPullParser, "suggestedPresentationDelay", -9223372036854775807L) : -9223372036854775807L;
        String attributeValue2 = xmlPullParser.getAttributeValue(null, "publishTime");
        long jH2 = attributeValue2 == null ? -9223372036854775807L : j0.H(attributeValue2);
        long jF = zEquals ? 0L : -9223372036854775807L;
        int i32 = 1;
        ArrayList arrayListA = q9.z.a(bVar);
        ArrayList arrayList24 = new ArrayList();
        ArrayList arrayList25 = new ArrayList();
        long j23 = zEquals ? -9223372036854775807L : 0L;
        h hVar = null;
        g4.k kVar2 = null;
        Uri uri = null;
        l lVar = null;
        boolean z11 = false;
        boolean z12 = false;
        while (true) {
            xmlPullParser.next();
            String str28 = "BaseURL";
            if (d7.c.e(xmlPullParser, "BaseURL")) {
                if (!z11) {
                    jF = f(xmlPullParser, jF);
                    z11 = true;
                }
                arrayList25.addAll(g(xmlPullParser, arrayListA));
            } else {
                long j24 = j22;
                String str29 = "lang";
                if (d7.c.e(xmlPullParser, "ProgramInformation")) {
                    String attributeValue3 = xmlPullParser.getAttributeValue(str27, "moreInformationURL");
                    String str30 = attributeValue3 == null ? str27 : attributeValue3;
                    String attributeValue4 = xmlPullParser.getAttributeValue(str27, "lang");
                    String str31 = attributeValue4 == null ? str27 : attributeValue4;
                    String strNextText = str27;
                    String strNextText2 = strNextText;
                    String strNextText3 = strNextText2;
                    while (true) {
                        xmlPullParser.next();
                        if (d7.c.e(xmlPullParser, "Title")) {
                            strNextText = xmlPullParser.nextText();
                        } else if (d7.c.e(xmlPullParser, "Source")) {
                            strNextText2 = xmlPullParser.nextText();
                        } else if (d7.c.e(xmlPullParser, "Copyright")) {
                            strNextText3 = xmlPullParser.nextText();
                        } else {
                            c(xmlPullParser);
                        }
                        str24 = strNextText;
                        str25 = strNextText2;
                        str26 = strNextText3;
                        if (d7.c.d(xmlPullParser, "ProgramInformation")) {
                            break;
                        }
                        strNextText = str24;
                        strNextText2 = str25;
                        strNextText3 = str26;
                    }
                    h hVar2 = new h(str24, str25, str26, str30, str31);
                    arrayListA = arrayListA;
                    arrayList25 = arrayList25;
                    hVar = hVar2;
                } else {
                    String str32 = "value";
                    String str33 = "schemeIdUri";
                    if (d7.c.e(xmlPullParser, "UTCTiming")) {
                        kVar2 = new g4.k(xmlPullParser.getAttributeValue(str27, "schemeIdUri"), xmlPullParser.getAttributeValue(str27, "value"), i32);
                    } else if (d7.c.e(xmlPullParser, "Location")) {
                        uri = Uri.parse(xmlPullParser.nextText());
                    } else if (d7.c.e(xmlPullParser, "ServiceDescription")) {
                        long j25 = j24;
                        long j26 = j25;
                        long j27 = j26;
                        float f13 = -3.4028235E38f;
                        float f14 = -3.4028235E38f;
                        while (true) {
                            xmlPullParser.next();
                            j18 = jF;
                            if (d7.c.e(xmlPullParser, "Latency")) {
                                String attributeValue5 = xmlPullParser.getAttributeValue(null, "target");
                                long j28 = attributeValue5 == null ? j24 : Long.parseLong(attributeValue5);
                                String attributeValue6 = xmlPullParser.getAttributeValue(null, "min");
                                long j29 = attributeValue6 == null ? j24 : Long.parseLong(attributeValue6);
                                String attributeValue7 = xmlPullParser.getAttributeValue(null, AppLovinMediationProvider.MAX);
                                j20 = j29;
                                j19 = j28;
                                j21 = attributeValue7 == null ? j24 : Long.parseLong(attributeValue7);
                                f11 = f13;
                            } else {
                                if (d7.c.e(xmlPullParser, "PlaybackRate")) {
                                    String attributeValue8 = xmlPullParser.getAttributeValue(null, "min");
                                    f13 = attributeValue8 == null ? -3.4028235E38f : Float.parseFloat(attributeValue8);
                                    String attributeValue9 = xmlPullParser.getAttributeValue(null, AppLovinMediationProvider.MAX);
                                    f14 = attributeValue9 == null ? -3.4028235E38f : Float.parseFloat(attributeValue9);
                                }
                                j19 = j25;
                                j20 = j26;
                                f11 = f13;
                                j21 = j27;
                            }
                            f12 = f14;
                            if (d7.c.d(xmlPullParser, "ServiceDescription")) {
                                break;
                            }
                            jF = j18;
                            j25 = j19;
                            j26 = j20;
                            j27 = j21;
                            f13 = f11;
                            f14 = f12;
                        }
                        arrayListA = arrayListA;
                        arrayList25 = arrayList25;
                        jF = j18;
                        lVar = new l(j19, j20, j21, f11, f12);
                    } else {
                        long j30 = jF;
                        if (!d7.c.e(xmlPullParser, "Period") || z12) {
                            arrayListA = arrayListA;
                            arrayList25 = arrayList25;
                            jK4 = jK4;
                            arrayList24 = arrayList24;
                            c(xmlPullParser);
                            jF = j30;
                            j23 = j23;
                        } else {
                            ArrayList arrayList26 = !arrayList25.isEmpty() ? arrayList25 : arrayListA;
                            String str34 = "id";
                            String attributeValue10 = xmlPullParser.getAttributeValue(null, "id");
                            long jK6 = k(xmlPullParser, "start", j23);
                            long j31 = jH != j24 ? jH + jK6 : j24;
                            String str35 = "Period";
                            String str36 = fv.f15045o;
                            long j32 = j31;
                            arrayListA = arrayListA;
                            arrayList25 = arrayList25;
                            long jK7 = k(xmlPullParser, fv.f15045o, j24);
                            ArrayList arrayList27 = new ArrayList();
                            ArrayList arrayList28 = new ArrayList();
                            ArrayList arrayList29 = new ArrayList();
                            long j33 = jK7;
                            long jF2 = j30;
                            k kVarS = null;
                            long j34 = -9223372036854775807L;
                            boolean z13 = false;
                            while (true) {
                                xmlPullParser.next();
                                if (d7.c.e(xmlPullParser, str28)) {
                                    if (!z13) {
                                        jF2 = f(xmlPullParser, jF2);
                                        z13 = true;
                                    }
                                    arrayList29.addAll(g(xmlPullParser, arrayList26));
                                    str4 = str34;
                                    arrayList2 = arrayList29;
                                    j10 = jF2;
                                    j = j23;
                                    str28 = str28;
                                    str3 = str33;
                                    arrayList = arrayList26;
                                    str = str36;
                                    str29 = str29;
                                    str2 = str32;
                                    arrayList24 = arrayList24;
                                    j11 = j32;
                                    arrayList27 = arrayList27;
                                    arrayList28 = arrayList28;
                                    j12 = j33;
                                } else {
                                    str = str36;
                                    str2 = str32;
                                    arrayList = arrayList26;
                                    String str37 = "SegmentTemplate";
                                    if (d7.c.e(xmlPullParser, "AdaptationSet")) {
                                        arrayList2 = arrayList29;
                                        ArrayList arrayList30 = !arrayList29.isEmpty() ? arrayList2 : arrayList;
                                        String attributeValue11 = xmlPullParser.getAttributeValue(null, str34);
                                        int i33 = attributeValue11 == null ? -1 : Integer.parseInt(attributeValue11);
                                        int i34 = i(xmlPullParser);
                                        long j35 = jF2;
                                        String attributeValue12 = xmlPullParser.getAttributeValue(null, "mimeType");
                                        String str38 = "codecs";
                                        String attributeValue13 = xmlPullParser.getAttributeValue(null, "codecs");
                                        String str39 = "AdaptationSet";
                                        String attributeValue14 = xmlPullParser.getAttributeValue(null, "width");
                                        int i35 = attributeValue14 == null ? -1 : Integer.parseInt(attributeValue14);
                                        j = j23;
                                        String attributeValue15 = xmlPullParser.getAttributeValue(null, "height");
                                        int i36 = attributeValue15 == null ? -1 : Integer.parseInt(attributeValue15);
                                        float fL = l(xmlPullParser, -1.0f);
                                        String str40 = str33;
                                        String attributeValue16 = xmlPullParser.getAttributeValue(null, "audioSamplingRate");
                                        int i37 = attributeValue16 == null ? -1 : Integer.parseInt(attributeValue16);
                                        String attributeValue17 = xmlPullParser.getAttributeValue(null, str29);
                                        long j36 = jK4;
                                        String attributeValue18 = xmlPullParser.getAttributeValue(null, "label");
                                        ArrayList arrayList31 = new ArrayList();
                                        ArrayList arrayList32 = new ArrayList();
                                        String text = attributeValue18;
                                        ArrayList arrayList33 = new ArrayList();
                                        ArrayList arrayList34 = arrayList32;
                                        ArrayList arrayList35 = new ArrayList();
                                        String str41 = "SegmentList";
                                        ArrayList arrayList36 = new ArrayList();
                                        String str42 = "SegmentBase";
                                        ArrayList arrayList37 = new ArrayList();
                                        String str43 = "audioSamplingRate";
                                        ArrayList arrayList38 = new ArrayList();
                                        ArrayList arrayList39 = new ArrayList();
                                        float f15 = fL;
                                        ArrayList arrayList40 = new ArrayList();
                                        String str44 = str34;
                                        String str45 = "mimeType";
                                        String str46 = "width";
                                        k kVarS2 = kVarS;
                                        long j37 = j34;
                                        long jF3 = j35;
                                        String str47 = attributeValue17;
                                        boolean z14 = false;
                                        int iE = -1;
                                        String str48 = "height";
                                        int i38 = i34;
                                        String str49 = null;
                                        while (true) {
                                            xmlPullParser.next();
                                            if (d7.c.e(xmlPullParser, str28)) {
                                                if (!z14) {
                                                    jF3 = f(xmlPullParser, jF3);
                                                    z14 = true;
                                                }
                                                arrayList39.addAll(g(xmlPullParser, arrayList30));
                                                i10 = i38;
                                                jF3 = jF3;
                                                arrayList3 = arrayList30;
                                            } else {
                                                arrayList3 = arrayList30;
                                                if (d7.c.e(xmlPullParser, "ContentProtection")) {
                                                    Pair pairH = h(xmlPullParser, arrayList40);
                                                    jF3 = jF3;
                                                    Object obj = pairH.first;
                                                    if (obj != null) {
                                                        str49 = (String) obj;
                                                    }
                                                    Object obj2 = pairH.second;
                                                    if (obj2 != null) {
                                                        arrayList31.add((DrmInitData.SchemeData) obj2);
                                                    }
                                                } else {
                                                    jF3 = jF3;
                                                    if (d7.c.e(xmlPullParser, "ContentComponent")) {
                                                        String attributeValue19 = xmlPullParser.getAttributeValue(null, str29);
                                                        if (str47 == null) {
                                                            str47 = attributeValue19;
                                                        } else if (attributeValue19 != null) {
                                                            d7.a.d(str47.equals(attributeValue19));
                                                        }
                                                        int i39 = i(xmlPullParser);
                                                        if (i38 == -1) {
                                                            i38 = i39;
                                                        } else if (i39 != -1) {
                                                            d7.a.d(i38 == i39);
                                                        }
                                                    } else {
                                                        if (d7.c.e(xmlPullParser, "Role")) {
                                                            arrayList35.add(j(xmlPullParser, "Role"));
                                                        } else {
                                                            String str50 = "AudioChannelConfiguration";
                                                            if (d7.c.e(xmlPullParser, "AudioChannelConfiguration")) {
                                                                iE = e(xmlPullParser);
                                                            } else if (d7.c.e(xmlPullParser, "Accessibility")) {
                                                                arrayList33.add(j(xmlPullParser, "Accessibility"));
                                                            } else if (d7.c.e(xmlPullParser, "EssentialProperty")) {
                                                                arrayList36.add(j(xmlPullParser, "EssentialProperty"));
                                                            } else {
                                                                str29 = str29;
                                                                if (d7.c.e(xmlPullParser, "SupplementalProperty")) {
                                                                    arrayList37.add(j(xmlPullParser, "SupplementalProperty"));
                                                                    arrayList36 = arrayList36;
                                                                    arrayList24 = arrayList24;
                                                                    j32 = j32;
                                                                    arrayList27 = arrayList27;
                                                                    arrayList28 = arrayList28;
                                                                    str37 = str37;
                                                                    j35 = j35;
                                                                    str7 = str39;
                                                                    str40 = str40;
                                                                    arrayList34 = arrayList34;
                                                                    str42 = str42;
                                                                    str43 = str43;
                                                                    arrayList38 = arrayList38;
                                                                    f15 = f15;
                                                                    str46 = str46;
                                                                    str44 = str44;
                                                                    arrayList40 = arrayList40;
                                                                    arrayList33 = arrayList33;
                                                                    arrayList35 = arrayList35;
                                                                    arrayList4 = arrayList37;
                                                                    j12 = j33;
                                                                    jK4 = j36;
                                                                    str8 = str41;
                                                                    str9 = str47;
                                                                    arrayList39 = arrayList39;
                                                                    j15 = j37;
                                                                    j37 = j15;
                                                                    str47 = str9;
                                                                    text = text;
                                                                    i10 = i38;
                                                                    str39 = str7;
                                                                } else {
                                                                    String str51 = "SupplementalProperty";
                                                                    String str52 = "Representation";
                                                                    String str53 = "InbandEventStream";
                                                                    if (d7.c.e(xmlPullParser, "Representation")) {
                                                                        ArrayList arrayList41 = !arrayList39.isEmpty() ? arrayList39 : arrayList3;
                                                                        arrayList31 = arrayList31;
                                                                        String str54 = "ContentProtection";
                                                                        String str55 = str44;
                                                                        String str56 = "EssentialProperty";
                                                                        String attributeValue20 = xmlPullParser.getAttributeValue(null, str55);
                                                                        str44 = str55;
                                                                        String attributeValue21 = xmlPullParser.getAttributeValue(null, "bandwidth");
                                                                        if (attributeValue21 == null) {
                                                                            str10 = str45;
                                                                            i11 = -1;
                                                                        } else {
                                                                            String str57 = str45;
                                                                            i11 = Integer.parseInt(attributeValue21);
                                                                            str10 = str57;
                                                                        }
                                                                        String attributeValue22 = xmlPullParser.getAttributeValue(null, str10);
                                                                        String str58 = attributeValue22 == null ? attributeValue12 : attributeValue22;
                                                                        String attributeValue23 = xmlPullParser.getAttributeValue(null, str38);
                                                                        str45 = str10;
                                                                        String str59 = str46;
                                                                        String str60 = attributeValue23 == null ? attributeValue13 : attributeValue23;
                                                                        String attributeValue24 = xmlPullParser.getAttributeValue(null, str59);
                                                                        if (attributeValue24 == null) {
                                                                            str11 = str48;
                                                                            i12 = i35;
                                                                        } else {
                                                                            str11 = str48;
                                                                            i12 = Integer.parseInt(attributeValue24);
                                                                        }
                                                                        String attributeValue25 = xmlPullParser.getAttributeValue(null, str11);
                                                                        if (attributeValue25 == null) {
                                                                            f10 = f15;
                                                                            i13 = i36;
                                                                        } else {
                                                                            f10 = f15;
                                                                            i13 = Integer.parseInt(attributeValue25);
                                                                        }
                                                                        float fL2 = l(xmlPullParser, f10);
                                                                        f15 = f10;
                                                                        String str61 = str43;
                                                                        String attributeValue26 = xmlPullParser.getAttributeValue(null, str61);
                                                                        int i40 = attributeValue26 == null ? i37 : Integer.parseInt(attributeValue26);
                                                                        float f16 = fL2;
                                                                        ArrayList arrayList42 = new ArrayList();
                                                                        ArrayList arrayList43 = new ArrayList();
                                                                        ArrayList arrayList44 = new ArrayList(arrayList36);
                                                                        arrayList36 = arrayList36;
                                                                        ArrayList arrayList45 = new ArrayList(arrayList37);
                                                                        arrayList4 = arrayList37;
                                                                        ArrayList arrayList46 = new ArrayList();
                                                                        int i41 = i40;
                                                                        str43 = str61;
                                                                        int i42 = i38;
                                                                        arrayList40 = arrayList40;
                                                                        k kVarS3 = kVarS2;
                                                                        long j38 = j37;
                                                                        int iE2 = iE;
                                                                        long jF4 = jF3;
                                                                        String str62 = null;
                                                                        boolean z15 = false;
                                                                        while (true) {
                                                                            xmlPullParser.next();
                                                                            if (d7.c.e(xmlPullParser, str28)) {
                                                                                if (!z15) {
                                                                                    jF4 = f(xmlPullParser, jF4);
                                                                                    z15 = true;
                                                                                }
                                                                                str38 = str38;
                                                                                arrayList46.addAll(g(xmlPullParser, arrayList41));
                                                                            } else {
                                                                                str38 = str38;
                                                                                if (d7.c.e(xmlPullParser, str50)) {
                                                                                    iE2 = e(xmlPullParser);
                                                                                } else {
                                                                                    String str63 = str42;
                                                                                    if (d7.c.e(xmlPullParser, str63)) {
                                                                                        kVarS3 = q(xmlPullParser, (k.e) kVarS3);
                                                                                        str12 = str63;
                                                                                        arrayList8 = arrayList42;
                                                                                        arrayList9 = arrayList43;
                                                                                        i15 = iE2;
                                                                                        j32 = j32;
                                                                                        j35 = j35;
                                                                                        str46 = str59;
                                                                                        str48 = str11;
                                                                                        arrayList5 = arrayList33;
                                                                                        arrayList10 = arrayList44;
                                                                                        jK4 = j36;
                                                                                        j16 = jF4;
                                                                                        j17 = j33;
                                                                                        i14 = i42;
                                                                                        str13 = str47;
                                                                                        str62 = str62;
                                                                                    } else {
                                                                                        str50 = str50;
                                                                                        String str64 = str41;
                                                                                        if (d7.c.e(xmlPullParser, str64)) {
                                                                                            str28 = str28;
                                                                                            arrayList39 = arrayList39;
                                                                                            long jF5 = f(xmlPullParser, j38);
                                                                                            str41 = str64;
                                                                                            str12 = str63;
                                                                                            arrayList46 = arrayList46;
                                                                                            arrayList24 = arrayList24;
                                                                                            long j39 = j32;
                                                                                            arrayList27 = arrayList27;
                                                                                            arrayList28 = arrayList28;
                                                                                            j35 = j35;
                                                                                            str39 = str39;
                                                                                            str40 = str40;
                                                                                            str46 = str59;
                                                                                            arrayList34 = arrayList34;
                                                                                            arrayList38 = arrayList38;
                                                                                            str48 = str11;
                                                                                            arrayList31 = arrayList31;
                                                                                            str44 = str44;
                                                                                            arrayList40 = arrayList40;
                                                                                            i41 = i41;
                                                                                            arrayList5 = arrayList33;
                                                                                            arrayList35 = arrayList35;
                                                                                            arrayList41 = arrayList41;
                                                                                            long j40 = j36;
                                                                                            int i43 = i11;
                                                                                            str45 = str45;
                                                                                            long j41 = j33;
                                                                                            str13 = str47;
                                                                                            i14 = i42;
                                                                                            kVarS3 = r(xmlPullParser, (k.b) kVarS3, j39, j41, jF4, jF5, j40);
                                                                                            j16 = jF4;
                                                                                            j17 = j41;
                                                                                            arrayList10 = arrayList44;
                                                                                            jK4 = j40;
                                                                                            i11 = i43;
                                                                                            str37 = str37;
                                                                                            f16 = f16;
                                                                                            str53 = str53;
                                                                                            arrayList4 = arrayList4;
                                                                                            arrayList8 = arrayList42;
                                                                                            j38 = jF5;
                                                                                            str56 = str56;
                                                                                            str51 = str51;
                                                                                            str54 = str54;
                                                                                            j32 = j39;
                                                                                            arrayList45 = arrayList45;
                                                                                            arrayList9 = arrayList43;
                                                                                        } else {
                                                                                            str41 = str64;
                                                                                            str12 = str63;
                                                                                            str28 = str28;
                                                                                            arrayList39 = arrayList39;
                                                                                            arrayList46 = arrayList46;
                                                                                            arrayList24 = arrayList24;
                                                                                            arrayList27 = arrayList27;
                                                                                            arrayList28 = arrayList28;
                                                                                            String str65 = str37;
                                                                                            str39 = str39;
                                                                                            str40 = str40;
                                                                                            arrayList34 = arrayList34;
                                                                                            arrayList38 = arrayList38;
                                                                                            String str66 = str56;
                                                                                            arrayList31 = arrayList31;
                                                                                            str44 = str44;
                                                                                            arrayList40 = arrayList40;
                                                                                            i41 = i41;
                                                                                            arrayList35 = arrayList35;
                                                                                            arrayList41 = arrayList41;
                                                                                            int i44 = i11;
                                                                                            str45 = str45;
                                                                                            long j42 = j33;
                                                                                            str13 = str47;
                                                                                            long j43 = j32;
                                                                                            j35 = j35;
                                                                                            str46 = str59;
                                                                                            str48 = str11;
                                                                                            i14 = i42;
                                                                                            arrayList5 = arrayList33;
                                                                                            long j44 = j36;
                                                                                            j16 = jF4;
                                                                                            j17 = j42;
                                                                                            if (d7.c.e(xmlPullParser, str65)) {
                                                                                                jK4 = j44;
                                                                                                long jF6 = f(xmlPullParser, j38);
                                                                                                str37 = str65;
                                                                                                arrayList6 = arrayList44;
                                                                                                str14 = str66;
                                                                                                i11 = i44;
                                                                                                arrayList7 = arrayList45;
                                                                                                f16 = f16;
                                                                                                str54 = str54;
                                                                                                ArrayList arrayList47 = arrayList4;
                                                                                                arrayList8 = arrayList42;
                                                                                                arrayList9 = arrayList43;
                                                                                                kVarS3 = s(xmlPullParser, (k.c) kVarS3, arrayList47, j43, j17, j16, jF6, jK4);
                                                                                                arrayList4 = arrayList47;
                                                                                                j17 = j17;
                                                                                                j43 = j43;
                                                                                                j38 = jF6;
                                                                                            } else {
                                                                                                str37 = str65;
                                                                                                arrayList6 = arrayList44;
                                                                                                str14 = str66;
                                                                                                i11 = i44;
                                                                                                arrayList7 = arrayList45;
                                                                                                f16 = f16;
                                                                                                str54 = str54;
                                                                                                arrayList4 = arrayList4;
                                                                                                arrayList8 = arrayList42;
                                                                                                arrayList9 = arrayList43;
                                                                                                jK4 = j44;
                                                                                                if (d7.c.e(xmlPullParser, str54)) {
                                                                                                    Pair pairH2 = h(xmlPullParser, null);
                                                                                                    Object obj3 = pairH2.first;
                                                                                                    if (obj3 != null) {
                                                                                                        str62 = (String) obj3;
                                                                                                    }
                                                                                                    Object obj4 = pairH2.second;
                                                                                                    if (obj4 != null) {
                                                                                                        arrayList8.add((DrmInitData.SchemeData) obj4);
                                                                                                    }
                                                                                                    j38 = j38;
                                                                                                } else {
                                                                                                    str53 = str53;
                                                                                                    if (d7.c.e(xmlPullParser, str53)) {
                                                                                                        arrayList9.add(j(xmlPullParser, str53));
                                                                                                        arrayList45 = arrayList7;
                                                                                                        str56 = str14;
                                                                                                        str51 = str51;
                                                                                                        arrayList10 = arrayList6;
                                                                                                    } else {
                                                                                                        str56 = str14;
                                                                                                        if (d7.c.e(xmlPullParser, str56)) {
                                                                                                            arrayList10 = arrayList6;
                                                                                                            arrayList10.add(j(xmlPullParser, str56));
                                                                                                            arrayList45 = arrayList7;
                                                                                                            str51 = str51;
                                                                                                        } else {
                                                                                                            str51 = str51;
                                                                                                            arrayList10 = arrayList6;
                                                                                                            if (d7.c.e(xmlPullParser, str51)) {
                                                                                                                arrayList45 = arrayList7;
                                                                                                                arrayList45.add(j(xmlPullParser, str51));
                                                                                                            } else {
                                                                                                                arrayList45 = arrayList7;
                                                                                                                c(xmlPullParser);
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                    j32 = j43;
                                                                                                }
                                                                                            }
                                                                                            arrayList45 = arrayList7;
                                                                                            str56 = str14;
                                                                                            str51 = str51;
                                                                                            str53 = str53;
                                                                                            str62 = str62;
                                                                                            i15 = iE2;
                                                                                            arrayList10 = arrayList6;
                                                                                            j32 = j43;
                                                                                            str52 = str52;
                                                                                        }
                                                                                        i15 = iE2;
                                                                                    }
                                                                                }
                                                                                if (d7.c.d(xmlPullParser, str52)) {
                                                                                    break;
                                                                                }
                                                                                long j45 = j17;
                                                                                arrayList42 = arrayList8;
                                                                                int i45 = i14;
                                                                                iE2 = i15;
                                                                                str47 = str13;
                                                                                str52 = str52;
                                                                                str56 = str56;
                                                                                arrayList43 = arrayList9;
                                                                                arrayList40 = arrayList40;
                                                                                arrayList4 = arrayList4;
                                                                                arrayList45 = arrayList45;
                                                                                str11 = str48;
                                                                                jF4 = j16;
                                                                                j38 = j38;
                                                                                str45 = str45;
                                                                                j33 = j45;
                                                                                str62 = str62;
                                                                                str38 = str38;
                                                                                str28 = str28;
                                                                                arrayList28 = arrayList28;
                                                                                arrayList31 = arrayList31;
                                                                                arrayList34 = arrayList34;
                                                                                arrayList38 = arrayList38;
                                                                                i41 = i41;
                                                                                str40 = str40;
                                                                                str39 = str39;
                                                                                str44 = str44;
                                                                                f16 = f16;
                                                                                str37 = str37;
                                                                                j36 = jK4;
                                                                                str54 = str54;
                                                                                i42 = i45;
                                                                                arrayList41 = arrayList41;
                                                                                arrayList24 = arrayList24;
                                                                                i11 = i11;
                                                                                arrayList35 = arrayList35;
                                                                                str59 = str46;
                                                                                arrayList46 = arrayList46;
                                                                                arrayList27 = arrayList27;
                                                                                arrayList44 = arrayList10;
                                                                                arrayList33 = arrayList5;
                                                                                j35 = j35;
                                                                                j32 = j32;
                                                                                str53 = str53;
                                                                                str51 = str51;
                                                                                arrayList39 = arrayList39;
                                                                                str50 = str50;
                                                                                str42 = str12;
                                                                                str41 = str41;
                                                                            }
                                                                            str12 = str42;
                                                                            arrayList8 = arrayList42;
                                                                            arrayList9 = arrayList43;
                                                                            i15 = iE2;
                                                                            j32 = j32;
                                                                            j35 = j35;
                                                                            str46 = str59;
                                                                            str48 = str11;
                                                                            arrayList5 = arrayList33;
                                                                            arrayList10 = arrayList44;
                                                                            jK4 = j36;
                                                                            j16 = jF4;
                                                                            j17 = j33;
                                                                            i14 = i42;
                                                                            str13 = str47;
                                                                            str62 = str62;
                                                                            if (d7.c.d(xmlPullParser, str52)) {
                                                                                break;
                                                                                break;
                                                                            }
                                                                            long j46 = j17;
                                                                            arrayList42 = arrayList8;
                                                                            int i46 = i14;
                                                                            iE2 = i15;
                                                                            str47 = str13;
                                                                            str52 = str52;
                                                                            str56 = str56;
                                                                            arrayList43 = arrayList9;
                                                                            arrayList40 = arrayList40;
                                                                            arrayList4 = arrayList4;
                                                                            arrayList45 = arrayList45;
                                                                            str11 = str48;
                                                                            jF4 = j16;
                                                                            j38 = j38;
                                                                            str45 = str45;
                                                                            j33 = j46;
                                                                            str62 = str62;
                                                                            str38 = str38;
                                                                            str28 = str28;
                                                                            arrayList28 = arrayList28;
                                                                            arrayList31 = arrayList31;
                                                                            arrayList34 = arrayList34;
                                                                            arrayList38 = arrayList38;
                                                                            i41 = i41;
                                                                            str40 = str40;
                                                                            str39 = str39;
                                                                            str44 = str44;
                                                                            f16 = f16;
                                                                            str37 = str37;
                                                                            j36 = jK4;
                                                                            str54 = str54;
                                                                            i42 = i46;
                                                                            arrayList41 = arrayList41;
                                                                            arrayList24 = arrayList24;
                                                                            i11 = i11;
                                                                            arrayList35 = arrayList35;
                                                                            str59 = str46;
                                                                            arrayList46 = arrayList46;
                                                                            arrayList27 = arrayList27;
                                                                            arrayList44 = arrayList10;
                                                                            arrayList33 = arrayList5;
                                                                            j35 = j35;
                                                                            j32 = j32;
                                                                            str53 = str53;
                                                                            str51 = str51;
                                                                            arrayList39 = arrayList39;
                                                                            str50 = str50;
                                                                            str42 = str12;
                                                                            str41 = str41;
                                                                        }
                                                                        if (s.j(str58)) {
                                                                            strD = s.a(str60);
                                                                        } else {
                                                                            if (s.l(str58)) {
                                                                                strD = s.i(str60);
                                                                            } else if (s.k(str58)) {
                                                                                str15 = str58;
                                                                                if (!"application/x-rawcc".equals(str15)) {
                                                                                    strD = str15;
                                                                                } else if (str60 != null) {
                                                                                    String[] strArrM = j0.M(str60);
                                                                                    int length = strArrM.length;
                                                                                    int i47 = 0;
                                                                                    while (true) {
                                                                                        if (i47 < length) {
                                                                                            String strD2 = s.d(strArrM[i47]);
                                                                                            if (strD2 != null && s.k(strD2)) {
                                                                                                strD = strD2;
                                                                                                break;
                                                                                            }
                                                                                            i47++;
                                                                                        } else {
                                                                                            strD = null;
                                                                                        }
                                                                                    }
                                                                                } else {
                                                                                    strD = null;
                                                                                }
                                                                            } else {
                                                                                str15 = str58;
                                                                                if ("application/mp4".equals(str15)) {
                                                                                    strD = s.d(str60);
                                                                                    if ("text/vtt".equals(strD)) {
                                                                                        strD = "application/x-mp4-vtt";
                                                                                    }
                                                                                } else {
                                                                                    strD = null;
                                                                                }
                                                                            }
                                                                            if ("audio/eac3".equals(strD)) {
                                                                                i27 = 0;
                                                                                while (true) {
                                                                                    str16 = "ec+3";
                                                                                    if (i27 < arrayList45.size()) {
                                                                                        arrayList11 = arrayList45;
                                                                                        strD = "audio/eac3";
                                                                                        break;
                                                                                    }
                                                                                    e eVar4 = (e) arrayList45.get(i27);
                                                                                    i28 = i27;
                                                                                    str22 = eVar4.f26268a;
                                                                                    String str67 = eVar4.f26269b;
                                                                                    arrayList11 = arrayList45;
                                                                                    if ((!"tag:dolby.com,2018:dash:EC3_ExtensionType:2018".equals(str22) && "JOC".equals(str67)) || ("tag:dolby.com,2014:dash:DolbyDigitalPlusExtensionType:2014".equals(str22) && "ec+3".equals(str67))) {
                                                                                        strD = "audio/eac3-joc";
                                                                                        break;
                                                                                    }
                                                                                    i27 = i28 + 1;
                                                                                    arrayList45 = arrayList11;
                                                                                }
                                                                                if (!"audio/eac3-joc".equals(strD)) {
                                                                                }
                                                                                i16 = 0;
                                                                                i17 = 0;
                                                                                while (i17 < arrayList35.size()) {
                                                                                    ArrayList arrayList48 = arrayList35;
                                                                                    int i48 = i17;
                                                                                    eVar3 = (e) arrayList48.get(i17);
                                                                                    long j47 = j17;
                                                                                    if (!cd.f.j("urn:mpeg:dash:role:2011", eVar3.f26268a)) {
                                                                                        str21 = eVar3.f26269b;
                                                                                        if (str21 != null) {
                                                                                            i26 = 0;
                                                                                        } else if (!str21.equals("forced_subtitle")) {
                                                                                            i26 = 2;
                                                                                        } else if (str21.equals("main")) {
                                                                                            i26 = 1;
                                                                                        } else {
                                                                                            i26 = 0;
                                                                                        }
                                                                                        i16 |= i26;
                                                                                    }
                                                                                    i17 = i48 + 1;
                                                                                    arrayList35 = arrayList48;
                                                                                    j17 = j47;
                                                                                }
                                                                                long j48 = j17;
                                                                                arrayList12 = arrayList35;
                                                                                i18 = 0;
                                                                                iO = 0;
                                                                                while (i18 < arrayList12.size()) {
                                                                                    eVar2 = (e) arrayList12.get(i18);
                                                                                    int i49 = i18;
                                                                                    if (cd.f.j("urn:mpeg:dash:role:2011", eVar2.f26268a)) {
                                                                                        iO = o(eVar2.f26269b) | iO;
                                                                                    }
                                                                                    i18 = i49 + 1;
                                                                                }
                                                                                int i50 = iO;
                                                                                i19 = 0;
                                                                                i20 = 0;
                                                                                while (i19 < arrayList5.size()) {
                                                                                    ArrayList arrayList49 = arrayList5;
                                                                                    int i51 = i19;
                                                                                    eVar = (e) arrayList49.get(i19);
                                                                                    i25 = i20;
                                                                                    str19 = eVar.f26268a;
                                                                                    ArrayList arrayList50 = arrayList12;
                                                                                    str20 = eVar.f26269b;
                                                                                    if (cd.f.j("urn:mpeg:dash:role:2011", str19)) {
                                                                                        iO2 = o(str20);
                                                                                    } else {
                                                                                        if (cd.f.j("urn:tva:metadata:cs:AudioPurposeCS:2007", eVar.f26268a)) {
                                                                                            i20 = i25;
                                                                                        } else if (str20 == null) {
                                                                                            switch (str20.hashCode()) {
                                                                                                case 49:
                                                                                                    if (str20.equals("1")) {
                                                                                                        b10 = 0;
                                                                                                    } else {
                                                                                                        b10 = -1;
                                                                                                    }
                                                                                                    break;
                                                                                                case 50:
                                                                                                    if (str20.equals("2")) {
                                                                                                        b10 = 1;
                                                                                                    } else {
                                                                                                        b10 = -1;
                                                                                                    }
                                                                                                    break;
                                                                                                case 51:
                                                                                                    if (str20.equals("3")) {
                                                                                                        b10 = 2;
                                                                                                    } else {
                                                                                                        b10 = -1;
                                                                                                    }
                                                                                                    break;
                                                                                                case 52:
                                                                                                    if (str20.equals("4")) {
                                                                                                        b10 = 3;
                                                                                                    } else {
                                                                                                        b10 = -1;
                                                                                                    }
                                                                                                    break;
                                                                                                case 53:
                                                                                                default:
                                                                                                    b10 = -1;
                                                                                                    break;
                                                                                                case 54:
                                                                                                    if (str20.equals("6")) {
                                                                                                        b10 = 4;
                                                                                                    } else {
                                                                                                        b10 = -1;
                                                                                                    }
                                                                                                    break;
                                                                                            }
                                                                                            switch (b10) {
                                                                                                case 0:
                                                                                                    iO2 = 512;
                                                                                                    break;
                                                                                                case 1:
                                                                                                    iO2 = 2048;
                                                                                                    break;
                                                                                                case 2:
                                                                                                    iO2 = 4;
                                                                                                    break;
                                                                                                case 3:
                                                                                                    iO2 = 8;
                                                                                                    break;
                                                                                                case 4:
                                                                                                    iO2 = 1;
                                                                                                    break;
                                                                                                default:
                                                                                                    iO2 = 0;
                                                                                                    break;
                                                                                            }
                                                                                        } else {
                                                                                            iO2 = 0;
                                                                                        }
                                                                                        i19 = i51 + 1;
                                                                                        arrayList5 = arrayList49;
                                                                                        arrayList12 = arrayList50;
                                                                                    }
                                                                                    i20 = i25 | iO2;
                                                                                    i19 = i51 + 1;
                                                                                    arrayList5 = arrayList49;
                                                                                    arrayList12 = arrayList50;
                                                                                }
                                                                                ArrayList arrayList51 = arrayList12;
                                                                                arrayList13 = arrayList5;
                                                                                int iP = i50 | i20 | p(arrayList10) | p(arrayList11);
                                                                                bVar2 = new Format.b();
                                                                                bVar2.f9439a = attributeValue20;
                                                                                bVar2.j = str15;
                                                                                bVar2.f9448k = strD;
                                                                                bVar2.f9446h = str16;
                                                                                bVar2.f9445g = i11;
                                                                                bVar2.f9442d = i16;
                                                                                bVar2.f9443e = iP;
                                                                                String str68 = str13;
                                                                                bVar2.f9441c = str68;
                                                                                if (s.l(strD)) {
                                                                                    bVar2.f9453p = i12;
                                                                                    bVar2.f9454q = i13;
                                                                                    bVar2.f9455r = f16;
                                                                                } else if (s.j(strD)) {
                                                                                    bVar2.f9460x = i15;
                                                                                    bVar2.f9461y = i41;
                                                                                } else {
                                                                                    if (s.k(strD)) {
                                                                                        if ("application/cea-608".equals(strD)) {
                                                                                            i23 = 0;
                                                                                            while (true) {
                                                                                                if (i23 < arrayList13.size()) {
                                                                                                    e eVar5 = (e) arrayList13.get(i23);
                                                                                                    str18 = eVar5.f26268a;
                                                                                                    String str69 = eVar5.f26269b;
                                                                                                    if (!"urn:scte:dash:cc:cea-608:2015".equals(str18) && str69 != null) {
                                                                                                        Matcher matcher = f26258c.matcher(str69);
                                                                                                        if (matcher.matches()) {
                                                                                                            i22 = Integer.parseInt(matcher.group(1));
                                                                                                            break;
                                                                                                        }
                                                                                                        p.f("MpdParser", "Unable to parse CEA-608 channel number from: ".concat(str69));
                                                                                                    }
                                                                                                    i23++;
                                                                                                } else {
                                                                                                    i22 = -1;
                                                                                                }
                                                                                            }
                                                                                        } else if ("application/cea-708".equals(strD)) {
                                                                                            i21 = 0;
                                                                                            while (true) {
                                                                                                if (i21 < arrayList13.size()) {
                                                                                                    e eVar6 = (e) arrayList13.get(i21);
                                                                                                    str17 = eVar6.f26268a;
                                                                                                    String str70 = eVar6.f26269b;
                                                                                                    if (!"urn:scte:dash:cc:cea-708:2015".equals(str17) && str70 != null) {
                                                                                                        Matcher matcher2 = f26259d.matcher(str70);
                                                                                                        if (matcher2.matches()) {
                                                                                                            i22 = Integer.parseInt(matcher2.group(1));
                                                                                                            break;
                                                                                                        }
                                                                                                        p.f("MpdParser", "Unable to parse CEA-708 service block number from: ".concat(str70));
                                                                                                    }
                                                                                                    i21++;
                                                                                                } else {
                                                                                                    i22 = -1;
                                                                                                }
                                                                                            }
                                                                                        } else {
                                                                                            i22 = -1;
                                                                                        }
                                                                                        bVar2.C = i22;
                                                                                    }
                                                                                    Format format2 = new Format(bVar2);
                                                                                    if (kVarS3 == null) {
                                                                                        kVarS3 = new k.e();
                                                                                    }
                                                                                    k kVar3 = kVarS3;
                                                                                    if (arrayList46.isEmpty()) {
                                                                                        arrayList14 = arrayList41;
                                                                                    } else {
                                                                                        arrayList14 = arrayList46;
                                                                                    }
                                                                                    a aVar2 = new a(format2, arrayList14, kVar3, str62, arrayList8, arrayList9);
                                                                                    iH = s.h(format2.f9425l);
                                                                                    i24 = i14;
                                                                                    if (i24 == -1) {
                                                                                        i24 = iH;
                                                                                    } else if (iH != -1) {
                                                                                        if (i24 == iH) {
                                                                                            z10 = true;
                                                                                        } else {
                                                                                            z10 = false;
                                                                                        }
                                                                                        d7.a.d(z10);
                                                                                    }
                                                                                    ArrayList arrayList52 = arrayList38;
                                                                                    arrayList52.add(aVar2);
                                                                                    str47 = str68;
                                                                                    arrayList33 = arrayList13;
                                                                                    arrayList38 = arrayList52;
                                                                                    i10 = i24;
                                                                                    arrayList35 = arrayList51;
                                                                                    text = text;
                                                                                    jF3 = jF3;
                                                                                    j12 = j48;
                                                                                    arrayList34 = arrayList34;
                                                                                    str42 = str12;
                                                                                    str8 = str41;
                                                                                    str39 = str39;
                                                                                    str37 = str37;
                                                                                }
                                                                                Format format3 = new Format(bVar2);
                                                                                if (kVarS3 == null) {
                                                                                    kVarS3 = new k.e();
                                                                                }
                                                                                k kVar4 = kVarS3;
                                                                                if (arrayList46.isEmpty()) {
                                                                                    arrayList14 = arrayList46;
                                                                                } else {
                                                                                    arrayList14 = arrayList41;
                                                                                }
                                                                                a aVar3 = new a(format3, arrayList14, kVar4, str62, arrayList8, arrayList9);
                                                                                iH = s.h(format3.f9425l);
                                                                                i24 = i14;
                                                                                if (i24 == -1) {
                                                                                    i24 = iH;
                                                                                } else if (iH != -1) {
                                                                                    if (i24 == iH) {
                                                                                        z10 = true;
                                                                                    } else {
                                                                                        z10 = false;
                                                                                    }
                                                                                    d7.a.d(z10);
                                                                                }
                                                                                ArrayList arrayList53 = arrayList38;
                                                                                arrayList53.add(aVar3);
                                                                                str47 = str68;
                                                                                arrayList33 = arrayList13;
                                                                                arrayList38 = arrayList53;
                                                                                i10 = i24;
                                                                                arrayList35 = arrayList51;
                                                                                text = text;
                                                                                jF3 = jF3;
                                                                                j12 = j48;
                                                                                arrayList34 = arrayList34;
                                                                                str42 = str12;
                                                                                str8 = str41;
                                                                                str39 = str39;
                                                                                str37 = str37;
                                                                            } else {
                                                                                arrayList11 = arrayList45;
                                                                            }
                                                                            str16 = str60;
                                                                            i16 = 0;
                                                                            i17 = 0;
                                                                            while (i17 < arrayList35.size()) {
                                                                                ArrayList arrayList410 = arrayList35;
                                                                                int i410 = i17;
                                                                                eVar3 = (e) arrayList410.get(i17);
                                                                                long j49 = j17;
                                                                                if (!cd.f.j("urn:mpeg:dash:role:2011", eVar3.f26268a)) {
                                                                                    str21 = eVar3.f26269b;
                                                                                    if (str21 != null) {
                                                                                        i26 = 0;
                                                                                    } else if (!str21.equals("forced_subtitle")) {
                                                                                        i26 = 2;
                                                                                    } else if (str21.equals("main")) {
                                                                                        i26 = 0;
                                                                                    } else {
                                                                                        i26 = 1;
                                                                                    }
                                                                                    i16 |= i26;
                                                                                }
                                                                                i17 = i410 + 1;
                                                                                arrayList35 = arrayList410;
                                                                                j17 = j49;
                                                                            }
                                                                            long j410 = j17;
                                                                            arrayList12 = arrayList35;
                                                                            i18 = 0;
                                                                            iO = 0;
                                                                            while (i18 < arrayList12.size()) {
                                                                                eVar2 = (e) arrayList12.get(i18);
                                                                                int i411 = i18;
                                                                                if (cd.f.j("urn:mpeg:dash:role:2011", eVar2.f26268a)) {
                                                                                    iO = o(eVar2.f26269b) | iO;
                                                                                }
                                                                                i18 = i411 + 1;
                                                                            }
                                                                            int i52 = iO;
                                                                            i19 = 0;
                                                                            i20 = 0;
                                                                            while (i19 < arrayList5.size()) {
                                                                                ArrayList arrayList411 = arrayList5;
                                                                                int i53 = i19;
                                                                                eVar = (e) arrayList411.get(i19);
                                                                                i25 = i20;
                                                                                str19 = eVar.f26268a;
                                                                                ArrayList arrayList54 = arrayList12;
                                                                                str20 = eVar.f26269b;
                                                                                if (cd.f.j("urn:mpeg:dash:role:2011", str19)) {
                                                                                    iO2 = o(str20);
                                                                                } else {
                                                                                    if (cd.f.j("urn:tva:metadata:cs:AudioPurposeCS:2007", eVar.f26268a)) {
                                                                                        i20 = i25;
                                                                                    } else if (str20 == null) {
                                                                                        switch (str20.hashCode()) {
                                                                                            case 49:
                                                                                                if (str20.equals("1")) {
                                                                                                    b10 = -1;
                                                                                                } else {
                                                                                                    b10 = 0;
                                                                                                }
                                                                                                break;
                                                                                            case 50:
                                                                                                if (str20.equals("2")) {
                                                                                                    b10 = -1;
                                                                                                } else {
                                                                                                    b10 = 1;
                                                                                                }
                                                                                                break;
                                                                                            case 51:
                                                                                                if (str20.equals("3")) {
                                                                                                    b10 = -1;
                                                                                                } else {
                                                                                                    b10 = 2;
                                                                                                }
                                                                                                break;
                                                                                            case 52:
                                                                                                if (str20.equals("4")) {
                                                                                                    b10 = -1;
                                                                                                } else {
                                                                                                    b10 = 3;
                                                                                                }
                                                                                                break;
                                                                                            case 53:
                                                                                            default:
                                                                                                b10 = -1;
                                                                                                break;
                                                                                            case 54:
                                                                                                if (str20.equals("6")) {
                                                                                                    b10 = -1;
                                                                                                } else {
                                                                                                    b10 = 4;
                                                                                                }
                                                                                                break;
                                                                                        }
                                                                                        switch (b10) {
                                                                                            case 0:
                                                                                                iO2 = 512;
                                                                                                break;
                                                                                            case 1:
                                                                                                iO2 = 2048;
                                                                                                break;
                                                                                            case 2:
                                                                                                iO2 = 4;
                                                                                                break;
                                                                                            case 3:
                                                                                                iO2 = 8;
                                                                                                break;
                                                                                            case 4:
                                                                                                iO2 = 1;
                                                                                                break;
                                                                                            default:
                                                                                                iO2 = 0;
                                                                                                break;
                                                                                        }
                                                                                    } else {
                                                                                        iO2 = 0;
                                                                                    }
                                                                                    i19 = i53 + 1;
                                                                                    arrayList5 = arrayList411;
                                                                                    arrayList12 = arrayList54;
                                                                                }
                                                                                i20 = i25 | iO2;
                                                                                i19 = i53 + 1;
                                                                                arrayList5 = arrayList411;
                                                                                arrayList12 = arrayList54;
                                                                            }
                                                                            ArrayList arrayList55 = arrayList12;
                                                                            arrayList13 = arrayList5;
                                                                            int iP2 = i52 | i20 | p(arrayList10) | p(arrayList11);
                                                                            bVar2 = new Format.b();
                                                                            bVar2.f9439a = attributeValue20;
                                                                            bVar2.j = str15;
                                                                            bVar2.f9448k = strD;
                                                                            bVar2.f9446h = str16;
                                                                            bVar2.f9445g = i11;
                                                                            bVar2.f9442d = i16;
                                                                            bVar2.f9443e = iP2;
                                                                            String str610 = str13;
                                                                            bVar2.f9441c = str610;
                                                                            if (s.l(strD)) {
                                                                                bVar2.f9453p = i12;
                                                                                bVar2.f9454q = i13;
                                                                                bVar2.f9455r = f16;
                                                                            } else if (s.j(strD)) {
                                                                                bVar2.f9460x = i15;
                                                                                bVar2.f9461y = i41;
                                                                            } else {
                                                                                if (s.k(strD)) {
                                                                                    if ("application/cea-608".equals(strD)) {
                                                                                        i23 = 0;
                                                                                        while (true) {
                                                                                            if (i23 < arrayList13.size()) {
                                                                                                e eVar7 = (e) arrayList13.get(i23);
                                                                                                str18 = eVar7.f26268a;
                                                                                                String str611 = eVar7.f26269b;
                                                                                                if (!"urn:scte:dash:cc:cea-608:2015".equals(str18)) {
                                                                                                }
                                                                                                i23++;
                                                                                            } else {
                                                                                                i22 = -1;
                                                                                            }
                                                                                        }
                                                                                    } else if ("application/cea-708".equals(strD)) {
                                                                                        i21 = 0;
                                                                                        while (true) {
                                                                                            if (i21 < arrayList13.size()) {
                                                                                                e eVar8 = (e) arrayList13.get(i21);
                                                                                                str17 = eVar8.f26268a;
                                                                                                String str71 = eVar8.f26269b;
                                                                                                if (!"urn:scte:dash:cc:cea-708:2015".equals(str17)) {
                                                                                                }
                                                                                                i21++;
                                                                                            } else {
                                                                                                i22 = -1;
                                                                                            }
                                                                                        }
                                                                                    } else {
                                                                                        i22 = -1;
                                                                                    }
                                                                                    bVar2.C = i22;
                                                                                }
                                                                                Format format4 = new Format(bVar2);
                                                                                if (kVarS3 == null) {
                                                                                    kVarS3 = new k.e();
                                                                                }
                                                                                k kVar5 = kVarS3;
                                                                                if (arrayList46.isEmpty()) {
                                                                                    arrayList14 = arrayList46;
                                                                                } else {
                                                                                    arrayList14 = arrayList41;
                                                                                }
                                                                                a aVar4 = new a(format4, arrayList14, kVar5, str62, arrayList8, arrayList9);
                                                                                iH = s.h(format4.f9425l);
                                                                                i24 = i14;
                                                                                if (i24 == -1) {
                                                                                    i24 = iH;
                                                                                } else if (iH != -1) {
                                                                                    if (i24 == iH) {
                                                                                        z10 = true;
                                                                                    } else {
                                                                                        z10 = false;
                                                                                    }
                                                                                    d7.a.d(z10);
                                                                                }
                                                                                ArrayList arrayList56 = arrayList38;
                                                                                arrayList56.add(aVar4);
                                                                                str47 = str610;
                                                                                arrayList33 = arrayList13;
                                                                                arrayList38 = arrayList56;
                                                                                i10 = i24;
                                                                                arrayList35 = arrayList55;
                                                                                text = text;
                                                                                jF3 = jF3;
                                                                                j12 = j410;
                                                                                arrayList34 = arrayList34;
                                                                                str42 = str12;
                                                                                str8 = str41;
                                                                                str39 = str39;
                                                                                str37 = str37;
                                                                            }
                                                                            Format format5 = new Format(bVar2);
                                                                            if (kVarS3 == null) {
                                                                                kVarS3 = new k.e();
                                                                            }
                                                                            k kVar6 = kVarS3;
                                                                            if (arrayList46.isEmpty()) {
                                                                                arrayList14 = arrayList46;
                                                                            } else {
                                                                                arrayList14 = arrayList41;
                                                                            }
                                                                            a aVar5 = new a(format5, arrayList14, kVar6, str62, arrayList8, arrayList9);
                                                                            iH = s.h(format5.f9425l);
                                                                            i24 = i14;
                                                                            if (i24 == -1) {
                                                                                i24 = iH;
                                                                            } else if (iH != -1) {
                                                                                if (i24 == iH) {
                                                                                    z10 = true;
                                                                                } else {
                                                                                    z10 = false;
                                                                                }
                                                                                d7.a.d(z10);
                                                                            }
                                                                            ArrayList arrayList57 = arrayList38;
                                                                            arrayList57.add(aVar5);
                                                                            str47 = str610;
                                                                            arrayList33 = arrayList13;
                                                                            arrayList38 = arrayList57;
                                                                            i10 = i24;
                                                                            arrayList35 = arrayList55;
                                                                            text = text;
                                                                            jF3 = jF3;
                                                                            j12 = j410;
                                                                            arrayList34 = arrayList34;
                                                                            str42 = str12;
                                                                            str8 = str41;
                                                                            str39 = str39;
                                                                            str37 = str37;
                                                                        }
                                                                        str15 = str58;
                                                                        if ("audio/eac3".equals(strD)) {
                                                                            i27 = 0;
                                                                            while (true) {
                                                                                str16 = "ec+3";
                                                                                if (i27 < arrayList45.size()) {
                                                                                    arrayList11 = arrayList45;
                                                                                    strD = "audio/eac3";
                                                                                    break;
                                                                                }
                                                                                e eVar9 = (e) arrayList45.get(i27);
                                                                                i28 = i27;
                                                                                str22 = eVar9.f26268a;
                                                                                String str612 = eVar9.f26269b;
                                                                                arrayList11 = arrayList45;
                                                                                if (!"tag:dolby.com,2018:dash:EC3_ExtensionType:2018".equals(str22)) {
                                                                                    i27 = i28 + 1;
                                                                                    arrayList45 = arrayList11;
                                                                                } else {
                                                                                    i27 = i28 + 1;
                                                                                    arrayList45 = arrayList11;
                                                                                }
                                                                                strD = "audio/eac3-joc";
                                                                                break;
                                                                            }
                                                                            if (!"audio/eac3-joc".equals(strD)) {
                                                                            }
                                                                            i16 = 0;
                                                                            i17 = 0;
                                                                            while (i17 < arrayList35.size()) {
                                                                                ArrayList arrayList412 = arrayList35;
                                                                                int i412 = i17;
                                                                                eVar3 = (e) arrayList412.get(i17);
                                                                                long j411 = j17;
                                                                                if (!cd.f.j("urn:mpeg:dash:role:2011", eVar3.f26268a)) {
                                                                                    str21 = eVar3.f26269b;
                                                                                    if (str21 != null) {
                                                                                        i26 = 0;
                                                                                    } else if (!str21.equals("forced_subtitle")) {
                                                                                        i26 = 2;
                                                                                    } else if (str21.equals("main")) {
                                                                                        i26 = 0;
                                                                                    } else {
                                                                                        i26 = 1;
                                                                                    }
                                                                                    i16 |= i26;
                                                                                }
                                                                                i17 = i412 + 1;
                                                                                arrayList35 = arrayList412;
                                                                                j17 = j411;
                                                                            }
                                                                            long j412 = j17;
                                                                            arrayList12 = arrayList35;
                                                                            i18 = 0;
                                                                            iO = 0;
                                                                            while (i18 < arrayList12.size()) {
                                                                                eVar2 = (e) arrayList12.get(i18);
                                                                                int i413 = i18;
                                                                                if (cd.f.j("urn:mpeg:dash:role:2011", eVar2.f26268a)) {
                                                                                    iO = o(eVar2.f26269b) | iO;
                                                                                }
                                                                                i18 = i413 + 1;
                                                                            }
                                                                            int i54 = iO;
                                                                            i19 = 0;
                                                                            i20 = 0;
                                                                            while (i19 < arrayList5.size()) {
                                                                                ArrayList arrayList413 = arrayList5;
                                                                                int i55 = i19;
                                                                                eVar = (e) arrayList413.get(i19);
                                                                                i25 = i20;
                                                                                str19 = eVar.f26268a;
                                                                                ArrayList arrayList58 = arrayList12;
                                                                                str20 = eVar.f26269b;
                                                                                if (cd.f.j("urn:mpeg:dash:role:2011", str19)) {
                                                                                    iO2 = o(str20);
                                                                                } else {
                                                                                    if (cd.f.j("urn:tva:metadata:cs:AudioPurposeCS:2007", eVar.f26268a)) {
                                                                                        i20 = i25;
                                                                                    } else if (str20 == null) {
                                                                                        switch (str20.hashCode()) {
                                                                                            case 49:
                                                                                                if (str20.equals("1")) {
                                                                                                    b10 = -1;
                                                                                                } else {
                                                                                                    b10 = 0;
                                                                                                }
                                                                                                break;
                                                                                            case 50:
                                                                                                if (str20.equals("2")) {
                                                                                                    b10 = -1;
                                                                                                } else {
                                                                                                    b10 = 1;
                                                                                                }
                                                                                                break;
                                                                                            case 51:
                                                                                                if (str20.equals("3")) {
                                                                                                    b10 = -1;
                                                                                                } else {
                                                                                                    b10 = 2;
                                                                                                }
                                                                                                break;
                                                                                            case 52:
                                                                                                if (str20.equals("4")) {
                                                                                                    b10 = -1;
                                                                                                } else {
                                                                                                    b10 = 3;
                                                                                                }
                                                                                                break;
                                                                                            case 53:
                                                                                            default:
                                                                                                b10 = -1;
                                                                                                break;
                                                                                            case 54:
                                                                                                if (str20.equals("6")) {
                                                                                                    b10 = -1;
                                                                                                } else {
                                                                                                    b10 = 4;
                                                                                                }
                                                                                                break;
                                                                                        }
                                                                                        switch (b10) {
                                                                                            case 0:
                                                                                                iO2 = 512;
                                                                                                break;
                                                                                            case 1:
                                                                                                iO2 = 2048;
                                                                                                break;
                                                                                            case 2:
                                                                                                iO2 = 4;
                                                                                                break;
                                                                                            case 3:
                                                                                                iO2 = 8;
                                                                                                break;
                                                                                            case 4:
                                                                                                iO2 = 1;
                                                                                                break;
                                                                                            default:
                                                                                                iO2 = 0;
                                                                                                break;
                                                                                        }
                                                                                    } else {
                                                                                        iO2 = 0;
                                                                                    }
                                                                                    i19 = i55 + 1;
                                                                                    arrayList5 = arrayList413;
                                                                                    arrayList12 = arrayList58;
                                                                                }
                                                                                i20 = i25 | iO2;
                                                                                i19 = i55 + 1;
                                                                                arrayList5 = arrayList413;
                                                                                arrayList12 = arrayList58;
                                                                            }
                                                                            ArrayList arrayList59 = arrayList12;
                                                                            arrayList13 = arrayList5;
                                                                            int iP3 = i54 | i20 | p(arrayList10) | p(arrayList11);
                                                                            bVar2 = new Format.b();
                                                                            bVar2.f9439a = attributeValue20;
                                                                            bVar2.j = str15;
                                                                            bVar2.f9448k = strD;
                                                                            bVar2.f9446h = str16;
                                                                            bVar2.f9445g = i11;
                                                                            bVar2.f9442d = i16;
                                                                            bVar2.f9443e = iP3;
                                                                            String str613 = str13;
                                                                            bVar2.f9441c = str613;
                                                                            if (s.l(strD)) {
                                                                                bVar2.f9453p = i12;
                                                                                bVar2.f9454q = i13;
                                                                                bVar2.f9455r = f16;
                                                                            } else if (s.j(strD)) {
                                                                                bVar2.f9460x = i15;
                                                                                bVar2.f9461y = i41;
                                                                            } else {
                                                                                if (s.k(strD)) {
                                                                                    if ("application/cea-608".equals(strD)) {
                                                                                        i23 = 0;
                                                                                        while (true) {
                                                                                            if (i23 < arrayList13.size()) {
                                                                                                e eVar10 = (e) arrayList13.get(i23);
                                                                                                str18 = eVar10.f26268a;
                                                                                                String str614 = eVar10.f26269b;
                                                                                                if (!"urn:scte:dash:cc:cea-608:2015".equals(str18)) {
                                                                                                }
                                                                                                i23++;
                                                                                            } else {
                                                                                                i22 = -1;
                                                                                            }
                                                                                        }
                                                                                    } else if ("application/cea-708".equals(strD)) {
                                                                                        i21 = 0;
                                                                                        while (true) {
                                                                                            if (i21 < arrayList13.size()) {
                                                                                                e eVar11 = (e) arrayList13.get(i21);
                                                                                                str17 = eVar11.f26268a;
                                                                                                String str72 = eVar11.f26269b;
                                                                                                if (!"urn:scte:dash:cc:cea-708:2015".equals(str17)) {
                                                                                                }
                                                                                                i21++;
                                                                                            } else {
                                                                                                i22 = -1;
                                                                                            }
                                                                                        }
                                                                                    } else {
                                                                                        i22 = -1;
                                                                                    }
                                                                                    bVar2.C = i22;
                                                                                }
                                                                                Format format6 = new Format(bVar2);
                                                                                if (kVarS3 == null) {
                                                                                    kVarS3 = new k.e();
                                                                                }
                                                                                k kVar7 = kVarS3;
                                                                                if (arrayList46.isEmpty()) {
                                                                                    arrayList14 = arrayList46;
                                                                                } else {
                                                                                    arrayList14 = arrayList41;
                                                                                }
                                                                                a aVar6 = new a(format6, arrayList14, kVar7, str62, arrayList8, arrayList9);
                                                                                iH = s.h(format6.f9425l);
                                                                                i24 = i14;
                                                                                if (i24 == -1) {
                                                                                    i24 = iH;
                                                                                } else if (iH != -1) {
                                                                                    if (i24 == iH) {
                                                                                        z10 = true;
                                                                                    } else {
                                                                                        z10 = false;
                                                                                    }
                                                                                    d7.a.d(z10);
                                                                                }
                                                                                ArrayList arrayList510 = arrayList38;
                                                                                arrayList510.add(aVar6);
                                                                                str47 = str613;
                                                                                arrayList33 = arrayList13;
                                                                                arrayList38 = arrayList510;
                                                                                i10 = i24;
                                                                                arrayList35 = arrayList59;
                                                                                text = text;
                                                                                jF3 = jF3;
                                                                                j12 = j412;
                                                                                arrayList34 = arrayList34;
                                                                                str42 = str12;
                                                                                str8 = str41;
                                                                                str39 = str39;
                                                                                str37 = str37;
                                                                            }
                                                                            Format format7 = new Format(bVar2);
                                                                            if (kVarS3 == null) {
                                                                                kVarS3 = new k.e();
                                                                            }
                                                                            k kVar8 = kVarS3;
                                                                            if (arrayList46.isEmpty()) {
                                                                                arrayList14 = arrayList46;
                                                                            } else {
                                                                                arrayList14 = arrayList41;
                                                                            }
                                                                            a aVar7 = new a(format7, arrayList14, kVar8, str62, arrayList8, arrayList9);
                                                                            iH = s.h(format7.f9425l);
                                                                            i24 = i14;
                                                                            if (i24 == -1) {
                                                                                i24 = iH;
                                                                            } else if (iH != -1) {
                                                                                if (i24 == iH) {
                                                                                    z10 = true;
                                                                                } else {
                                                                                    z10 = false;
                                                                                }
                                                                                d7.a.d(z10);
                                                                            }
                                                                            ArrayList arrayList511 = arrayList38;
                                                                            arrayList511.add(aVar7);
                                                                            str47 = str613;
                                                                            arrayList33 = arrayList13;
                                                                            arrayList38 = arrayList511;
                                                                            i10 = i24;
                                                                            arrayList35 = arrayList59;
                                                                            text = text;
                                                                            jF3 = jF3;
                                                                            j12 = j412;
                                                                            arrayList34 = arrayList34;
                                                                            str42 = str12;
                                                                            str8 = str41;
                                                                            str39 = str39;
                                                                            str37 = str37;
                                                                        } else {
                                                                            arrayList11 = arrayList45;
                                                                        }
                                                                        str16 = str60;
                                                                        i16 = 0;
                                                                        i17 = 0;
                                                                        while (i17 < arrayList35.size()) {
                                                                            ArrayList arrayList414 = arrayList35;
                                                                            int i414 = i17;
                                                                            eVar3 = (e) arrayList414.get(i17);
                                                                            long j413 = j17;
                                                                            if (!cd.f.j("urn:mpeg:dash:role:2011", eVar3.f26268a)) {
                                                                                str21 = eVar3.f26269b;
                                                                                if (str21 != null) {
                                                                                    i26 = 0;
                                                                                } else if (!str21.equals("forced_subtitle")) {
                                                                                    i26 = 2;
                                                                                } else if (str21.equals("main")) {
                                                                                    i26 = 0;
                                                                                } else {
                                                                                    i26 = 1;
                                                                                }
                                                                                i16 |= i26;
                                                                            }
                                                                            i17 = i414 + 1;
                                                                            arrayList35 = arrayList414;
                                                                            j17 = j413;
                                                                        }
                                                                        long j414 = j17;
                                                                        arrayList12 = arrayList35;
                                                                        i18 = 0;
                                                                        iO = 0;
                                                                        while (i18 < arrayList12.size()) {
                                                                            eVar2 = (e) arrayList12.get(i18);
                                                                            int i415 = i18;
                                                                            if (cd.f.j("urn:mpeg:dash:role:2011", eVar2.f26268a)) {
                                                                                iO = o(eVar2.f26269b) | iO;
                                                                            }
                                                                            i18 = i415 + 1;
                                                                        }
                                                                        int i56 = iO;
                                                                        i19 = 0;
                                                                        i20 = 0;
                                                                        while (i19 < arrayList5.size()) {
                                                                            ArrayList arrayList415 = arrayList5;
                                                                            int i57 = i19;
                                                                            eVar = (e) arrayList415.get(i19);
                                                                            i25 = i20;
                                                                            str19 = eVar.f26268a;
                                                                            ArrayList arrayList512 = arrayList12;
                                                                            str20 = eVar.f26269b;
                                                                            if (cd.f.j("urn:mpeg:dash:role:2011", str19)) {
                                                                                iO2 = o(str20);
                                                                            } else {
                                                                                if (cd.f.j("urn:tva:metadata:cs:AudioPurposeCS:2007", eVar.f26268a)) {
                                                                                    i20 = i25;
                                                                                } else if (str20 == null) {
                                                                                    switch (str20.hashCode()) {
                                                                                        case 49:
                                                                                            if (str20.equals("1")) {
                                                                                                b10 = -1;
                                                                                            } else {
                                                                                                b10 = 0;
                                                                                            }
                                                                                            break;
                                                                                        case 50:
                                                                                            if (str20.equals("2")) {
                                                                                                b10 = -1;
                                                                                            } else {
                                                                                                b10 = 1;
                                                                                            }
                                                                                            break;
                                                                                        case 51:
                                                                                            if (str20.equals("3")) {
                                                                                                b10 = -1;
                                                                                            } else {
                                                                                                b10 = 2;
                                                                                            }
                                                                                            break;
                                                                                        case 52:
                                                                                            if (str20.equals("4")) {
                                                                                                b10 = -1;
                                                                                            } else {
                                                                                                b10 = 3;
                                                                                            }
                                                                                            break;
                                                                                        case 53:
                                                                                        default:
                                                                                            b10 = -1;
                                                                                            break;
                                                                                        case 54:
                                                                                            if (str20.equals("6")) {
                                                                                                b10 = -1;
                                                                                            } else {
                                                                                                b10 = 4;
                                                                                            }
                                                                                            break;
                                                                                    }
                                                                                    switch (b10) {
                                                                                        case 0:
                                                                                            iO2 = 512;
                                                                                            break;
                                                                                        case 1:
                                                                                            iO2 = 2048;
                                                                                            break;
                                                                                        case 2:
                                                                                            iO2 = 4;
                                                                                            break;
                                                                                        case 3:
                                                                                            iO2 = 8;
                                                                                            break;
                                                                                        case 4:
                                                                                            iO2 = 1;
                                                                                            break;
                                                                                        default:
                                                                                            iO2 = 0;
                                                                                            break;
                                                                                    }
                                                                                } else {
                                                                                    iO2 = 0;
                                                                                }
                                                                                i19 = i57 + 1;
                                                                                arrayList5 = arrayList415;
                                                                                arrayList12 = arrayList512;
                                                                            }
                                                                            i20 = i25 | iO2;
                                                                            i19 = i57 + 1;
                                                                            arrayList5 = arrayList415;
                                                                            arrayList12 = arrayList512;
                                                                        }
                                                                        ArrayList arrayList513 = arrayList12;
                                                                        arrayList13 = arrayList5;
                                                                        int iP4 = i56 | i20 | p(arrayList10) | p(arrayList11);
                                                                        bVar2 = new Format.b();
                                                                        bVar2.f9439a = attributeValue20;
                                                                        bVar2.j = str15;
                                                                        bVar2.f9448k = strD;
                                                                        bVar2.f9446h = str16;
                                                                        bVar2.f9445g = i11;
                                                                        bVar2.f9442d = i16;
                                                                        bVar2.f9443e = iP4;
                                                                        String str615 = str13;
                                                                        bVar2.f9441c = str615;
                                                                        if (s.l(strD)) {
                                                                            bVar2.f9453p = i12;
                                                                            bVar2.f9454q = i13;
                                                                            bVar2.f9455r = f16;
                                                                        } else if (s.j(strD)) {
                                                                            bVar2.f9460x = i15;
                                                                            bVar2.f9461y = i41;
                                                                        } else {
                                                                            if (s.k(strD)) {
                                                                                if ("application/cea-608".equals(strD)) {
                                                                                    i23 = 0;
                                                                                    while (true) {
                                                                                        if (i23 < arrayList13.size()) {
                                                                                            e eVar12 = (e) arrayList13.get(i23);
                                                                                            str18 = eVar12.f26268a;
                                                                                            String str616 = eVar12.f26269b;
                                                                                            if (!"urn:scte:dash:cc:cea-608:2015".equals(str18)) {
                                                                                            }
                                                                                            i23++;
                                                                                        } else {
                                                                                            i22 = -1;
                                                                                        }
                                                                                    }
                                                                                } else if ("application/cea-708".equals(strD)) {
                                                                                    i21 = 0;
                                                                                    while (true) {
                                                                                        if (i21 < arrayList13.size()) {
                                                                                            e eVar13 = (e) arrayList13.get(i21);
                                                                                            str17 = eVar13.f26268a;
                                                                                            String str73 = eVar13.f26269b;
                                                                                            if (!"urn:scte:dash:cc:cea-708:2015".equals(str17)) {
                                                                                            }
                                                                                            i21++;
                                                                                        } else {
                                                                                            i22 = -1;
                                                                                        }
                                                                                    }
                                                                                } else {
                                                                                    i22 = -1;
                                                                                }
                                                                                bVar2.C = i22;
                                                                            }
                                                                            Format format8 = new Format(bVar2);
                                                                            if (kVarS3 == null) {
                                                                                kVarS3 = new k.e();
                                                                            }
                                                                            k kVar9 = kVarS3;
                                                                            if (arrayList46.isEmpty()) {
                                                                                arrayList14 = arrayList46;
                                                                            } else {
                                                                                arrayList14 = arrayList41;
                                                                            }
                                                                            a aVar8 = new a(format8, arrayList14, kVar9, str62, arrayList8, arrayList9);
                                                                            iH = s.h(format8.f9425l);
                                                                            i24 = i14;
                                                                            if (i24 == -1) {
                                                                                i24 = iH;
                                                                            } else if (iH != -1) {
                                                                                if (i24 == iH) {
                                                                                    z10 = true;
                                                                                } else {
                                                                                    z10 = false;
                                                                                }
                                                                                d7.a.d(z10);
                                                                            }
                                                                            ArrayList arrayList514 = arrayList38;
                                                                            arrayList514.add(aVar8);
                                                                            str47 = str615;
                                                                            arrayList33 = arrayList13;
                                                                            arrayList38 = arrayList514;
                                                                            i10 = i24;
                                                                            arrayList35 = arrayList513;
                                                                            text = text;
                                                                            jF3 = jF3;
                                                                            j12 = j414;
                                                                            arrayList34 = arrayList34;
                                                                            str42 = str12;
                                                                            str8 = str41;
                                                                            str39 = str39;
                                                                            str37 = str37;
                                                                        }
                                                                        Format format9 = new Format(bVar2);
                                                                        if (kVarS3 == null) {
                                                                            kVarS3 = new k.e();
                                                                        }
                                                                        k kVar10 = kVarS3;
                                                                        if (arrayList46.isEmpty()) {
                                                                            arrayList14 = arrayList46;
                                                                        } else {
                                                                            arrayList14 = arrayList41;
                                                                        }
                                                                        a aVar9 = new a(format9, arrayList14, kVar10, str62, arrayList8, arrayList9);
                                                                        iH = s.h(format9.f9425l);
                                                                        i24 = i14;
                                                                        if (i24 == -1) {
                                                                            i24 = iH;
                                                                        } else if (iH != -1) {
                                                                            if (i24 == iH) {
                                                                                z10 = true;
                                                                            } else {
                                                                                z10 = false;
                                                                            }
                                                                            d7.a.d(z10);
                                                                        }
                                                                        ArrayList arrayList515 = arrayList38;
                                                                        arrayList515.add(aVar9);
                                                                        str47 = str615;
                                                                        arrayList33 = arrayList13;
                                                                        arrayList38 = arrayList515;
                                                                        i10 = i24;
                                                                        arrayList35 = arrayList513;
                                                                        text = text;
                                                                        jF3 = jF3;
                                                                        j12 = j414;
                                                                        arrayList34 = arrayList34;
                                                                        str42 = str12;
                                                                        str8 = str41;
                                                                        str39 = str39;
                                                                        str37 = str37;
                                                                    } else {
                                                                        arrayList31 = arrayList31;
                                                                        str38 = str38;
                                                                        String str74 = str47;
                                                                        str28 = str28;
                                                                        arrayList36 = arrayList36;
                                                                        arrayList24 = arrayList24;
                                                                        j32 = j32;
                                                                        arrayList27 = arrayList27;
                                                                        arrayList28 = arrayList28;
                                                                        long j50 = j33;
                                                                        String str75 = str37;
                                                                        j35 = j35;
                                                                        str7 = str39;
                                                                        str40 = str40;
                                                                        arrayList34 = arrayList34;
                                                                        String str76 = str41;
                                                                        String str77 = str42;
                                                                        str43 = str43;
                                                                        f15 = f15;
                                                                        str46 = str46;
                                                                        str44 = str44;
                                                                        i10 = i38;
                                                                        arrayList40 = arrayList40;
                                                                        arrayList39 = arrayList39;
                                                                        arrayList33 = arrayList33;
                                                                        arrayList35 = arrayList35;
                                                                        arrayList4 = arrayList37;
                                                                        jK4 = j36;
                                                                        ArrayList arrayList60 = arrayList38;
                                                                        if (d7.c.e(xmlPullParser, str77)) {
                                                                            kVarS2 = q(xmlPullParser, (k.e) kVarS2);
                                                                            str42 = str77;
                                                                            str47 = str74;
                                                                            arrayList38 = arrayList60;
                                                                            j12 = j50;
                                                                            str8 = str76;
                                                                        } else {
                                                                            str8 = str76;
                                                                            if (d7.c.e(xmlPullParser, str8)) {
                                                                                long jF7 = f(xmlPullParser, j37);
                                                                                kVarS2 = r(xmlPullParser, (k.b) kVarS2, j32, j50, jF3, jF7, jK4);
                                                                                jK4 = jK4;
                                                                                j12 = j50;
                                                                                j37 = jF7;
                                                                                str47 = str74;
                                                                                str42 = str77;
                                                                                arrayList38 = arrayList60;
                                                                            } else {
                                                                                str9 = str74;
                                                                                arrayList33 = arrayList33;
                                                                                j15 = j37;
                                                                                long j51 = j32;
                                                                                j12 = j50;
                                                                                if (d7.c.e(xmlPullParser, str75)) {
                                                                                    long jF8 = f(xmlPullParser, j15);
                                                                                    str42 = str77;
                                                                                    arrayList38 = arrayList60;
                                                                                    str37 = str75;
                                                                                    kVarS2 = s(xmlPullParser, (k.c) kVarS2, arrayList4, j51, j12, jF3, jF8, jK4);
                                                                                    j12 = j12;
                                                                                    j32 = j51;
                                                                                    j37 = jF8;
                                                                                    str47 = str9;
                                                                                    text = text;
                                                                                    i10 = i10;
                                                                                    arrayList34 = arrayList34;
                                                                                } else {
                                                                                    i38 = i10;
                                                                                    str42 = str77;
                                                                                    arrayList38 = arrayList60;
                                                                                    str37 = str75;
                                                                                    if (d7.c.e(xmlPullParser, "InbandEventStream")) {
                                                                                        arrayList34 = arrayList34;
                                                                                        arrayList34.add(j(xmlPullParser, "InbandEventStream"));
                                                                                        j32 = j51;
                                                                                    } else {
                                                                                        arrayList34 = arrayList34;
                                                                                        if (d7.c.e(xmlPullParser, "Label")) {
                                                                                            text = "";
                                                                                            while (true) {
                                                                                                xmlPullParser.next();
                                                                                                j32 = j51;
                                                                                                if (xmlPullParser.getEventType() == 4) {
                                                                                                    text = xmlPullParser.getText();
                                                                                                } else {
                                                                                                    c(xmlPullParser);
                                                                                                }
                                                                                                if (d7.c.d(xmlPullParser, "Label")) {
                                                                                                    break;
                                                                                                }
                                                                                                j51 = j32;
                                                                                            }
                                                                                            j37 = j15;
                                                                                            str47 = str9;
                                                                                        } else {
                                                                                            j32 = j51;
                                                                                            if (xmlPullParser.getEventType() == 2) {
                                                                                                c(xmlPullParser);
                                                                                            }
                                                                                        }
                                                                                        i10 = i38;
                                                                                    }
                                                                                    j37 = j15;
                                                                                    str47 = str9;
                                                                                    text = text;
                                                                                    i10 = i38;
                                                                                }
                                                                                str39 = str7;
                                                                            }
                                                                        }
                                                                        str39 = str7;
                                                                        str37 = str75;
                                                                    }
                                                                }
                                                            }
                                                            if (d7.c.d(xmlPullParser, str39)) {
                                                                if (arrayList40.isEmpty()) {
                                                                    arrayList15 = arrayList31;
                                                                } else {
                                                                    arrayList23 = arrayList40;
                                                                    if (arrayList23.get(0) != null) {
                                                                        arrayList15 = arrayList31;
                                                                        arrayList15.add((DrmInitData.SchemeData) arrayList23.get(0));
                                                                    } else {
                                                                        arrayList15 = arrayList31;
                                                                    }
                                                                }
                                                                arrayList16 = new ArrayList(arrayList38.size());
                                                                i29 = 0;
                                                                while (true) {
                                                                    if (i29 >= arrayList38.size()) {
                                                                        arrayList27.add(new k6.a(i33, i10, arrayList16, arrayList33, arrayList36, arrayList4));
                                                                        j10 = j35;
                                                                        j11 = j32;
                                                                        str3 = str40;
                                                                        str4 = str44;
                                                                        break;
                                                                    }
                                                                    arrayList17 = arrayList38;
                                                                    a aVar10 = (a) arrayList17.get(i29);
                                                                    bVarA = aVar10.f26262a.a();
                                                                    if (text != null) {
                                                                        bVarA.f9440b = text;
                                                                    }
                                                                    str23 = aVar10.f26265d;
                                                                    if (str23 == null) {
                                                                        str23 = str49;
                                                                    }
                                                                    arrayList18 = aVar10.f26266e;
                                                                    arrayList18.addAll(arrayList15);
                                                                    if (arrayList18.isEmpty()) {
                                                                        arrayList19 = arrayList15;
                                                                        i30 = i29;
                                                                        arrayList20 = arrayList17;
                                                                    } else {
                                                                        size = arrayList18.size() - 1;
                                                                        while (size >= 0) {
                                                                            ArrayList arrayList61 = arrayList15;
                                                                            schemeData = arrayList18.get(size);
                                                                            int i58 = i29;
                                                                            if (schemeData.f9471e == null) {
                                                                                arrayList22 = arrayList17;
                                                                                i31 = 0;
                                                                                while (i31 < arrayList18.size()) {
                                                                                    schemeData2 = arrayList18.get(i31);
                                                                                    int i59 = i31;
                                                                                    if (schemeData2.f9471e == null && schemeData.f9471e == null && schemeData2.a(schemeData.f9468b)) {
                                                                                        arrayList18.remove(size);
                                                                                        break;
                                                                                    }
                                                                                    i31 = i59 + 1;
                                                                                }
                                                                            } else {
                                                                                arrayList22 = arrayList17;
                                                                            }
                                                                            size--;
                                                                            i29 = i58;
                                                                            arrayList17 = arrayList22;
                                                                            arrayList15 = arrayList61;
                                                                        }
                                                                        arrayList19 = arrayList15;
                                                                        i30 = i29;
                                                                        arrayList20 = arrayList17;
                                                                        bVarA.f9451n = new DrmInitData(str23, arrayList18);
                                                                    }
                                                                    arrayList21 = aVar10.f26267f;
                                                                    arrayList21.addAll(arrayList34);
                                                                    format = new Format(bVarA);
                                                                    rVar = aVar10.f26263b;
                                                                    kVar = aVar10.f26264c;
                                                                    if (kVar instanceof k.e) {
                                                                        aVar = new j.b(format, rVar, (k.e) kVar, arrayList21);
                                                                    } else {
                                                                        if (!(kVar instanceof k.a)) {
                                                                            throw new IllegalArgumentException("segmentBase must be of type SingleSegmentBase or MultiSegmentBase");
                                                                        }
                                                                        aVar = new j.a(format, rVar, (k.a) kVar, arrayList21);
                                                                    }
                                                                    arrayList16.add(aVar);
                                                                    i29 = i30 + 1;
                                                                    arrayList38 = arrayList20;
                                                                    arrayList15 = arrayList19;
                                                                }
                                                            } else {
                                                                j33 = j12;
                                                                arrayList34 = arrayList34;
                                                                text = text;
                                                                j36 = jK4;
                                                                str37 = str37;
                                                                str42 = str42;
                                                                arrayList24 = arrayList24;
                                                                arrayList35 = arrayList35;
                                                                arrayList40 = arrayList40;
                                                                i38 = i10;
                                                                str46 = str46;
                                                                arrayList33 = arrayList33;
                                                                arrayList39 = arrayList39;
                                                                arrayList30 = arrayList3;
                                                                str29 = str29;
                                                                f15 = f15;
                                                                arrayList36 = arrayList36;
                                                                str43 = str43;
                                                                str28 = str28;
                                                                arrayList27 = arrayList27;
                                                                arrayList28 = arrayList28;
                                                                arrayList31 = arrayList31;
                                                                arrayList38 = arrayList38;
                                                                str40 = str40;
                                                                str44 = str44;
                                                                str41 = str8;
                                                                j35 = j35;
                                                                arrayList37 = arrayList4;
                                                                j32 = j32;
                                                                str39 = str39;
                                                                str38 = str38;
                                                            }
                                                        }
                                                        str29 = str29;
                                                        arrayList36 = arrayList36;
                                                        arrayList24 = arrayList24;
                                                        j32 = j32;
                                                        arrayList27 = arrayList27;
                                                        arrayList28 = arrayList28;
                                                        str37 = str37;
                                                        j35 = j35;
                                                        str7 = str39;
                                                        str40 = str40;
                                                        arrayList34 = arrayList34;
                                                        str42 = str42;
                                                        str43 = str43;
                                                        arrayList38 = arrayList38;
                                                        f15 = f15;
                                                        str46 = str46;
                                                        str44 = str44;
                                                        arrayList40 = arrayList40;
                                                        arrayList33 = arrayList33;
                                                        arrayList35 = arrayList35;
                                                        arrayList4 = arrayList37;
                                                        j12 = j33;
                                                        jK4 = j36;
                                                        str8 = str41;
                                                        str9 = str47;
                                                        arrayList39 = arrayList39;
                                                        j15 = j37;
                                                        j37 = j15;
                                                        str47 = str9;
                                                        text = text;
                                                        i10 = i38;
                                                        str39 = str7;
                                                        if (d7.c.d(xmlPullParser, str39)) {
                                                            if (arrayList40.isEmpty()) {
                                                                arrayList23 = arrayList40;
                                                                if (arrayList23.get(0) != null) {
                                                                    arrayList15 = arrayList31;
                                                                    arrayList15.add((DrmInitData.SchemeData) arrayList23.get(0));
                                                                } else {
                                                                    arrayList15 = arrayList31;
                                                                }
                                                            } else {
                                                                arrayList15 = arrayList31;
                                                            }
                                                            arrayList16 = new ArrayList(arrayList38.size());
                                                            i29 = 0;
                                                            while (true) {
                                                                if (i29 >= arrayList38.size()) {
                                                                    arrayList27.add(new k6.a(i33, i10, arrayList16, arrayList33, arrayList36, arrayList4));
                                                                    j10 = j35;
                                                                    j11 = j32;
                                                                    str3 = str40;
                                                                    str4 = str44;
                                                                    break;
                                                                }
                                                                arrayList17 = arrayList38;
                                                                a aVar11 = (a) arrayList17.get(i29);
                                                                bVarA = aVar11.f26262a.a();
                                                                if (text != null) {
                                                                    bVarA.f9440b = text;
                                                                }
                                                                str23 = aVar11.f26265d;
                                                                if (str23 == null) {
                                                                    str23 = str49;
                                                                }
                                                                arrayList18 = aVar11.f26266e;
                                                                arrayList18.addAll(arrayList15);
                                                                if (arrayList18.isEmpty()) {
                                                                    size = arrayList18.size() - 1;
                                                                    while (size >= 0) {
                                                                        ArrayList arrayList62 = arrayList15;
                                                                        schemeData = arrayList18.get(size);
                                                                        int i510 = i29;
                                                                        if (schemeData.f9471e == null) {
                                                                            arrayList22 = arrayList17;
                                                                        } else {
                                                                            arrayList22 = arrayList17;
                                                                            i31 = 0;
                                                                            while (i31 < arrayList18.size()) {
                                                                                schemeData2 = arrayList18.get(i31);
                                                                                int i511 = i31;
                                                                                if (schemeData2.f9471e == null) {
                                                                                }
                                                                                i31 = i511 + 1;
                                                                            }
                                                                        }
                                                                        size--;
                                                                        i29 = i510;
                                                                        arrayList17 = arrayList22;
                                                                        arrayList15 = arrayList62;
                                                                    }
                                                                    arrayList19 = arrayList15;
                                                                    i30 = i29;
                                                                    arrayList20 = arrayList17;
                                                                    bVarA.f9451n = new DrmInitData(str23, arrayList18);
                                                                } else {
                                                                    arrayList19 = arrayList15;
                                                                    i30 = i29;
                                                                    arrayList20 = arrayList17;
                                                                }
                                                                arrayList21 = aVar11.f26267f;
                                                                arrayList21.addAll(arrayList34);
                                                                format = new Format(bVarA);
                                                                rVar = aVar11.f26263b;
                                                                kVar = aVar11.f26264c;
                                                                if (kVar instanceof k.e) {
                                                                    aVar = new j.b(format, rVar, (k.e) kVar, arrayList21);
                                                                } else {
                                                                    if (!(kVar instanceof k.a)) {
                                                                        throw new IllegalArgumentException("segmentBase must be of type SingleSegmentBase or MultiSegmentBase");
                                                                    }
                                                                    aVar = new j.a(format, rVar, (k.a) kVar, arrayList21);
                                                                }
                                                                arrayList16.add(aVar);
                                                                i29 = i30 + 1;
                                                                arrayList38 = arrayList20;
                                                                arrayList15 = arrayList19;
                                                            }
                                                        } else {
                                                            j33 = j12;
                                                            arrayList34 = arrayList34;
                                                            text = text;
                                                            j36 = jK4;
                                                            str37 = str37;
                                                            str42 = str42;
                                                            arrayList24 = arrayList24;
                                                            arrayList35 = arrayList35;
                                                            arrayList40 = arrayList40;
                                                            i38 = i10;
                                                            str46 = str46;
                                                            arrayList33 = arrayList33;
                                                            arrayList39 = arrayList39;
                                                            arrayList30 = arrayList3;
                                                            str29 = str29;
                                                            f15 = f15;
                                                            arrayList36 = arrayList36;
                                                            str43 = str43;
                                                            str28 = str28;
                                                            arrayList27 = arrayList27;
                                                            arrayList28 = arrayList28;
                                                            arrayList31 = arrayList31;
                                                            arrayList38 = arrayList38;
                                                            str40 = str40;
                                                            str44 = str44;
                                                            str41 = str8;
                                                            j35 = j35;
                                                            arrayList37 = arrayList4;
                                                            j32 = j32;
                                                            str39 = str39;
                                                            str38 = str38;
                                                        }
                                                    }
                                                }
                                                i10 = i38;
                                                jF3 = jF3;
                                            }
                                            arrayList4 = arrayList37;
                                            j12 = j33;
                                            jK4 = j36;
                                            str8 = str41;
                                            arrayList39 = arrayList39;
                                            text = text;
                                            if (d7.c.d(xmlPullParser, str39)) {
                                                if (arrayList40.isEmpty()) {
                                                    arrayList23 = arrayList40;
                                                    if (arrayList23.get(0) != null) {
                                                        arrayList15 = arrayList31;
                                                        arrayList15.add((DrmInitData.SchemeData) arrayList23.get(0));
                                                    } else {
                                                        arrayList15 = arrayList31;
                                                    }
                                                } else {
                                                    arrayList15 = arrayList31;
                                                }
                                                arrayList16 = new ArrayList(arrayList38.size());
                                                i29 = 0;
                                                while (true) {
                                                    if (i29 >= arrayList38.size()) {
                                                        arrayList27.add(new k6.a(i33, i10, arrayList16, arrayList33, arrayList36, arrayList4));
                                                        j10 = j35;
                                                        j11 = j32;
                                                        str3 = str40;
                                                        str4 = str44;
                                                        break;
                                                    }
                                                    arrayList17 = arrayList38;
                                                    a aVar12 = (a) arrayList17.get(i29);
                                                    bVarA = aVar12.f26262a.a();
                                                    if (text != null) {
                                                        bVarA.f9440b = text;
                                                    }
                                                    str23 = aVar12.f26265d;
                                                    if (str23 == null) {
                                                        str23 = str49;
                                                    }
                                                    arrayList18 = aVar12.f26266e;
                                                    arrayList18.addAll(arrayList15);
                                                    if (arrayList18.isEmpty()) {
                                                        size = arrayList18.size() - 1;
                                                        while (size >= 0) {
                                                            ArrayList arrayList63 = arrayList15;
                                                            schemeData = arrayList18.get(size);
                                                            int i512 = i29;
                                                            if (schemeData.f9471e == null) {
                                                                arrayList22 = arrayList17;
                                                            } else {
                                                                arrayList22 = arrayList17;
                                                                i31 = 0;
                                                                while (i31 < arrayList18.size()) {
                                                                    schemeData2 = arrayList18.get(i31);
                                                                    int i513 = i31;
                                                                    if (schemeData2.f9471e == null) {
                                                                    }
                                                                    i31 = i513 + 1;
                                                                }
                                                            }
                                                            size--;
                                                            i29 = i512;
                                                            arrayList17 = arrayList22;
                                                            arrayList15 = arrayList63;
                                                        }
                                                        arrayList19 = arrayList15;
                                                        i30 = i29;
                                                        arrayList20 = arrayList17;
                                                        bVarA.f9451n = new DrmInitData(str23, arrayList18);
                                                    } else {
                                                        arrayList19 = arrayList15;
                                                        i30 = i29;
                                                        arrayList20 = arrayList17;
                                                    }
                                                    arrayList21 = aVar12.f26267f;
                                                    arrayList21.addAll(arrayList34);
                                                    format = new Format(bVarA);
                                                    rVar = aVar12.f26263b;
                                                    kVar = aVar12.f26264c;
                                                    if (kVar instanceof k.e) {
                                                        aVar = new j.b(format, rVar, (k.e) kVar, arrayList21);
                                                    } else {
                                                        if (!(kVar instanceof k.a)) {
                                                            throw new IllegalArgumentException("segmentBase must be of type SingleSegmentBase or MultiSegmentBase");
                                                        }
                                                        aVar = new j.a(format, rVar, (k.a) kVar, arrayList21);
                                                    }
                                                    arrayList16.add(aVar);
                                                    i29 = i30 + 1;
                                                    arrayList38 = arrayList20;
                                                    arrayList15 = arrayList19;
                                                }
                                            } else {
                                                j33 = j12;
                                                arrayList34 = arrayList34;
                                                text = text;
                                                j36 = jK4;
                                                str37 = str37;
                                                str42 = str42;
                                                arrayList24 = arrayList24;
                                                arrayList35 = arrayList35;
                                                arrayList40 = arrayList40;
                                                i38 = i10;
                                                str46 = str46;
                                                arrayList33 = arrayList33;
                                                arrayList39 = arrayList39;
                                                arrayList30 = arrayList3;
                                                str29 = str29;
                                                f15 = f15;
                                                arrayList36 = arrayList36;
                                                str43 = str43;
                                                str28 = str28;
                                                arrayList27 = arrayList27;
                                                arrayList28 = arrayList28;
                                                arrayList31 = arrayList31;
                                                arrayList38 = arrayList38;
                                                str40 = str40;
                                                str44 = str44;
                                                str41 = str8;
                                                j35 = j35;
                                                arrayList37 = arrayList4;
                                                j32 = j32;
                                                str39 = str39;
                                                str38 = str38;
                                            }
                                        }
                                    } else {
                                        String str78 = str34;
                                        arrayList2 = arrayList29;
                                        j = j23;
                                        str28 = str28;
                                        String str79 = str33;
                                        str29 = str29;
                                        arrayList24 = arrayList24;
                                        long j52 = j32;
                                        arrayList27 = arrayList27;
                                        arrayList28 = arrayList28;
                                        long j53 = j33;
                                        long j54 = jF2;
                                        jK4 = jK4;
                                        if (d7.c.e(xmlPullParser, "EventStream")) {
                                            str3 = str79;
                                            String attributeValue27 = xmlPullParser.getAttributeValue(null, str3);
                                            String str80 = attributeValue27 == null ? "" : attributeValue27;
                                            str2 = str2;
                                            String attributeValue28 = xmlPullParser.getAttributeValue(null, str2);
                                            String str81 = attributeValue28 == null ? "" : attributeValue28;
                                            String attributeValue29 = xmlPullParser.getAttributeValue(null, "timescale");
                                            long j55 = attributeValue29 == null ? 1L : Long.parseLong(attributeValue29);
                                            ArrayList arrayList64 = new ArrayList();
                                            ByteArrayOutputStream byteArrayOutputStream2 = new ByteArrayOutputStream(512);
                                            while (true) {
                                                xmlPullParser.next();
                                                if (d7.c.e(xmlPullParser, "Event")) {
                                                    str6 = str78;
                                                    String attributeValue30 = xmlPullParser.getAttributeValue(null, str6);
                                                    long j56 = attributeValue30 == null ? 0L : Long.parseLong(attributeValue30);
                                                    str5 = str;
                                                    String attributeValue31 = xmlPullParser.getAttributeValue(null, str5);
                                                    long j57 = attributeValue31 == null ? -9223372036854775807L : Long.parseLong(attributeValue31);
                                                    String attributeValue32 = xmlPullParser.getAttributeValue(null, "presentationTime");
                                                    long j58 = attributeValue32 == null ? 0L : Long.parseLong(attributeValue32);
                                                    long jK8 = j0.K(j57, 1000L, j55);
                                                    long jK9 = j0.K(j58, 1000000L, j55);
                                                    String attributeValue33 = xmlPullParser.getAttributeValue(null, "messageData");
                                                    if (attributeValue33 == null) {
                                                        attributeValue33 = null;
                                                    }
                                                    byteArrayOutputStream2.reset();
                                                    XmlSerializer xmlSerializerNewSerializer = Xml.newSerializer();
                                                    xmlSerializerNewSerializer.setOutput(byteArrayOutputStream2, p9.c.f30913c.name());
                                                    xmlPullParser.nextToken();
                                                    while (!d7.c.d(xmlPullParser, "Event")) {
                                                        switch (xmlPullParser.getEventType()) {
                                                            case 0:
                                                                byteArrayOutputStream2 = byteArrayOutputStream2;
                                                                j14 = j53;
                                                                xmlSerializerNewSerializer.startDocument(null, Boolean.FALSE);
                                                                break;
                                                            case 1:
                                                                byteArrayOutputStream2 = byteArrayOutputStream2;
                                                                j14 = j53;
                                                                xmlSerializerNewSerializer.endDocument();
                                                                break;
                                                            case 2:
                                                                xmlSerializerNewSerializer.startTag(xmlPullParser.getNamespace(), xmlPullParser.getName());
                                                                int i60 = 0;
                                                                while (i60 < xmlPullParser.getAttributeCount()) {
                                                                    xmlSerializerNewSerializer.attribute(xmlPullParser.getAttributeNamespace(i60), xmlPullParser.getAttributeName(i60), xmlPullParser.getAttributeValue(i60));
                                                                    i60++;
                                                                    j53 = j53;
                                                                }
                                                                j14 = j53;
                                                                break;
                                                            case 3:
                                                                xmlSerializerNewSerializer.endTag(xmlPullParser.getNamespace(), xmlPullParser.getName());
                                                                j14 = j53;
                                                                break;
                                                            case 4:
                                                                xmlSerializerNewSerializer.text(xmlPullParser.getText());
                                                                j14 = j53;
                                                                break;
                                                            case 5:
                                                                xmlSerializerNewSerializer.cdsect(xmlPullParser.getText());
                                                                j14 = j53;
                                                                break;
                                                            case 6:
                                                                xmlSerializerNewSerializer.entityRef(xmlPullParser.getText());
                                                                j14 = j53;
                                                                break;
                                                            case 7:
                                                                xmlSerializerNewSerializer.ignorableWhitespace(xmlPullParser.getText());
                                                                j14 = j53;
                                                                break;
                                                            case 8:
                                                                xmlSerializerNewSerializer.processingInstruction(xmlPullParser.getText());
                                                                j14 = j53;
                                                                break;
                                                            case 9:
                                                                xmlSerializerNewSerializer.comment(xmlPullParser.getText());
                                                                j14 = j53;
                                                                break;
                                                            case 10:
                                                                xmlSerializerNewSerializer.docdecl(xmlPullParser.getText());
                                                                j14 = j53;
                                                                break;
                                                            default:
                                                                j14 = j53;
                                                                break;
                                                        }
                                                        xmlPullParser.nextToken();
                                                        byteArrayOutputStream2 = byteArrayOutputStream2;
                                                        j53 = j14;
                                                    }
                                                    byteArrayOutputStream = byteArrayOutputStream2;
                                                    j13 = j53;
                                                    xmlSerializerNewSerializer.flush();
                                                    byte[] byteArray = byteArrayOutputStream.toByteArray();
                                                    Long lValueOf = Long.valueOf(jK9);
                                                    if (attributeValue33 != null) {
                                                        byteArray = attributeValue33.getBytes(p9.c.f30913c);
                                                    }
                                                    arrayList64.add(Pair.create(lValueOf, new EventMessage(str80, str81, jK8, j56, byteArray)));
                                                } else {
                                                    byteArrayOutputStream = byteArrayOutputStream2;
                                                    j13 = j53;
                                                    str5 = str;
                                                    str6 = str78;
                                                    c(xmlPullParser);
                                                }
                                                if (d7.c.d(xmlPullParser, "EventStream")) {
                                                    long[] jArr = new long[arrayList64.size()];
                                                    EventMessage[] eventMessageArr = new EventMessage[arrayList64.size()];
                                                    for (int i61 = 0; i61 < arrayList64.size(); i61++) {
                                                        Pair pair = (Pair) arrayList64.get(i61);
                                                        jArr[i61] = ((Long) pair.first).longValue();
                                                        eventMessageArr[i61] = (EventMessage) pair.second;
                                                    }
                                                    arrayList28.add(new f(str80, str81, jArr, eventMessageArr));
                                                    str4 = str6;
                                                    str = str5;
                                                    j10 = j54;
                                                    j11 = j52;
                                                    j12 = j13;
                                                } else {
                                                    str81 = str81;
                                                    str80 = str80;
                                                    str78 = str6;
                                                    str = str5;
                                                    byteArrayOutputStream2 = byteArrayOutputStream;
                                                    j55 = j55;
                                                    str2 = str2;
                                                    str3 = str3;
                                                    j53 = j13;
                                                }
                                            }
                                        } else {
                                            str3 = str79;
                                            if (d7.c.e(xmlPullParser, "SegmentBase")) {
                                                kVarS = q(xmlPullParser, null);
                                                str35 = str35;
                                                arrayList28 = arrayList28;
                                                str4 = str78;
                                                j10 = j54;
                                                j11 = j52;
                                                j12 = j53;
                                            } else if (d7.c.e(xmlPullParser, "SegmentList")) {
                                                long jF9 = f(xmlPullParser, -9223372036854775807L);
                                                arrayList28 = arrayList28;
                                                str4 = str78;
                                                jK4 = jK4;
                                                j11 = j52;
                                                kVarS = r(xmlPullParser, null, j11, j53, j54, jF9, jK4);
                                                j10 = j54;
                                                j12 = j53;
                                                j34 = jF9;
                                            } else {
                                                str4 = str78;
                                                j10 = j54;
                                                j11 = j52;
                                                if (d7.c.e(xmlPullParser, "SegmentTemplate")) {
                                                    arrayList28 = arrayList28;
                                                    j12 = j53;
                                                    long jF10 = f(xmlPullParser, -9223372036854775807L);
                                                    r.b bVar3 = r.f31581b;
                                                    jK4 = jK4;
                                                    kVarS = s(xmlPullParser, null, l0.f31543e, j11, j12, j10, jF10, jK4);
                                                    j11 = j11;
                                                    j12 = j12;
                                                    str35 = str35;
                                                    j34 = jF10;
                                                } else if (d7.c.e(xmlPullParser, "AssetIdentifier")) {
                                                    arrayList28 = arrayList28;
                                                    j12 = j53;
                                                    jK4 = jK4;
                                                    j(xmlPullParser, "AssetIdentifier");
                                                } else {
                                                    arrayList28 = arrayList28;
                                                    j12 = j53;
                                                    jK4 = jK4;
                                                    c(xmlPullParser);
                                                }
                                            }
                                            if (d7.c.d(xmlPullParser, str35)) {
                                                pairCreate = Pair.create(new g(attributeValue10, jK6, arrayList27, arrayList28), Long.valueOf(j12));
                                                gVar = (g) pairCreate.first;
                                                if (gVar.f26276b != -9223372036854775807L) {
                                                    jLongValue = ((Long) pairCreate.second).longValue();
                                                    if (jLongValue == -9223372036854775807L) {
                                                        j23 = -9223372036854775807L;
                                                    } else {
                                                        j23 = gVar.f26276b + jLongValue;
                                                    }
                                                    arrayList24 = arrayList24;
                                                    arrayList24.add(gVar);
                                                } else {
                                                    if (!zEquals) {
                                                        throw c1.b(null, "Unable to determine start of period " + arrayList24.size());
                                                    }
                                                    arrayList24 = arrayList24;
                                                    j23 = j;
                                                    z12 = true;
                                                }
                                                jF = j30;
                                            } else {
                                                str35 = str35;
                                                j32 = j11;
                                                j33 = j12;
                                                jK4 = jK4;
                                                arrayList24 = arrayList24;
                                                str36 = str;
                                                str32 = str2;
                                                arrayList26 = arrayList;
                                                arrayList29 = arrayList2;
                                                jF2 = j10;
                                                j23 = j;
                                                str33 = str3;
                                                str29 = str29;
                                                str34 = str4;
                                                str28 = str28;
                                                arrayList27 = arrayList27;
                                                arrayList28 = arrayList28;
                                            }
                                        }
                                    }
                                    str35 = str35;
                                    if (d7.c.d(xmlPullParser, str35)) {
                                        pairCreate = Pair.create(new g(attributeValue10, jK6, arrayList27, arrayList28), Long.valueOf(j12));
                                        gVar = (g) pairCreate.first;
                                        if (gVar.f26276b != -9223372036854775807L) {
                                            jLongValue = ((Long) pairCreate.second).longValue();
                                            if (jLongValue == -9223372036854775807L) {
                                                j23 = -9223372036854775807L;
                                            } else {
                                                j23 = gVar.f26276b + jLongValue;
                                            }
                                            arrayList24 = arrayList24;
                                            arrayList24.add(gVar);
                                        } else {
                                            if (!zEquals) {
                                                throw c1.b(null, "Unable to determine start of period " + arrayList24.size());
                                            }
                                            arrayList24 = arrayList24;
                                            j23 = j;
                                            z12 = true;
                                        }
                                        jF = j30;
                                    } else {
                                        str35 = str35;
                                        j32 = j11;
                                        j33 = j12;
                                        jK4 = jK4;
                                        arrayList24 = arrayList24;
                                        str36 = str;
                                        str32 = str2;
                                        arrayList26 = arrayList;
                                        arrayList29 = arrayList2;
                                        jF2 = j10;
                                        j23 = j;
                                        str33 = str3;
                                        str29 = str29;
                                        str34 = str4;
                                        str28 = str28;
                                        arrayList27 = arrayList27;
                                        arrayList28 = arrayList28;
                                    }
                                }
                                jK4 = jK4;
                                if (d7.c.d(xmlPullParser, str35)) {
                                    pairCreate = Pair.create(new g(attributeValue10, jK6, arrayList27, arrayList28), Long.valueOf(j12));
                                    gVar = (g) pairCreate.first;
                                    if (gVar.f26276b != -9223372036854775807L) {
                                        jLongValue = ((Long) pairCreate.second).longValue();
                                        if (jLongValue == -9223372036854775807L) {
                                            j23 = -9223372036854775807L;
                                        } else {
                                            j23 = gVar.f26276b + jLongValue;
                                        }
                                        arrayList24 = arrayList24;
                                        arrayList24.add(gVar);
                                    } else {
                                        if (!zEquals) {
                                            throw c1.b(null, "Unable to determine start of period " + arrayList24.size());
                                        }
                                        arrayList24 = arrayList24;
                                        j23 = j;
                                        z12 = true;
                                    }
                                    jF = j30;
                                } else {
                                    str35 = str35;
                                    j32 = j11;
                                    j33 = j12;
                                    jK4 = jK4;
                                    arrayList24 = arrayList24;
                                    str36 = str;
                                    str32 = str2;
                                    arrayList26 = arrayList;
                                    arrayList29 = arrayList2;
                                    jF2 = j10;
                                    j23 = j;
                                    str33 = str3;
                                    str29 = str29;
                                    str34 = str4;
                                    str28 = str28;
                                    arrayList27 = arrayList27;
                                    arrayList28 = arrayList28;
                                }
                            }
                        }
                    }
                    if (d7.c.d(xmlPullParser, "MPD")) {
                        if (jK == -9223372036854775807L && (j23 == -9223372036854775807L || !zEquals)) {
                            if (j23 != -9223372036854775807L) {
                                jK = j23;
                            } else if (!zEquals) {
                                throw c1.b(null, "Unable to determine duration of static manifest.");
                            }
                        }
                        if (arrayList24.isEmpty()) {
                            throw c1.b(null, "No periods found.");
                        }
                        return new c(jH, jK, jK2, zEquals, jK3, jK4, jK5, jH2, hVar, kVar2, lVar, uri, arrayList24);
                    }
                    arrayList24 = arrayList24;
                    jK4 = jK4;
                    j22 = -9223372036854775807L;
                    arrayListA = arrayListA;
                    arrayList25 = arrayList25;
                    i32 = 1;
                    str27 = null;
                }
                if (d7.c.d(xmlPullParser, "MPD")) {
                    if (jK == -9223372036854775807L) {
                        if (j23 != -9223372036854775807L) {
                            jK = j23;
                        } else if (!zEquals) {
                            throw c1.b(null, "Unable to determine duration of static manifest.");
                        }
                    }
                    if (arrayList24.isEmpty()) {
                        return new c(jH, jK, jK2, zEquals, jK3, jK4, jK5, jH2, hVar, kVar2, lVar, uri, arrayList24);
                    }
                    throw c1.b(null, "No periods found.");
                }
                arrayList24 = arrayList24;
                jK4 = jK4;
                j22 = -9223372036854775807L;
                arrayListA = arrayListA;
                arrayList25 = arrayList25;
                i32 = 1;
                str27 = null;
            }
            if (d7.c.d(xmlPullParser, "MPD")) {
                if (jK == -9223372036854775807L) {
                    if (j23 != -9223372036854775807L) {
                        jK = j23;
                    } else if (!zEquals) {
                        throw c1.b(null, "Unable to determine duration of static manifest.");
                    }
                }
                if (arrayList24.isEmpty()) {
                    return new c(jH, jK, jK2, zEquals, jK3, jK4, jK5, jH2, hVar, kVar2, lVar, uri, arrayList24);
                }
                throw c1.b(null, "No periods found.");
            }
            arrayList24 = arrayList24;
            jK4 = jK4;
            j22 = -9223372036854775807L;
            arrayListA = arrayListA;
            arrayList25 = arrayList25;
            i32 = 1;
            str27 = null;
        }
    }

    public static i n(XmlPullParser xmlPullParser, String str, String str2) {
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
            return new i(attributeValue, j, j10);
        }
        j = 0;
        j10 = -1;
        return new i(attributeValue, j, j10);
    }

    public static int o(String str) {
        if (str != null) {
            switch (str) {
                case "subtitle":
                case "forced_subtitle":
                    return 128;
                case "description":
                    return 512;
                case "enhanced-audio-intelligibility":
                    return 2048;
                case "alternate":
                    return 2;
                case "dub":
                    return 16;
                case "main":
                    return 1;
                case "sign":
                    return 256;
                case "caption":
                    return 64;
                case "commentary":
                    return 8;
                case "emergency":
                    return 32;
                case "supplementary":
                    return 4;
            }
        }
        return 0;
    }

    public static int p(ArrayList arrayList) {
        int i10 = 0;
        for (int i11 = 0; i11 < arrayList.size(); i11++) {
            if (cd.f.j("http://dashif.org/guidelines/trickmode", ((e) arrayList.get(i11)).f26268a)) {
                i10 = 16384;
            }
        }
        return i10;
    }

    public static k.e q(XmlPullParser xmlPullParser, k.e eVar) throws XmlPullParserException, IOException {
        long j = eVar != null ? eVar.f26297b : 1L;
        String attributeValue = xmlPullParser.getAttributeValue(null, "timescale");
        if (attributeValue != null) {
            j = Long.parseLong(attributeValue);
        }
        long j10 = j;
        long j11 = eVar != null ? eVar.f26298c : 0L;
        String attributeValue2 = xmlPullParser.getAttributeValue(null, "presentationTimeOffset");
        if (attributeValue2 != null) {
            j11 = Long.parseLong(attributeValue2);
        }
        long j12 = j11;
        long j13 = eVar != null ? eVar.f26309d : 0L;
        long j14 = eVar != null ? eVar.f26310e : 0L;
        String attributeValue3 = xmlPullParser.getAttributeValue(null, "indexRange");
        if (attributeValue3 != null) {
            String[] strArrSplit = attributeValue3.split(aw.ky);
            j13 = Long.parseLong(strArrSplit[0]);
            j14 = (Long.parseLong(strArrSplit[1]) - j13) + 1;
        }
        long j15 = j14;
        long j16 = j13;
        i iVarN = eVar != null ? eVar.f26296a : null;
        while (true) {
            xmlPullParser.next();
            if (d7.c.e(xmlPullParser, "Initialization")) {
                iVarN = n(xmlPullParser, "sourceURL", "range");
            } else {
                c(xmlPullParser);
            }
            i iVar = iVarN;
            if (d7.c.d(xmlPullParser, "SegmentBase")) {
                return new k.e(iVar, j10, j12, j16, j15);
            }
            iVarN = iVar;
        }
    }

    public static k.b r(XmlPullParser xmlPullParser, k.b bVar, long j, long j10, long j11, long j12, long j13) throws XmlPullParserException, IOException {
        long j14 = bVar != null ? bVar.f26297b : 1L;
        List arrayList = null;
        String attributeValue = xmlPullParser.getAttributeValue(null, "timescale");
        if (attributeValue != null) {
            j14 = Long.parseLong(attributeValue);
        }
        long j15 = j14;
        long j16 = bVar != null ? bVar.f26298c : 0L;
        String attributeValue2 = xmlPullParser.getAttributeValue(null, "presentationTimeOffset");
        if (attributeValue2 != null) {
            j16 = Long.parseLong(attributeValue2);
        }
        long j17 = j16;
        long j18 = bVar != null ? bVar.f26300e : -9223372036854775807L;
        String attributeValue3 = xmlPullParser.getAttributeValue(null, fv.f15045o);
        if (attributeValue3 != null) {
            j18 = Long.parseLong(attributeValue3);
        }
        long j19 = j18;
        long j20 = bVar != null ? bVar.f26299d : 1L;
        String attributeValue4 = xmlPullParser.getAttributeValue(null, "startNumber");
        if (attributeValue4 != null) {
            j20 = Long.parseLong(attributeValue4);
        }
        long j21 = j20;
        long j22 = j12 == -9223372036854775807L ? j11 : j12;
        long j23 = j22 == Long.MAX_VALUE ? -9223372036854775807L : j22;
        i iVarN = null;
        List listT = null;
        do {
            xmlPullParser.next();
            if (d7.c.e(xmlPullParser, "Initialization")) {
                iVarN = n(xmlPullParser, "sourceURL", "range");
            } else if (d7.c.e(xmlPullParser, "SegmentTimeline")) {
                listT = t(xmlPullParser, j15, j10);
            } else if (d7.c.e(xmlPullParser, "SegmentURL")) {
                if (arrayList == null) {
                    arrayList = new ArrayList();
                }
                arrayList.add(n(xmlPullParser, "media", "mediaRange"));
            } else {
                c(xmlPullParser);
            }
        } while (!d7.c.d(xmlPullParser, "SegmentList"));
        if (bVar != null) {
            if (iVarN == null) {
                iVarN = bVar.f26296a;
            }
            if (listT == null) {
                listT = bVar.f26301f;
            }
            if (arrayList == null) {
                arrayList = bVar.j;
            }
        }
        return new k.b(iVarN, j15, j17, j21, j19, listT, j23, arrayList, c5.f.b(j13), c5.f.b(j));
    }

    public static k.c s(XmlPullParser xmlPullParser, k.c cVar, List list, long j, long j10, long j11, long j12, long j13) throws XmlPullParserException, IOException {
        long j14;
        long j15 = cVar != null ? cVar.f26297b : 1L;
        i iVarN = null;
        String attributeValue = xmlPullParser.getAttributeValue(null, "timescale");
        if (attributeValue != null) {
            j15 = Long.parseLong(attributeValue);
        }
        long j16 = j15;
        long j17 = cVar != null ? cVar.f26298c : 0L;
        String attributeValue2 = xmlPullParser.getAttributeValue(null, "presentationTimeOffset");
        if (attributeValue2 != null) {
            j17 = Long.parseLong(attributeValue2);
        }
        long j18 = j17;
        long j19 = cVar != null ? cVar.f26300e : -9223372036854775807L;
        String attributeValue3 = xmlPullParser.getAttributeValue(null, fv.f15045o);
        if (attributeValue3 != null) {
            j19 = Long.parseLong(attributeValue3);
        }
        long j20 = j19;
        long j21 = cVar != null ? cVar.f26299d : 1L;
        String attributeValue4 = xmlPullParser.getAttributeValue(null, "startNumber");
        if (attributeValue4 != null) {
            j21 = Long.parseLong(attributeValue4);
        }
        long j22 = j21;
        int i10 = 0;
        while (true) {
            if (i10 >= list.size()) {
                j14 = -1;
                break;
            }
            e eVar = (e) list.get(i10);
            if (cd.f.j("http://dashif.org/guidelines/last-segment-number", eVar.f26268a)) {
                j14 = Long.parseLong(eVar.f26269b);
                break;
            }
            i10++;
        }
        long j23 = j14;
        long j24 = j12 == -9223372036854775807L ? j11 : j12;
        long j25 = j24 == Long.MAX_VALUE ? -9223372036854775807L : j24;
        g4.j jVarU = u(xmlPullParser, "media", cVar != null ? cVar.f26305k : null);
        g4.j jVarU2 = u(xmlPullParser, GatewayException.GATEWAY_RESPONSE_DEPTH_INITIALIZATION, cVar != null ? cVar.j : null);
        List listT = null;
        do {
            xmlPullParser.next();
            if (d7.c.e(xmlPullParser, "Initialization")) {
                iVarN = n(xmlPullParser, "sourceURL", "range");
            } else if (d7.c.e(xmlPullParser, "SegmentTimeline")) {
                listT = t(xmlPullParser, j16, j10);
            } else {
                c(xmlPullParser);
            }
        } while (!d7.c.d(xmlPullParser, "SegmentTemplate"));
        if (cVar != null) {
            if (iVarN == null) {
                iVarN = cVar.f26296a;
            }
            if (listT == null) {
                listT = cVar.f26301f;
            }
        }
        return new k.c(iVarN, j16, j18, j22, j23, j20, listT, j25, jVarU2, jVarU, c5.f.b(j13), c5.f.b(j));
    }

    public static ArrayList t(XmlPullParser xmlPullParser, long j, long j10) throws XmlPullParserException, IOException {
        long j11;
        ArrayList arrayList = new ArrayList();
        long jB = 0;
        long j12 = -9223372036854775807L;
        boolean z10 = false;
        int i10 = 0;
        do {
            xmlPullParser.next();
            if (d7.c.e(xmlPullParser, "S")) {
                String attributeValue = xmlPullParser.getAttributeValue(null, "t");
                long j13 = attributeValue == null ? -9223372036854775807L : Long.parseLong(attributeValue);
                if (z10) {
                    int i11 = i10;
                    j11 = j13;
                    jB = b(arrayList, jB, j12, i11, j11);
                } else {
                    j11 = j13;
                }
                if (j11 != -9223372036854775807L) {
                    jB = j11;
                }
                String attributeValue2 = xmlPullParser.getAttributeValue(null, "d");
                j12 = attributeValue2 == null ? -9223372036854775807L : Long.parseLong(attributeValue2);
                String attributeValue3 = xmlPullParser.getAttributeValue(null, AndroidDynamicDeviceInfoDataSource.DIRECTORY_MODE_READ);
                i10 = attributeValue3 == null ? 0 : Integer.parseInt(attributeValue3);
                z10 = true;
            } else {
                c(xmlPullParser);
            }
        } while (!d7.c.d(xmlPullParser, "SegmentTimeline"));
        if (!z10) {
            return arrayList;
        }
        b(arrayList, jB, j12, i10, j0.K(j10, j, 1000L));
        return arrayList;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:45:0x00ed  */
    /* JADX WARN: Code duplicated, block: B:46:0x00f1  */
    /* JADX WARN: Code duplicated, block: B:47:0x00f4  */
    /* JADX WARN: Code duplicated, block: B:60:0x00e1 A[SYNTHETIC] */
    public static g4.j u(XmlPullParser xmlPullParser, String str, g4.j jVar) {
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
            byte b10 = -1;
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
                if (!strSubstring2.equals("RepresentationID")) {
                    int iIndexOf3 = strSubstring2.indexOf("%0");
                    if (iIndexOf3 != -1) {
                        strSubstring = strSubstring2.substring(iIndexOf3);
                        if (!strSubstring.endsWith("d") && !strSubstring.endsWith("x")) {
                            strSubstring = strSubstring.concat("d");
                        }
                        strSubstring2 = strSubstring2.substring(0, iIndexOf3);
                    } else {
                        strSubstring = "%01d";
                    }
                    strSubstring2.getClass();
                    switch (strSubstring2) {
                        case "Number":
                            b10 = 0;
                        case "Time":
                            b10 = 1;
                        case "Bandwidth":
                            b10 = 2;
                        default:
                            switch (b10) {
                                case 0:
                                    iArr[i10] = 2;
                                    break;
                                case 1:
                                    iArr[i10] = 4;
                                    break;
                                case 2:
                                    iArr[i10] = 3;
                                    break;
                                default:
                                    throw new IllegalArgumentException("Invalid template: ".concat(attributeValue));
                            }
                    }
                } else {
                    iArr[i10] = 1;
                }
                i10++;
                strArr[i10] = "";
                length = iIndexOf2 + 1;
            }
        }
        return new g4.j(strArr, iArr, strArr2, i10);
    }

    @Override // c7.z.a
    /* JADX INFO: renamed from: d */
    public c a(Uri uri, InputStream inputStream) throws IOException {
        try {
            XmlPullParser xmlPullParserNewPullParser = this.f26261a.newPullParser();
            xmlPullParserNewPullParser.setInput(inputStream, null);
            if (xmlPullParserNewPullParser.next() != 2 || !"MPD".equals(xmlPullParserNewPullParser.getName())) {
                throw c1.b(null, "inputStream does not contain a valid media presentation description");
            }
            String string = uri.toString();
            return m(xmlPullParserNewPullParser, new b(string, string, 1, 1));
        } catch (XmlPullParserException e10) {
            throw c1.b(e10, null);
        }
    }
}
