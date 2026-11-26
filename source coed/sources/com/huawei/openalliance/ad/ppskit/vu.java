package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.beans.vast.LinearCreative;
import com.huawei.openalliance.ad.ppskit.beans.vast.VastIcon;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes3.dex */
public class vu extends vq {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f19995a = "Linear30Parser";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Set<String> f19996b = new HashSet(Arrays.asList(com.huawei.openalliance.ad.ppskit.constant.fv.f15048r, "start", "firstQuartile", "midpoint", "thirdQuartile", "complete", "mute", "unmute", com.huawei.openalliance.ad.ppskit.constant.fv.f15055z, "resume", com.huawei.openalliance.ad.ppskit.constant.fv.D, "skip", com.huawei.openalliance.ad.ppskit.constant.fv.f15046p));

    public static class a implements vx.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final LinearCreative f19997a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final XmlPullParser f19998b;

        public a(LinearCreative linearCreative, XmlPullParser xmlPullParser) {
            this.f19997a = linearCreative;
            this.f19998b = xmlPullParser;
        }

        private List<VastIcon> a(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
            if (xmlPullParser == null) {
                return null;
            }
            lw.a(vu.f19995a, "start read icons");
            xmlPullParser.require(2, com.huawei.openalliance.ad.ppskit.constant.fw.H, com.huawei.openalliance.ad.ppskit.constant.fw.f15077x);
            ArrayList arrayList = new ArrayList();
            HashMap map = new HashMap();
            map.put(com.huawei.openalliance.ad.ppskit.constant.fw.f15076w, new b(arrayList, xmlPullParser));
            vx.a(xmlPullParser, map, (List<String>) Collections.EMPTY_LIST);
            lw.a(vu.f19995a, "read icons finish");
            return arrayList;
        }

        @Override // com.huawei.openalliance.ad.ppskit.vx.a
        public void a() {
            LinearCreative linearCreative = this.f19997a;
            if (linearCreative != null) {
                linearCreative.b(a(this.f19998b));
            }
        }
    }

    public static class b implements vx.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final List<VastIcon> f19999a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final XmlPullParser f20000b;

        public static class a implements vx.a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            private final VastIcon f20001a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            private final XmlPullParser f20002b;

            public a(VastIcon vastIcon, XmlPullParser xmlPullParser) {
                this.f20001a = vastIcon;
                this.f20002b = xmlPullParser;
            }

            @Override // com.huawei.openalliance.ad.ppskit.vx.a
            public void a() {
                VastIcon vastIcon = this.f20001a;
                if (vastIcon != null) {
                    vastIcon.e(vx.a(this.f20002b));
                }
            }
        }

        /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.vu$b$b, reason: collision with other inner class name */
        public static class C0176b implements vx.a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            private final VastIcon f20003a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            private final XmlPullParser f20004b;

            public C0176b(VastIcon vastIcon, XmlPullParser xmlPullParser) {
                this.f20003a = vastIcon;
                this.f20004b = xmlPullParser;
            }

            @Override // com.huawei.openalliance.ad.ppskit.vx.a
            public void a() {
                VastIcon vastIcon = this.f20003a;
                if (vastIcon != null) {
                    vastIcon.d(vx.a(this.f20004b));
                }
            }
        }

        public static class c implements vx.a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            private final VastIcon f20005a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            private final XmlPullParser f20006b;

            public c(VastIcon vastIcon, XmlPullParser xmlPullParser) {
                this.f20005a = vastIcon;
                this.f20006b = xmlPullParser;
            }

            @Override // com.huawei.openalliance.ad.ppskit.vx.a
            public void a() {
                VastIcon vastIcon = this.f20005a;
                if (vastIcon != null) {
                    vastIcon.a(vx.b(this.f20006b));
                }
            }
        }

        public b(List<VastIcon> list, XmlPullParser xmlPullParser) {
            this.f19999a = list;
            this.f20000b = xmlPullParser;
        }

        private VastIcon a(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
            if (xmlPullParser == null) {
                return null;
            }
            lw.a(vu.f19995a, "start read icon");
            String str = com.huawei.openalliance.ad.ppskit.constant.fw.H;
            xmlPullParser.require(2, str, com.huawei.openalliance.ad.ppskit.constant.fw.f15076w);
            VastIcon vastIcon = new VastIcon();
            String attributeValue = xmlPullParser.getAttributeValue(str, com.huawei.openalliance.ad.ppskit.constant.fv.f15042l);
            if (attributeValue != null) {
                vastIcon.a(attributeValue);
            }
            String attributeValue2 = xmlPullParser.getAttributeValue(str, "width");
            String attributeValue3 = xmlPullParser.getAttributeValue(str, "height");
            if (attributeValue2 == null || attributeValue3 == null) {
                lw.c(vu.f19995a, "icon width or height is missing.");
                return null;
            }
            vastIcon.b(Integer.parseInt(attributeValue2));
            vastIcon.a(Integer.parseInt(attributeValue3));
            vastIcon.b(vx.a(xmlPullParser, com.huawei.openalliance.ad.ppskit.constant.fv.f15043m));
            vastIcon.c(vx.a(xmlPullParser, com.huawei.openalliance.ad.ppskit.constant.fv.f15044n));
            HashMap map = new HashMap();
            map.put(com.huawei.openalliance.ad.ppskit.constant.fw.u, new c(vastIcon, xmlPullParser));
            map.put(com.huawei.openalliance.ad.ppskit.constant.fw.f15074t, new C0176b(vastIcon, xmlPullParser));
            map.put(com.huawei.openalliance.ad.ppskit.constant.fw.f15075v, new a(vastIcon, xmlPullParser));
            vx.a(xmlPullParser, map, (List<String>) Collections.EMPTY_LIST);
            lw.a(vu.f19995a, "read icon finish, icon: %s", vastIcon);
            return vastIcon;
        }

        @Override // com.huawei.openalliance.ad.ppskit.vx.a
        public void a() {
            List<VastIcon> list = this.f19999a;
            if (list != null) {
                list.add(a(this.f20000b));
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.vq
    public Set<String> a() {
        return this.f19996b;
    }

    @Override // com.huawei.openalliance.ad.ppskit.vq
    public void a(LinearCreative linearCreative, XmlPullParser xmlPullParser, Map<String, vx.a> map) {
        if (map != null) {
            map.put(com.huawei.openalliance.ad.ppskit.constant.fw.f15077x, new a(linearCreative, xmlPullParser));
        }
    }
}
