package fh;

import com.huawei.openalliance.ad.ppskit.beans.metadata.LocalChannelInfo;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.xmlpull.v1.XmlPullParser;

/* JADX INFO: loaded from: classes4.dex */
public final class s {
    public static void a(kh.b bVar, gh.f fVar) {
        XmlPullParser xmlPullParser = bVar.f27017a;
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        LinkedHashMap linkedHashMap2 = new LinkedHashMap();
        while (xmlPullParser.getEventType() != 1) {
            if (xmlPullParser.getEventType() != 2) {
                break;
                break;
            }
            String name = xmlPullParser.getName();
            String text = null;
            if (name.equals(com.huawei.openalliance.ad.constant.w.cl)) {
                String text2 = null;
                while (xmlPullParser.getEventType() != 1) {
                    if (xmlPullParser.getEventType() != 2) {
                        if (xmlPullParser.getEventType() == 3 && xmlPullParser.getName().equals(com.huawei.openalliance.ad.constant.w.cl)) {
                            if (text != null && text2 != null) {
                                linkedHashMap2.put(text, text2);
                                break;
                            } else {
                                break;
                                break;
                            }
                        }
                    } else {
                        String name2 = xmlPullParser.getName();
                        if (name2.equals("category_id")) {
                            if (xmlPullParser.next() == 4) {
                                text = xmlPullParser.getText();
                            }
                        } else if (name2.equals("category_title") && xmlPullParser.next() == 4) {
                            text2 = xmlPullParser.getText();
                        }
                    }
                }
            } else if (name.equals(LocalChannelInfo.KEY_CHANNEL)) {
                String text3 = null;
                String text4 = null;
                while (true) {
                    if (xmlPullParser.getEventType() != 1) {
                        if (xmlPullParser.getEventType() == 2) {
                            String name3 = xmlPullParser.getName();
                            int iHashCode = name3.hashCode();
                            if (iHashCode != -1194425296) {
                                if (iHashCode != 110371416) {
                                    if (iHashCode == 1537780732) {
                                        if (name3.equals("category_id") && xmlPullParser.next() == 4) {
                                            text4 = xmlPullParser.getText();
                                        }
                                    }
                                } else if (name3.equals(com.huawei.openalliance.ad.constant.w.ck) && xmlPullParser.next() == 4) {
                                    text = xmlPullParser.getText();
                                }
                            } else if (name3.equals("stream_url") && xmlPullParser.next() == 4) {
                                text3 = xmlPullParser.getText();
                            }
                        } else if (xmlPullParser.getEventType() == 3 && xmlPullParser.getName().equals(LocalChannelInfo.KEY_CHANNEL)) {
                            if (text == null || text3 == null) {
                                break;
                            }
                            List<String> list = vg.z.f35769a;
                            if ((list instanceof Collection) && list.isEmpty()) {
                                return;
                            }
                            Iterator<T> it = list.iterator();
                            while (it.hasNext()) {
                                if (xc.l.w(text3, (String) it.next(), false)) {
                                    linkedHashMap.clear();
                                    linkedHashMap.put(g.b.f22925e, text);
                                    if (text4 != null && linkedHashMap2.get(text4) != null) {
                                        linkedHashMap.put(g.b.f22927g, linkedHashMap2.get(text4));
                                    }
                                    pc.p<Map<g.b, String>, String, cc.r> pVar = fVar.f23556c;
                                    if (pVar == null) {
                                        break;
                                    }
                                    pVar.invoke(linkedHashMap, text3);
                                    break;
                                }
                            }
                            return;
                        }
                    }
                }
            }
            break;
            bVar.next();
        }
    }
}
