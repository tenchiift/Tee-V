package vg;

import com.huawei.openalliance.ad.constant.av;
import com.huawei.openalliance.ad.ppskit.constant.et;
import java.io.BufferedReader;
import java.io.IOException;
import java.util.Arrays;
import java.util.Collection;
import java.util.EnumMap;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import javax.xml.stream.XMLStreamException;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import vh.h1;

/* JADX INFO: loaded from: classes4.dex */
public final class z {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final List<String> f35769a = Arrays.asList(et.f14871a, et.f14872b, "udp://", "rtsp://", "rtmp://", "acestream://", "rtp://");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final List<String> f35770b = Arrays.asList(et.f14871a, et.f14872b);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final List<String> f35771c = Arrays.asList(".png", ".jpg", ".gif", ".png");

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Set<String> f35772d = dc.g0.n("mp4", "mkv", "avi", "wmv", "flv");

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public static final void a(BufferedReader bufferedReader, gh.f fVar) throws XmlPullParserException, XMLStreamException, IOException {
        pc.l<Map<fh.g.c, String>, cc.r> lVar;
        String strE;
        kh.b bVarD = h1.d(h1.f35887a, bufferedReader);
        XmlPullParser xmlPullParser = bVarD.f27017a;
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        String strNextText = null;
        boolean z10 = false;
        boolean z11 = false;
        while (xmlPullParser.getEventType() != 1) {
            int eventType = xmlPullParser.getEventType();
            if (eventType != 2) {
                if (eventType == 3) {
                    String name = xmlPullParser.getName();
                    if (name.equals("extension")) {
                        z10 = false;
                    } else if (name.equals("track")) {
                        if (linkedHashMap.get(fh.g.b.f22925e) != null) {
                            List<String> list = f35769a;
                            if (!(list instanceof Collection) || !list.isEmpty()) {
                                for (String str : list) {
                                    if (strNextText != null && xc.l.w(strNextText, str, false)) {
                                        pc.p<Map<fh.g.b, String>, String, cc.r> pVar = fVar.f23556c;
                                        if (pVar == null) {
                                            break;
                                        }
                                        pVar.invoke(linkedHashMap, strNextText);
                                        break;
                                    }
                                }
                            }
                        }
                        linkedHashMap.clear();
                        strNextText = null;
                        z11 = false;
                    }
                }
            } else if (z10) {
                if (xmlPullParser.getName().equals("meta")) {
                    String strNextText2 = xmlPullParser.nextText();
                    if (xc.l.w(strNextText2, "#tv/url=", false)) {
                        String strD0 = xc.n.d0(strNextText2, "url=");
                        if (!xc.n.z(strD0, '?')) {
                            strD0 = xc.n.h0(strD0, '&');
                        }
                        linkedHashSet.add(strD0);
                    }
                }
            } else if (z11) {
                String name2 = xmlPullParser.getName();
                switch (name2.hashCode()) {
                    case -612557761:
                        if (name2.equals("extension")) {
                            z10 = true;
                        }
                        break;
                    case 50511102:
                        if (name2.equals(com.huawei.openalliance.ad.constant.w.cl)) {
                            linkedHashMap.put(fh.g.b.f22927g, xmlPullParser.nextText());
                        }
                        break;
                    case 92896879:
                        if (name2.equals("album")) {
                            fh.g.b bVar = fh.g.b.f22927g;
                            if (!linkedHashMap.containsKey(bVar)) {
                                linkedHashMap.put(bVar, xmlPullParser.nextText());
                            }
                        }
                        break;
                    case 100313435:
                        if (name2.equals("image") && (strE = ag.h0.E(xmlPullParser.nextText())) != null) {
                            linkedHashMap.put(fh.g.b.f22932m, strE);
                        }
                        break;
                    case 110371416:
                        if (name2.equals(com.huawei.openalliance.ad.constant.w.ck)) {
                            linkedHashMap.put(fh.g.b.f22925e, xc.n.l0(xmlPullParser.nextText()).toString());
                        }
                        break;
                    case 1901043637:
                        if (name2.equals(av.at)) {
                            strNextText = xmlPullParser.nextText();
                        }
                        break;
                }
            } else if (xmlPullParser.getName().equals("track")) {
                z11 = true;
            }
            bVarD.next();
        }
        bVarD.close();
        EnumMap enumMap = new EnumMap(fh.g.c.class);
        if (!linkedHashSet.isEmpty()) {
            enumMap.put(fh.g.c.URL_TVG, dc.s.h0(linkedHashSet, com.huawei.openalliance.ad.constant.w.aG, null, null, null, 62));
        }
        if (enumMap.isEmpty() || (lVar = fVar.f23554a) == null) {
            return;
        }
        lVar.invoke(enumMap);
    }
}
