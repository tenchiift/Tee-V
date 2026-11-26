package q6;

import android.net.Uri;
import android.text.TextUtils;
import android.util.Base64;
import android.util.Pair;
import c5.c1;
import c7.z;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.drm.DrmInitData;
import com.huawei.openalliance.ad.ppskit.constant.fw;
import com.unity3d.ads.core.data.datasource.AndroidDynamicDeviceInfoDataSource;
import com.unity3d.services.core.device.MimeTypes;
import d7.j0;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedList;
import java.util.List;
import java.util.UUID;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import org.xmlpull.v1.XmlPullParserFactory;
import s5.g;
import s5.k;

/* JADX INFO: loaded from: classes.dex */
public class b implements z.a<q6.a> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final XmlPullParserFactory f31403a;

    public static abstract class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f31404a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f31405b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final a f31406c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final LinkedList f31407d = new LinkedList();

        public a(a aVar, String str, String str2) {
            this.f31406c = aVar;
            this.f31404a = str;
            this.f31405b = str2;
        }

        public static int g(XmlPullParser xmlPullParser, String str) throws c1 {
            String attributeValue = xmlPullParser.getAttributeValue(null, str);
            if (attributeValue == null) {
                return -1;
            }
            try {
                return Integer.parseInt(attributeValue);
            } catch (NumberFormatException e10) {
                throw c1.b(e10, null);
            }
        }

        public static long h(XmlPullParser xmlPullParser, String str, long j) throws c1 {
            String attributeValue = xmlPullParser.getAttributeValue(null, str);
            if (attributeValue == null) {
                return j;
            }
            try {
                return Long.parseLong(attributeValue);
            } catch (NumberFormatException e10) {
                throw c1.b(e10, null);
            }
        }

        public static int i(XmlPullParser xmlPullParser, String str) throws c1 {
            String attributeValue = xmlPullParser.getAttributeValue(null, str);
            if (attributeValue == null) {
                throw new C0311b(str);
            }
            try {
                return Integer.parseInt(attributeValue);
            } catch (NumberFormatException e10) {
                throw c1.b(e10, null);
            }
        }

        public void a(Object obj) {
        }

        public abstract Object b();

        public final Object c(String str) {
            int i10 = 0;
            while (true) {
                LinkedList linkedList = this.f31407d;
                if (i10 >= linkedList.size()) {
                    a aVar = this.f31406c;
                    if (aVar == null) {
                        return null;
                    }
                    return aVar.c(str);
                }
                Pair pair = (Pair) linkedList.get(i10);
                if (((String) pair.first).equals(str)) {
                    return pair.second;
                }
                i10++;
            }
        }

        public boolean d(String str) {
            return false;
        }

        public final Object e(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
            boolean z10 = false;
            int i10 = 0;
            while (true) {
                int eventType = xmlPullParser.getEventType();
                a fVar = null;
                if (eventType == 1) {
                    return null;
                }
                if (eventType == 2) {
                    String name = xmlPullParser.getName();
                    if (this.f31405b.equals(name)) {
                        j(xmlPullParser);
                        z10 = true;
                    } else if (z10) {
                        if (i10 > 0) {
                            i10++;
                        } else if (d(name)) {
                            j(xmlPullParser);
                        } else {
                            boolean zEquals = "QualityLevel".equals(name);
                            String str = this.f31404a;
                            if (zEquals) {
                                fVar = new d(this, str, "QualityLevel");
                            } else if ("Protection".equals(name)) {
                                fVar = new c(this, str, "Protection");
                            } else if ("StreamIndex".equals(name)) {
                                fVar = new f(this, str);
                            }
                            if (fVar == null) {
                                i10 = 1;
                            } else {
                                a(fVar.e(xmlPullParser));
                            }
                        }
                    }
                } else if (eventType != 3) {
                    if (eventType == 4 && z10 && i10 == 0) {
                        k(xmlPullParser);
                    }
                } else if (!z10) {
                    continue;
                } else if (i10 > 0) {
                    i10--;
                } else {
                    String name2 = xmlPullParser.getName();
                    f(xmlPullParser);
                    if (!d(name2)) {
                        return b();
                    }
                }
                xmlPullParser.next();
            }
        }

        public void f(XmlPullParser xmlPullParser) {
        }

        public abstract void j(XmlPullParser xmlPullParser) throws c1;

        public void k(XmlPullParser xmlPullParser) {
        }

        public final void l(Object obj, String str) {
            this.f31407d.add(Pair.create(str, obj));
        }
    }

    /* JADX INFO: renamed from: q6.b$b, reason: collision with other inner class name */
    public static class C0311b extends c1 {
        public C0311b(String str) {
            super("Missing required field: ".concat(str), null, true, 4);
        }
    }

    public static class c extends a {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f31408e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public UUID f31409f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public byte[] f31410g;

        @Override // q6.b.a
        public final Object b() {
            UUID uuid = this.f31409f;
            byte[] bArrA = g.a(uuid, null, this.f31410g);
            byte[] bArr = this.f31410g;
            StringBuilder sb2 = new StringBuilder();
            for (int i10 = 0; i10 < bArr.length; i10 += 2) {
                sb2.append((char) bArr[i10]);
            }
            String string = sb2.toString();
            byte[] bArrDecode = Base64.decode(string.substring(string.indexOf("<KID>") + 5, string.indexOf("</KID>")), 0);
            byte b10 = bArrDecode[0];
            bArrDecode[0] = bArrDecode[3];
            bArrDecode[3] = b10;
            byte b11 = bArrDecode[1];
            bArrDecode[1] = bArrDecode[2];
            bArrDecode[2] = b11;
            byte b12 = bArrDecode[4];
            bArrDecode[4] = bArrDecode[5];
            bArrDecode[5] = b12;
            byte b13 = bArrDecode[6];
            bArrDecode[6] = bArrDecode[7];
            bArrDecode[7] = b13;
            return new q6.a.C0310a(uuid, bArrA, new k[]{new k(true, null, 8, bArrDecode, 0, 0, null)});
        }

        @Override // q6.b.a
        public final boolean d(String str) {
            return "ProtectionHeader".equals(str);
        }

        @Override // q6.b.a
        public final void f(XmlPullParser xmlPullParser) {
            if ("ProtectionHeader".equals(xmlPullParser.getName())) {
                this.f31408e = false;
            }
        }

        @Override // q6.b.a
        public final void j(XmlPullParser xmlPullParser) {
            if ("ProtectionHeader".equals(xmlPullParser.getName())) {
                this.f31408e = true;
                String attributeValue = xmlPullParser.getAttributeValue(null, "SystemID");
                if (attributeValue.charAt(0) == '{' && attributeValue.charAt(attributeValue.length() - 1) == '}') {
                    attributeValue = androidx.appcompat.widget.z.d(1, 1, attributeValue);
                }
                this.f31409f = UUID.fromString(attributeValue);
            }
        }

        @Override // q6.b.a
        public final void k(XmlPullParser xmlPullParser) {
            if (this.f31408e) {
                this.f31410g = Base64.decode(xmlPullParser.getText(), 0);
            }
        }
    }

    public static class d extends a {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public Format f31411e;

        public static ArrayList m(String str) {
            byte[][] bArr;
            ArrayList arrayList = new ArrayList();
            if (!TextUtils.isEmpty(str)) {
                int i10 = j0.f21513a;
                int length = str.length() / 2;
                byte[] bArr2 = new byte[length];
                for (int i11 = 0; i11 < length; i11++) {
                    int i12 = i11 * 2;
                    bArr2[i11] = (byte) (Character.digit(str.charAt(i12 + 1), 16) + (Character.digit(str.charAt(i12), 16) << 4));
                }
                if (length <= 4) {
                    bArr = null;
                    break;
                }
                int i13 = 0;
                while (true) {
                    byte[] bArr3 = d7.c.f21471a;
                    if (i13 >= 4) {
                        ArrayList arrayList2 = new ArrayList();
                        int i14 = 0;
                        do {
                            arrayList2.add(Integer.valueOf(i14));
                            i14 += 4;
                            int i15 = length - 4;
                            while (true) {
                                if (i14 > i15) {
                                    i14 = -1;
                                    break;
                                }
                                if (length - i14 > 4) {
                                    int i16 = 0;
                                    while (true) {
                                        if (i16 >= 4) {
                                            break;
                                        }
                                        if (bArr2[i14 + i16] != bArr3[i16]) {
                                            break;
                                        }
                                        i16++;
                                    }
                                }
                                i14++;
                            }
                        } while (i14 != -1);
                        byte[][] bArr4 = new byte[arrayList2.size()][];
                        int i17 = 0;
                        while (i17 < arrayList2.size()) {
                            int iIntValue = ((Integer) arrayList2.get(i17)).intValue();
                            int iIntValue2 = (i17 < arrayList2.size() + (-1) ? ((Integer) arrayList2.get(i17 + 1)).intValue() : length) - iIntValue;
                            byte[] bArr5 = new byte[iIntValue2];
                            System.arraycopy(bArr2, iIntValue, bArr5, 0, iIntValue2);
                            bArr4[i17] = bArr5;
                            i17++;
                        }
                        bArr = bArr4;
                        break;
                    }
                    if (bArr2[i13] != bArr3[i13]) {
                        bArr = null;
                        break;
                    }
                    i13++;
                }
                if (bArr == null) {
                    arrayList.add(bArr2);
                    return arrayList;
                }
                Collections.addAll(arrayList, bArr);
            }
            return arrayList;
        }

        @Override // q6.b.a
        public final Object b() {
            return this.f31411e;
        }

        /* JADX WARN: Code duplicated, block: B:82:0x015b  */
        @Override // q6.b.a
        public final void j(XmlPullParser xmlPullParser) throws c1 {
            String str;
            int i10;
            Format.b bVar = new Format.b();
            String attributeValue = xmlPullParser.getAttributeValue(null, "FourCC");
            if (attributeValue == null) {
                throw new C0311b("FourCC");
            }
            if (attributeValue.equalsIgnoreCase("H264") || attributeValue.equalsIgnoreCase("X264") || attributeValue.equalsIgnoreCase("AVC1") || attributeValue.equalsIgnoreCase("DAVC")) {
                str = MimeTypes.VIDEO_H264;
            } else if (attributeValue.equalsIgnoreCase("AAC") || attributeValue.equalsIgnoreCase("AACL") || attributeValue.equalsIgnoreCase("AACH") || attributeValue.equalsIgnoreCase("AACP")) {
                str = "audio/mp4a-latm";
            } else if (attributeValue.equalsIgnoreCase("TTML") || attributeValue.equalsIgnoreCase("DFXP")) {
                str = "application/ttml+xml";
            } else if (attributeValue.equalsIgnoreCase("ac-3") || attributeValue.equalsIgnoreCase("dac3")) {
                str = "audio/ac3";
            } else if (attributeValue.equalsIgnoreCase("ec-3") || attributeValue.equalsIgnoreCase("dec3")) {
                str = "audio/eac3";
            } else if (attributeValue.equalsIgnoreCase("dtsc")) {
                str = "audio/vnd.dts";
            } else if (attributeValue.equalsIgnoreCase("dtsh") || attributeValue.equalsIgnoreCase("dtsl")) {
                str = "audio/vnd.dts.hd";
            } else if (attributeValue.equalsIgnoreCase("dtse")) {
                str = "audio/vnd.dts.hd;profile=lbr";
            } else {
                str = attributeValue.equalsIgnoreCase("opus") ? "audio/opus" : null;
            }
            int iIntValue = ((Integer) c("Type")).intValue();
            if (iIntValue == 2) {
                ArrayList arrayListM = m(xmlPullParser.getAttributeValue(null, "CodecPrivateData"));
                bVar.j = "video/mp4";
                bVar.f9453p = a.i(xmlPullParser, "MaxWidth");
                bVar.f9454q = a.i(xmlPullParser, "MaxHeight");
                bVar.f9450m = arrayListM;
            } else if (iIntValue == 1) {
                if (str == null) {
                    str = "audio/mp4a-latm";
                }
                int i11 = a.i(xmlPullParser, "Channels");
                int i12 = a.i(xmlPullParser, "SamplingRate");
                ArrayList arrayListM2 = m(xmlPullParser.getAttributeValue(null, "CodecPrivateData"));
                boolean zIsEmpty = arrayListM2.isEmpty();
                List<byte[]> listSingletonList = arrayListM2;
                if (zIsEmpty && "audio/mp4a-latm".equals(str)) {
                    listSingletonList = arrayListM2;
                    listSingletonList = Collections.singletonList(e5.a.a(i12, i11));
                }
                listSingletonList = arrayListM2;
                bVar.j = "audio/mp4";
                bVar.f9460x = i11;
                bVar.f9461y = i12;
                bVar.f9450m = listSingletonList;
            } else if (iIntValue == 3) {
                String str2 = (String) c("Subtype");
                if (str2 == null) {
                    i10 = 0;
                } else if (str2.equals("CAPT")) {
                    i10 = 64;
                } else if (str2.equals("DESC")) {
                    i10 = 1024;
                } else {
                    i10 = 0;
                }
                bVar.j = "application/mp4";
                bVar.f9443e = i10;
            } else {
                bVar.j = "application/mp4";
            }
            bVar.f9439a = xmlPullParser.getAttributeValue(null, "Index");
            bVar.f9440b = (String) c("Name");
            bVar.f9448k = str;
            bVar.f9444f = a.i(xmlPullParser, "Bitrate");
            bVar.f9441c = (String) c("Language");
            this.f31411e = new Format(bVar);
        }
    }

    public static class e extends a {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final LinkedList f31412e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f31413f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f31414g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public long f31415h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public long f31416i;
        public long j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public int f31417k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public boolean f31418l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public q6.a.C0310a f31419m;

        public e(String str) {
            super(null, str, "SmoothStreamingMedia");
            this.f31417k = -1;
            this.f31419m = null;
            this.f31412e = new LinkedList();
        }

        @Override // q6.b.a
        public final void a(Object obj) {
            if (obj instanceof q6.a.b) {
                this.f31412e.add((q6.a.b) obj);
            } else if (obj instanceof q6.a.C0310a) {
                d7.a.d(this.f31419m == null);
                this.f31419m = (q6.a.C0310a) obj;
            }
        }

        @Override // q6.b.a
        public final Object b() {
            LinkedList linkedList = this.f31412e;
            int size = linkedList.size();
            q6.a.b[] bVarArr = new q6.a.b[size];
            linkedList.toArray(bVarArr);
            q6.a.C0310a c0310a = this.f31419m;
            if (c0310a != null) {
                DrmInitData drmInitData = new DrmInitData(new DrmInitData.SchemeData(c0310a.f31385a, null, "video/mp4", c0310a.f31386b));
                for (int i10 = 0; i10 < size; i10++) {
                    q6.a.b bVar = bVarArr[i10];
                    int i11 = bVar.f31388a;
                    if (i11 == 2 || i11 == 1) {
                        Format[] formatArr = bVar.j;
                        for (int i12 = 0; i12 < formatArr.length; i12++) {
                            Format.b bVarA = formatArr[i12].a();
                            bVarA.f9451n = drmInitData;
                            formatArr[i12] = new Format(bVarA);
                        }
                    }
                }
            }
            int i13 = this.f31413f;
            int i14 = this.f31414g;
            long j = this.f31415h;
            long j10 = this.f31416i;
            long j11 = this.j;
            return new q6.a(i13, i14, j10 == 0 ? -9223372036854775807L : j0.K(j10, 1000000L, j), j11 != 0 ? j0.K(j11, 1000000L, j) : -9223372036854775807L, this.f31417k, this.f31418l, this.f31419m, bVarArr);
        }

        @Override // q6.b.a
        public final void j(XmlPullParser xmlPullParser) throws c1 {
            this.f31413f = a.i(xmlPullParser, "MajorVersion");
            this.f31414g = a.i(xmlPullParser, "MinorVersion");
            this.f31415h = a.h(xmlPullParser, "TimeScale", 10000000L);
            String attributeValue = xmlPullParser.getAttributeValue(null, fw.f15067m);
            if (attributeValue == null) {
                throw new C0311b(fw.f15067m);
            }
            try {
                this.f31416i = Long.parseLong(attributeValue);
                this.j = a.h(xmlPullParser, "DVRWindowLength", 0L);
                this.f31417k = a.g(xmlPullParser, "LookaheadCount");
                String attributeValue2 = xmlPullParser.getAttributeValue(null, "IsLive");
                this.f31418l = attributeValue2 != null ? Boolean.parseBoolean(attributeValue2) : false;
                l(Long.valueOf(this.f31415h), "TimeScale");
            } catch (NumberFormatException e10) {
                throw c1.b(e10, null);
            }
        }
    }

    public static class f extends a {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final String f31420e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final LinkedList f31421f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f31422g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public String f31423h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public long f31424i;
        public String j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public String f31425k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public int f31426l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public int f31427m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public int f31428n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public int f31429o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public String f31430p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public ArrayList<Long> f31431q;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public long f31432r;

        public f(a aVar, String str) {
            super(aVar, str, "StreamIndex");
            this.f31420e = str;
            this.f31421f = new LinkedList();
        }

        @Override // q6.b.a
        public final void a(Object obj) {
            if (obj instanceof Format) {
                this.f31421f.add((Format) obj);
            }
        }

        @Override // q6.b.a
        public final Object b() {
            LinkedList linkedList = this.f31421f;
            Format[] formatArr = new Format[linkedList.size()];
            linkedList.toArray(formatArr);
            String str = this.f31425k;
            int i10 = this.f31422g;
            String str2 = this.f31423h;
            long j = this.f31424i;
            String str3 = this.j;
            int i11 = this.f31426l;
            int i12 = this.f31427m;
            int i13 = this.f31428n;
            int i14 = this.f31429o;
            String str4 = this.f31430p;
            ArrayList<Long> arrayList = this.f31431q;
            long j10 = this.f31432r;
            int i15 = j0.f21513a;
            int size = arrayList.size();
            long[] jArr = new long[size];
            if (j >= 1000000 && j % 1000000 == 0) {
                long j11 = j / 1000000;
                for (int i16 = 0; i16 < size; i16++) {
                    jArr[i16] = arrayList.get(i16).longValue() / j11;
                }
            } else if (j >= 1000000 || 1000000 % j != 0) {
                double d10 = 1000000 / j;
                int i17 = 0;
                while (i17 < size) {
                    double d11 = d10;
                    jArr[i17] = (long) (arrayList.get(i17).longValue() * d11);
                    i17++;
                    d10 = d11;
                }
            } else {
                long j12 = 1000000 / j;
                for (int i18 = 0; i18 < size; i18++) {
                    jArr[i18] = arrayList.get(i18).longValue() * j12;
                }
            }
            return new q6.a.b(this.f31420e, str, i10, str2, j, str3, i11, i12, i13, i14, str4, formatArr, arrayList, jArr, j0.K(j10, 1000000L, j));
        }

        @Override // q6.b.a
        public final boolean d(String str) {
            return "c".equals(str);
        }

        @Override // q6.b.a
        public final void j(XmlPullParser xmlPullParser) throws c1 {
            int i10 = 1;
            if (!"c".equals(xmlPullParser.getName())) {
                String attributeValue = xmlPullParser.getAttributeValue(null, "Type");
                if (attributeValue == null) {
                    throw new C0311b("Type");
                }
                if (!MimeTypes.BASE_TYPE_AUDIO.equalsIgnoreCase(attributeValue)) {
                    if (MimeTypes.BASE_TYPE_VIDEO.equalsIgnoreCase(attributeValue)) {
                        i10 = 2;
                    } else {
                        if (!"text".equalsIgnoreCase(attributeValue)) {
                            throw c1.b(null, "Invalid key value[" + attributeValue + "]");
                        }
                        i10 = 3;
                    }
                }
                this.f31422g = i10;
                l(Integer.valueOf(i10), "Type");
                if (this.f31422g == 3) {
                    String attributeValue2 = xmlPullParser.getAttributeValue(null, "Subtype");
                    if (attributeValue2 == null) {
                        throw new C0311b("Subtype");
                    }
                    this.f31423h = attributeValue2;
                } else {
                    this.f31423h = xmlPullParser.getAttributeValue(null, "Subtype");
                }
                l(this.f31423h, "Subtype");
                String attributeValue3 = xmlPullParser.getAttributeValue(null, "Name");
                this.j = attributeValue3;
                l(attributeValue3, "Name");
                String attributeValue4 = xmlPullParser.getAttributeValue(null, "Url");
                if (attributeValue4 == null) {
                    throw new C0311b("Url");
                }
                this.f31425k = attributeValue4;
                this.f31426l = a.g(xmlPullParser, "MaxWidth");
                this.f31427m = a.g(xmlPullParser, "MaxHeight");
                this.f31428n = a.g(xmlPullParser, "DisplayWidth");
                this.f31429o = a.g(xmlPullParser, "DisplayHeight");
                String attributeValue5 = xmlPullParser.getAttributeValue(null, "Language");
                this.f31430p = attributeValue5;
                l(attributeValue5, "Language");
                long jG = a.g(xmlPullParser, "TimeScale");
                this.f31424i = jG;
                if (jG == -1) {
                    this.f31424i = ((Long) c("TimeScale")).longValue();
                }
                this.f31431q = new ArrayList<>();
                return;
            }
            int size = this.f31431q.size();
            long jH = a.h(xmlPullParser, "t", -9223372036854775807L);
            if (jH == -9223372036854775807L) {
                if (size == 0) {
                    jH = 0;
                } else {
                    if (this.f31432r == -1) {
                        throw c1.b(null, "Unable to infer start time");
                    }
                    jH = this.f31432r + this.f31431q.get(size - 1).longValue();
                }
            }
            this.f31431q.add(Long.valueOf(jH));
            this.f31432r = a.h(xmlPullParser, "d", -9223372036854775807L);
            long jH2 = a.h(xmlPullParser, AndroidDynamicDeviceInfoDataSource.DIRECTORY_MODE_READ, 1L);
            if (jH2 > 1 && this.f31432r == -9223372036854775807L) {
                throw c1.b(null, "Repeated chunk with unspecified duration");
            }
            while (true) {
                long j = i10;
                if (j >= jH2) {
                    return;
                }
                this.f31431q.add(Long.valueOf((this.f31432r * j) + jH));
                i10++;
            }
        }
    }

    public b() {
        try {
            this.f31403a = XmlPullParserFactory.newInstance();
        } catch (XmlPullParserException e10) {
            throw new RuntimeException("Couldn't create XmlPullParserFactory instance", e10);
        }
    }

    @Override // c7.z.a
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public q6.a a(Uri uri, InputStream inputStream) throws IOException {
        try {
            XmlPullParser xmlPullParserNewPullParser = this.f31403a.newPullParser();
            xmlPullParserNewPullParser.setInput(inputStream, null);
            return (q6.a) new e(uri.toString()).e(xmlPullParserNewPullParser);
        } catch (XmlPullParserException e10) {
            throw c1.b(e10, null);
        }
    }
}
