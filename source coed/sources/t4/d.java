package t4;

import a1.h;
import a5.s;
import android.util.Base64;
import android.util.Pair;
import androidx.appcompat.widget.z;
import b5.r;
import c4.b0;
import com.huawei.openalliance.ad.ppskit.constant.fw;
import com.unity3d.ads.core.data.datasource.AndroidDynamicDeviceInfoDataSource;
import com.unity3d.services.core.device.MimeTypes;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.LinkedList;
import java.util.UUID;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import org.xmlpull.v1.XmlPullParserFactory;

/* JADX INFO: loaded from: classes.dex */
public final class d implements s.a<t4.c> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final XmlPullParserFactory f34159a;

    public static abstract class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f34160a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f34161b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final a f34162c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final LinkedList f34163d = new LinkedList();

        public a(a aVar, String str, String str2) {
            this.f34162c = aVar;
            this.f34160a = str;
            this.f34161b = str2;
        }

        public static int g(XmlPullParser xmlPullParser, String str) throws b0 {
            String attributeValue = xmlPullParser.getAttributeValue(null, str);
            if (attributeValue == null) {
                return -1;
            }
            try {
                return Integer.parseInt(attributeValue);
            } catch (NumberFormatException e10) {
                throw new b0(e10);
            }
        }

        public static long h(XmlPullParser xmlPullParser, String str, long j) throws b0 {
            String attributeValue = xmlPullParser.getAttributeValue(null, str);
            if (attributeValue == null) {
                return j;
            }
            try {
                return Long.parseLong(attributeValue);
            } catch (NumberFormatException e10) {
                throw new b0(e10);
            }
        }

        public static int i(XmlPullParser xmlPullParser, String str) throws b0 {
            String attributeValue = xmlPullParser.getAttributeValue(null, str);
            if (attributeValue == null) {
                throw new b(str);
            }
            try {
                return Integer.parseInt(attributeValue);
            } catch (NumberFormatException e10) {
                throw new b0(e10);
            }
        }

        public void a(Object obj) {
        }

        public abstract Object b();

        public final Object c(String str) {
            int i10 = 0;
            while (true) {
                LinkedList linkedList = this.f34163d;
                if (i10 >= linkedList.size()) {
                    a aVar = this.f34162c;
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
                a eVar = null;
                if (eventType == 1) {
                    return null;
                }
                if (eventType == 2) {
                    String name = xmlPullParser.getName();
                    if (this.f34161b.equals(name)) {
                        j(xmlPullParser);
                        z10 = true;
                    } else if (z10) {
                        if (i10 > 0) {
                            i10++;
                        } else if (d(name)) {
                            j(xmlPullParser);
                        } else {
                            boolean zEquals = "QualityLevel".equals(name);
                            String str = this.f34160a;
                            if (zEquals) {
                                eVar = new f(this, str);
                            } else if ("Protection".equals(name)) {
                                eVar = new c(this, str, "Protection");
                            } else if ("StreamIndex".equals(name)) {
                                eVar = new e(this, str);
                            }
                            if (eVar == null) {
                                i10 = 1;
                            } else {
                                a(eVar.e(xmlPullParser));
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

        public void f(XmlPullParser xmlPullParser) throws b0 {
        }

        public abstract void j(XmlPullParser xmlPullParser) throws b0;

        public void k(XmlPullParser xmlPullParser) throws b0 {
        }
    }

    public static class b extends b0 {
        public b(String str) {
            super("Missing required field: ".concat(str));
        }
    }

    public static class c extends a {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f34164e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public UUID f34165f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public byte[] f34166g;

        @Override // t4.d.a
        public final Object b() {
            UUID uuid = this.f34165f;
            byte[] bArr = this.f34166g;
            int length = bArr.length + 32;
            ByteBuffer byteBufferAllocate = ByteBuffer.allocate(length);
            byteBufferAllocate.putInt(length);
            byteBufferAllocate.putInt(l4.a.V);
            byteBufferAllocate.putInt(0);
            byteBufferAllocate.putLong(uuid.getMostSignificantBits());
            byteBufferAllocate.putLong(uuid.getLeastSignificantBits());
            byteBufferAllocate.putInt(bArr.length);
            byteBufferAllocate.put(bArr);
            return new t4.c.a(uuid, byteBufferAllocate.array());
        }

        @Override // t4.d.a
        public final boolean d(String str) {
            return "ProtectionHeader".equals(str);
        }

        @Override // t4.d.a
        public final void f(XmlPullParser xmlPullParser) {
            if ("ProtectionHeader".equals(xmlPullParser.getName())) {
                this.f34164e = false;
            }
        }

        @Override // t4.d.a
        public final void j(XmlPullParser xmlPullParser) {
            if ("ProtectionHeader".equals(xmlPullParser.getName())) {
                this.f34164e = true;
                String attributeValue = xmlPullParser.getAttributeValue(null, "SystemID");
                if (attributeValue.charAt(0) == '{' && attributeValue.charAt(attributeValue.length() - 1) == '}') {
                    attributeValue = z.d(1, 1, attributeValue);
                }
                this.f34165f = UUID.fromString(attributeValue);
            }
        }

        @Override // t4.d.a
        public final void k(XmlPullParser xmlPullParser) {
            if (this.f34164e) {
                this.f34166g = Base64.decode(xmlPullParser.getText(), 0);
            }
        }
    }

    /* JADX INFO: renamed from: t4.d$d, reason: collision with other inner class name */
    public static class C0360d extends a {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public long f34167e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public long f34168f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public long f34169g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public boolean f34170h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public t4.c.a f34171i;
        public LinkedList j;

        @Override // t4.d.a
        public final void a(Object obj) {
            if (obj instanceof t4.c.b) {
                this.j.add((t4.c.b) obj);
            } else if (obj instanceof t4.c.a) {
                h.f(this.f34171i == null);
                this.f34171i = (t4.c.a) obj;
            }
        }

        @Override // t4.d.a
        public final Object b() {
            LinkedList linkedList = this.j;
            t4.c.b[] bVarArr = new t4.c.b[linkedList.size()];
            linkedList.toArray(bVarArr);
            return new t4.c(this.f34167e, this.f34168f, this.f34169g, this.f34170h, this.f34171i, bVarArr);
        }

        @Override // t4.d.a
        public final void j(XmlPullParser xmlPullParser) throws b0 {
            a.i(xmlPullParser, "MajorVersion");
            a.i(xmlPullParser, "MinorVersion");
            this.f34167e = a.h(xmlPullParser, "TimeScale", 10000000L);
            String attributeValue = xmlPullParser.getAttributeValue(null, fw.f15067m);
            if (attributeValue == null) {
                throw new b(fw.f15067m);
            }
            try {
                this.f34168f = Long.parseLong(attributeValue);
                this.f34169g = a.h(xmlPullParser, "DVRWindowLength", 0L);
                a.g(xmlPullParser, "LookaheadCount");
                String attributeValue2 = xmlPullParser.getAttributeValue(null, "IsLive");
                this.f34170h = attributeValue2 != null ? Boolean.parseBoolean(attributeValue2) : false;
                this.f34163d.add(Pair.create("TimeScale", Long.valueOf(this.f34167e)));
            } catch (NumberFormatException e10) {
                throw new b0(e10);
            }
        }
    }

    public static class e extends a {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final String f34172e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final LinkedList f34173f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f34174g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public long f34175h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public String f34176i;
        public ArrayList<Long> j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public long f34177k;

        public e(a aVar, String str) {
            super(aVar, str, "StreamIndex");
            this.f34172e = str;
            this.f34173f = new LinkedList();
        }

        @Override // t4.d.a
        public final void a(Object obj) {
            if (obj instanceof t4.c.C0359c) {
                this.f34173f.add((t4.c.C0359c) obj);
            }
        }

        @Override // t4.d.a
        public final Object b() {
            LinkedList linkedList = this.f34173f;
            t4.c.C0359c[] c0359cArr = new t4.c.C0359c[linkedList.size()];
            linkedList.toArray(c0359cArr);
            return new t4.c.b(this.f34172e, this.f34176i, this.f34174g, this.f34175h, c0359cArr, this.j, this.f34177k);
        }

        @Override // t4.d.a
        public final boolean d(String str) {
            return "c".equals(str);
        }

        @Override // t4.d.a
        public final void j(XmlPullParser xmlPullParser) throws b0 {
            int i10 = 1;
            if (!"c".equals(xmlPullParser.getName())) {
                String attributeValue = xmlPullParser.getAttributeValue(null, "Type");
                if (attributeValue == null) {
                    throw new b("Type");
                }
                if (MimeTypes.BASE_TYPE_AUDIO.equalsIgnoreCase(attributeValue)) {
                    i10 = 0;
                } else if (!MimeTypes.BASE_TYPE_VIDEO.equalsIgnoreCase(attributeValue)) {
                    if (!"text".equalsIgnoreCase(attributeValue)) {
                        throw new b0(a0.a.b("Invalid key value[", attributeValue, "]"));
                    }
                    i10 = 2;
                }
                this.f34174g = i10;
                Pair pairCreate = Pair.create("Type", Integer.valueOf(i10));
                LinkedList linkedList = this.f34163d;
                linkedList.add(pairCreate);
                if (this.f34174g != 2) {
                    xmlPullParser.getAttributeValue(null, "Subtype");
                } else if (xmlPullParser.getAttributeValue(null, "Subtype") == null) {
                    throw new b("Subtype");
                }
                xmlPullParser.getAttributeValue(null, "Name");
                a.g(xmlPullParser, "QualityLevels");
                String attributeValue2 = xmlPullParser.getAttributeValue(null, "Url");
                if (attributeValue2 == null) {
                    throw new b("Url");
                }
                this.f34176i = attributeValue2;
                a.g(xmlPullParser, "MaxWidth");
                a.g(xmlPullParser, "MaxHeight");
                a.g(xmlPullParser, "DisplayWidth");
                a.g(xmlPullParser, "DisplayHeight");
                linkedList.add(Pair.create("Language", xmlPullParser.getAttributeValue(null, "Language")));
                long jG = a.g(xmlPullParser, "TimeScale");
                this.f34175h = jG;
                if (jG == -1) {
                    this.f34175h = ((Long) c("TimeScale")).longValue();
                }
                this.j = new ArrayList<>();
                return;
            }
            int size = this.j.size();
            long jH = a.h(xmlPullParser, "t", -1L);
            if (jH == -1) {
                if (size == 0) {
                    jH = 0;
                } else {
                    if (this.f34177k == -1) {
                        throw new b0("Unable to infer start time");
                    }
                    jH = this.j.get(size - 1).longValue() + this.f34177k;
                }
            }
            this.j.add(Long.valueOf(jH));
            this.f34177k = a.h(xmlPullParser, "d", -1L);
            long jH2 = a.h(xmlPullParser, AndroidDynamicDeviceInfoDataSource.DIRECTORY_MODE_READ, 1L);
            if (jH2 > 1 && this.f34177k == -1) {
                throw new b0("Repeated chunk with unspecified duration");
            }
            while (true) {
                long j = i10;
                if (j >= jH2) {
                    return;
                }
                this.j.add(Long.valueOf((this.f34177k * j) + jH));
                i10++;
            }
        }
    }

    public static class f extends a {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final LinkedList f34178e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f34179f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f34180g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public String f34181h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f34182i;
        public int j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public int f34183k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public int f34184l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public String f34185m;

        public f(a aVar, String str) {
            super(aVar, str, "QualityLevel");
            this.f34178e = new LinkedList();
        }

        public static String l(String str) {
            if (str.equalsIgnoreCase("H264") || str.equalsIgnoreCase("X264") || str.equalsIgnoreCase("AVC1") || str.equalsIgnoreCase("DAVC")) {
                return MimeTypes.VIDEO_H264;
            }
            if (str.equalsIgnoreCase("AAC") || str.equalsIgnoreCase("AACL") || str.equalsIgnoreCase("AACH") || str.equalsIgnoreCase("AACP")) {
                return "audio/mp4a-latm";
            }
            if (str.equalsIgnoreCase("TTML")) {
                return "application/ttml+xml";
            }
            if (str.equalsIgnoreCase("ac-3") || str.equalsIgnoreCase("dac3")) {
                return "audio/ac3";
            }
            if (str.equalsIgnoreCase("ec-3") || str.equalsIgnoreCase("dec3")) {
                return "audio/eac3";
            }
            if (str.equalsIgnoreCase("dtsc")) {
                return "audio/vnd.dts";
            }
            if (str.equalsIgnoreCase("dtsh") || str.equalsIgnoreCase("dtsl")) {
                return "audio/vnd.dts.hd";
            }
            if (str.equalsIgnoreCase("dtse")) {
                return "audio/vnd.dts.hd;profile=lbr";
            }
            if (str.equalsIgnoreCase("opus")) {
                return "audio/opus";
            }
            return null;
        }

        @Override // t4.d.a
        public final Object b() {
            byte[][] bArr;
            LinkedList linkedList = this.f34178e;
            if (linkedList.isEmpty()) {
                bArr = null;
            } else {
                bArr = new byte[linkedList.size()][];
                linkedList.toArray(bArr);
            }
            return new t4.c.C0359c(this.f34179f, this.f34180g, this.f34181h, bArr, this.f34182i, this.j, this.f34183k, this.f34184l, this.f34185m);
        }

        @Override // t4.d.a
        public final void j(XmlPullParser xmlPullParser) throws b0 {
            int iIntValue = ((Integer) c("Type")).intValue();
            this.f34179f = a.g(xmlPullParser, "Index");
            this.f34180g = a.i(xmlPullParser, "Bitrate");
            this.f34185m = (String) c("Language");
            byte[][] bArr = null;
            if (iIntValue == 1) {
                this.j = a.i(xmlPullParser, "MaxHeight");
                this.f34182i = a.i(xmlPullParser, "MaxWidth");
                String attributeValue = xmlPullParser.getAttributeValue(null, "FourCC");
                if (attributeValue == null) {
                    throw new b("FourCC");
                }
                this.f34181h = l(attributeValue);
            } else {
                this.j = -1;
                this.f34182i = -1;
                String attributeValue2 = xmlPullParser.getAttributeValue(null, "FourCC");
                this.f34181h = attributeValue2 != null ? l(attributeValue2) : iIntValue == 0 ? "audio/mp4a-latm" : null;
            }
            if (iIntValue == 0) {
                this.f34183k = a.i(xmlPullParser, "SamplingRate");
                this.f34184l = a.i(xmlPullParser, "Channels");
            } else {
                this.f34183k = -1;
                this.f34184l = -1;
            }
            String attributeValue3 = xmlPullParser.getAttributeValue(null, "CodecPrivateData");
            if (attributeValue3 == null || attributeValue3.length() <= 0) {
                return;
            }
            byte[] bArrF = r.f(attributeValue3);
            if (bArrF.length > 4) {
                int i10 = 0;
                while (true) {
                    byte[] bArr2 = b5.b.f4450a;
                    if (i10 >= 4) {
                        ArrayList arrayList = new ArrayList();
                        int i11 = 0;
                        do {
                            arrayList.add(Integer.valueOf(i11));
                            i11 += 4;
                            int length = bArrF.length - 4;
                            while (true) {
                                if (i11 > length) {
                                    i11 = -1;
                                    break;
                                }
                                if (bArrF.length - i11 > 4) {
                                    int i12 = 0;
                                    while (true) {
                                        if (i12 >= 4) {
                                            break;
                                        } else if (bArrF[i11 + i12] != bArr2[i12]) {
                                            break;
                                        } else {
                                            i12++;
                                        }
                                    }
                                }
                                i11++;
                            }
                        } while (i11 != -1);
                        bArr = new byte[arrayList.size()][];
                        int i13 = 0;
                        while (i13 < arrayList.size()) {
                            int iIntValue2 = ((Integer) arrayList.get(i13)).intValue();
                            int iIntValue3 = (i13 < arrayList.size() - 1 ? ((Integer) arrayList.get(i13 + 1)).intValue() : bArrF.length) - iIntValue2;
                            byte[] bArr3 = new byte[iIntValue3];
                            System.arraycopy(bArrF, iIntValue2, bArr3, 0, iIntValue3);
                            bArr[i13] = bArr3;
                            i13++;
                        }
                        break;
                    }
                    if (bArrF[i10] != bArr2[i10]) {
                        break;
                    } else {
                        i10++;
                    }
                }
            }
            LinkedList linkedList = this.f34178e;
            if (bArr == null) {
                linkedList.add(bArrF);
                return;
            }
            for (byte[] bArr4 : bArr) {
                linkedList.add(bArr4);
            }
        }
    }

    public d() {
        try {
            this.f34159a = XmlPullParserFactory.newInstance();
        } catch (XmlPullParserException e10) {
            throw new RuntimeException("Couldn't create XmlPullParserFactory instance", e10);
        }
    }

    @Override // a5.s.a
    public final Object a(String str, a5.f fVar) throws IOException {
        try {
            XmlPullParser xmlPullParserNewPullParser = this.f34159a.newPullParser();
            xmlPullParserNewPullParser.setInput(fVar, null);
            C0360d c0360d = new C0360d(null, str, "SmoothStreamingMedia");
            c0360d.f34171i = null;
            c0360d.j = new LinkedList();
            return (t4.c) c0360d.e(xmlPullParserNewPullParser);
        } catch (XmlPullParserException e10) {
            throw new b0(e10);
        }
    }
}
