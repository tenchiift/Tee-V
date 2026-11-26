package com.huawei.openalliance.ad.ppskit;

import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.vast.NonLinear;
import com.huawei.openalliance.ad.ppskit.beans.vast.NonLinearAds;
import com.huawei.openalliance.ad.ppskit.beans.vast.Tracking;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes3.dex */
public abstract class vr {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f19976a = "BaseNonLinearParser";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final List<String> f19977b = Arrays.asList(com.huawei.openalliance.ad.ppskit.constant.fw.f15074t, com.huawei.openalliance.ad.ppskit.constant.fw.u, com.huawei.openalliance.ad.ppskit.constant.fw.f15075v, com.huawei.openalliance.ad.ppskit.constant.fw.B);

    /* JADX INFO: Access modifiers changed from: private */
    public NonLinear a(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        if (xmlPullParser == null) {
            return null;
        }
        String str = com.huawei.openalliance.ad.ppskit.constant.fw.H;
        xmlPullParser.require(2, str, com.huawei.openalliance.ad.ppskit.constant.fw.f15073s);
        lw.b(f19976a, "readNonLinear");
        NonLinear nonLinear = new NonLinear();
        nonLinear.a(xmlPullParser.getAttributeValue(str, "id"));
        String attributeValue = xmlPullParser.getAttributeValue(str, "height");
        String attributeValue2 = xmlPullParser.getAttributeValue(str, "width");
        if (TextUtils.isEmpty(attributeValue2) || TextUtils.isEmpty(attributeValue)) {
            lw.c(f19976a, "missing required attribute.");
            return null;
        }
        nonLinear.a(de.f(attributeValue).intValue());
        nonLinear.b(de.f(attributeValue2).intValue());
        HashMap map = new HashMap();
        a(map, nonLinear, xmlPullParser);
        ArrayList arrayList = new ArrayList();
        a(xmlPullParser, arrayList, map);
        vx.a(xmlPullParser, map, (List<String>) Collections.EMPTY_LIST);
        nonLinear.b(arrayList);
        if (lw.a()) {
            lw.a(f19976a, "readNonlinear finish, nonLinear: %s", bq.b(nonLinear));
        }
        return nonLinear;
    }

    private void a(Map<String, vx.a> map, NonLinear nonLinear, XmlPullParser xmlPullParser) {
        if (map == null) {
            return;
        }
        for (String str : f19977b) {
            map.put(str, new wd(str, nonLinear, xmlPullParser));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Map<String, List<Tracking>> b(final XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        if (xmlPullParser == null) {
            return null;
        }
        lw.b(f19976a, "start read tracking events");
        xmlPullParser.require(2, com.huawei.openalliance.ad.ppskit.constant.fw.H, com.huawei.openalliance.ad.ppskit.constant.fw.f15070p);
        final HashMap map = new HashMap();
        HashMap map2 = new HashMap();
        map2.put(com.huawei.openalliance.ad.ppskit.constant.fw.f15071q, new vx.a() { // from class: com.huawei.openalliance.ad.ppskit.vr.3
            @Override // com.huawei.openalliance.ad.ppskit.vx.a
            public void a() throws XmlPullParserException, IOException {
                String attributeValue = xmlPullParser.getAttributeValue(com.huawei.openalliance.ad.ppskit.constant.fw.H, com.huawei.openalliance.ad.ppskit.constant.fv.j);
                String strA = vx.a(xmlPullParser);
                if (vr.this.a().contains(attributeValue)) {
                    if (map.get(attributeValue) == null) {
                        map.put(attributeValue, new ArrayList());
                    }
                    ((List) map.get(attributeValue)).add(new Tracking(strA, attributeValue));
                }
            }
        });
        vx.a(xmlPullParser, map2, (List<String>) Collections.EMPTY_LIST);
        if (lw.a()) {
            lw.a(f19976a, "read tracking events finish, trackingEvents: %s", map);
        }
        return map;
    }

    public abstract Set<String> a();

    public void a(final NonLinearAds nonLinearAds, final XmlPullParser xmlPullParser) {
        if (nonLinearAds == null || xmlPullParser == null) {
            return;
        }
        lw.b(f19976a, "read nonlinearAds start");
        final ArrayList arrayList = new ArrayList();
        HashMap map = new HashMap();
        map.put(com.huawei.openalliance.ad.ppskit.constant.fw.f15073s, new vx.a() { // from class: com.huawei.openalliance.ad.ppskit.vr.1
            @Override // com.huawei.openalliance.ad.ppskit.vx.a
            public void a() {
                arrayList.add(vr.this.a(xmlPullParser));
            }
        });
        map.put(com.huawei.openalliance.ad.ppskit.constant.fw.f15070p, new vx.a() { // from class: com.huawei.openalliance.ad.ppskit.vr.2
            @Override // com.huawei.openalliance.ad.ppskit.vx.a
            public void a() {
                nonLinearAds.a(vr.this.b(xmlPullParser));
            }
        });
        vx.a(xmlPullParser, map, (List<String>) Collections.singletonList(com.huawei.openalliance.ad.ppskit.constant.fw.f15073s));
        lw.a(f19976a, "nonLinearAds setNonLinears: %s", bq.b(arrayList));
        nonLinearAds.a(arrayList);
    }

    public abstract void a(XmlPullParser xmlPullParser, List<Tracking> list, Map<String, vx.a> map);
}
