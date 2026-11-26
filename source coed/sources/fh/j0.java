package fh;

import java.util.LinkedHashMap;
import java.util.Map;
import org.xmlpull.v1.XmlPullParser;

/* JADX INFO: loaded from: classes4.dex */
public final class j0 {
    public static void a(kh.b bVar, gh.f fVar) {
        XmlPullParser xmlPullParser = bVar.f27017a;
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        while (xmlPullParser.getEventType() != 1) {
            if (xmlPullParser.getEventType() == 2 && xmlPullParser.getName().equals("webtv")) {
                String attributeValue = xmlPullParser.getAttributeValue(null, com.huawei.openalliance.ad.constant.w.ck);
                String attributeValue2 = xmlPullParser.getAttributeValue(null, "iconsrc");
                String attributeValue3 = xmlPullParser.getAttributeValue(null, "url");
                linkedHashMap.clear();
                if (attributeValue2 != null) {
                    linkedHashMap.put(g.b.f22932m, attributeValue2);
                }
                if (attributeValue != null && attributeValue3 != null) {
                    linkedHashMap.put(g.b.f22925e, attributeValue);
                    pc.p<Map<g.b, String>, String, cc.r> pVar = fVar.f23556c;
                    if (pVar != null) {
                        pVar.invoke(linkedHashMap, attributeValue3);
                    }
                }
            }
            bVar.next();
        }
    }
}
