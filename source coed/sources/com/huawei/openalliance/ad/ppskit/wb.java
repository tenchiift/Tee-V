package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.beans.vast.Creative;
import com.huawei.openalliance.ad.ppskit.beans.vast.LinearCreative;
import com.huawei.openalliance.ad.ppskit.beans.vast.NonLinearAds;
import com.huawei.openalliance.ad.ppskit.beans.vast.VastContent;
import java.io.IOException;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes3.dex */
public class wb implements vx.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20021a = "CreativeTagHandle";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private VastContent f20022b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private XmlPullParser f20023c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private List<Creative> f20024d;

    public static class a implements vx.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final XmlPullParser f20025a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final Creative f20026b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final VastContent f20027c;

        public a(XmlPullParser xmlPullParser, VastContent vastContent, Creative creative) {
            this.f20025a = xmlPullParser;
            this.f20027c = vastContent;
            this.f20026b = creative;
        }

        @Override // com.huawei.openalliance.ad.ppskit.vx.a
        public void a() {
            if (this.f20026b == null) {
                return;
            }
            LinearCreative linearCreative = new LinearCreative();
            vy.d().a(linearCreative, this.f20025a, this.f20027c);
            this.f20026b.a(linearCreative);
        }
    }

    public static class b implements vx.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final XmlPullParser f20028a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final Creative f20029b;

        public b(XmlPullParser xmlPullParser, Creative creative) {
            this.f20028a = xmlPullParser;
            this.f20029b = creative;
        }

        @Override // com.huawei.openalliance.ad.ppskit.vx.a
        public void a() {
            if (this.f20029b == null) {
                return;
            }
            NonLinearAds nonLinearAds = new NonLinearAds();
            vy.c().a(nonLinearAds, this.f20028a);
            this.f20029b.a(nonLinearAds);
        }
    }

    public wb(VastContent vastContent, XmlPullParser xmlPullParser, List<Creative> list) {
        this.f20022b = vastContent;
        this.f20023c = xmlPullParser;
        this.f20024d = list;
    }

    private Creative a(XmlPullParser xmlPullParser, VastContent vastContent) throws XmlPullParserException, IOException {
        if (xmlPullParser == null || vastContent == null) {
            return null;
        }
        lw.a(f20021a, "start read creative, ad id: %s", vastContent.b());
        String str = com.huawei.openalliance.ad.ppskit.constant.fw.H;
        xmlPullParser.require(2, str, com.huawei.openalliance.ad.ppskit.constant.fw.f15065k);
        String attributeValue = xmlPullParser.getAttributeValue(str, com.huawei.openalliance.ad.ppskit.constant.fv.f15035d);
        String attributeValue2 = xmlPullParser.getAttributeValue(str, "id");
        if (attributeValue2 == null) {
            attributeValue2 = com.huawei.openalliance.ad.ppskit.utils.cq.b(8);
        }
        String attributeValue3 = xmlPullParser.getAttributeValue(str, com.huawei.openalliance.ad.ppskit.constant.fv.f15033b);
        Creative creative = new Creative(attributeValue2, attributeValue3 != null ? Integer.valueOf(attributeValue3) : null, attributeValue);
        HashMap map = new HashMap();
        map.put(com.huawei.openalliance.ad.ppskit.constant.fw.f15066l, new a(xmlPullParser, vastContent, creative));
        map.put(com.huawei.openalliance.ad.ppskit.constant.fw.f15072r, new b(xmlPullParser, creative));
        vx.a(xmlPullParser, map, (List<String>) Arrays.asList(com.huawei.openalliance.ad.ppskit.constant.fw.f15066l, com.huawei.openalliance.ad.ppskit.constant.fw.f15072r));
        return creative;
    }

    @Override // com.huawei.openalliance.ad.ppskit.vx.a
    public void a() {
        List<Creative> list = this.f20024d;
        if (list != null) {
            list.add(a(this.f20023c, this.f20022b));
        }
    }
}
