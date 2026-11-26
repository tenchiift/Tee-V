package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.beans.vast.Vast;
import com.huawei.openalliance.ad.ppskit.beans.vast.VastContent;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes3.dex */
public abstract class vs {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f19987a = "BaseVastParser";

    public static class a implements vx.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private XmlPullParser f19990a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private VastContent f19991b;

        public a(XmlPullParser xmlPullParser, VastContent vastContent) {
            this.f19990a = xmlPullParser;
            this.f19991b = vastContent;
        }

        @Override // com.huawei.openalliance.ad.ppskit.vx.a
        public void a() throws XmlPullParserException, IOException {
            VastContent vastContent = this.f19991b;
            if (vastContent == null || this.f19990a == null) {
                return;
            }
            lw.b(vs.f19987a, "read inline, %s", vastContent.b());
            vx.b(this.f19990a, this.f19991b);
        }
    }

    public static class b implements vx.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final XmlPullParser f19992a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final VastContent f19993b;

        public b(XmlPullParser xmlPullParser, VastContent vastContent) {
            this.f19992a = xmlPullParser;
            this.f19993b = vastContent;
        }

        @Override // com.huawei.openalliance.ad.ppskit.vx.a
        public void a() throws XmlPullParserException, IOException {
            VastContent vastContent = this.f19993b;
            if (vastContent == null || this.f19992a == null) {
                return;
            }
            lw.b(vs.f19987a, "read warpper, %s.", vastContent.b());
            vx.a(this.f19992a, this.f19993b);
        }
    }

    public static Vast b(final XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        HashMap map = new HashMap();
        final ArrayList arrayList = new ArrayList();
        map.put(com.huawei.openalliance.ad.ppskit.constant.fw.f15057b, new vx.a() { // from class: com.huawei.openalliance.ad.ppskit.vs.1
            @Override // com.huawei.openalliance.ad.ppskit.vx.a
            public void a() {
                arrayList.add(vs.c(xmlPullParser));
            }
        });
        vx.a(xmlPullParser, map, (List<String>) Collections.EMPTY_LIST);
        return new Vast(arrayList);
    }

    public static VastContent c(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        String str = com.huawei.openalliance.ad.ppskit.constant.fw.H;
        xmlPullParser.require(2, str, com.huawei.openalliance.ad.ppskit.constant.fw.f15057b);
        VastContent vastContent = new VastContent();
        vastContent.b(xmlPullParser.getAttributeValue(str, "id"));
        vy.b().a(xmlPullParser, vastContent);
        HashMap map = new HashMap();
        map.put(com.huawei.openalliance.ad.ppskit.constant.fw.f15058c, new a(xmlPullParser, vastContent));
        map.put(com.huawei.openalliance.ad.ppskit.constant.fw.f15059d, new b(xmlPullParser, vastContent));
        try {
            vx.a(xmlPullParser, map, (List<String>) Collections.EMPTY_LIST);
            return vastContent;
        } catch (Throwable th2) {
            lw.c(f19987a, "attribute format error: %s", th2.getClass().getSimpleName());
            return vastContent;
        }
    }

    public abstract List<VastContent> a(XmlPullParser xmlPullParser);

    public abstract void a(XmlPullParser xmlPullParser, VastContent vastContent);
}
