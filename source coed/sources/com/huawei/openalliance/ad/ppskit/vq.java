package com.huawei.openalliance.ad.ppskit;

import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.vast.ClickThrough;
import com.huawei.openalliance.ad.ppskit.beans.vast.LinearCreative;
import com.huawei.openalliance.ad.ppskit.beans.vast.Tracking;
import com.huawei.openalliance.ad.ppskit.beans.vast.VastContent;
import com.huawei.openalliance.ad.ppskit.beans.vast.VastMediaFile;
import com.huawei.openalliance.ad.ppskit.beans.vast.VideoClicks;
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
public abstract class vq {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f19959a = "BaseLinearParser";

    public static class a implements vx.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final LinearCreative f19960a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final XmlPullParser f19961b;

        public a(LinearCreative linearCreative, XmlPullParser xmlPullParser) {
            this.f19960a = linearCreative;
            this.f19961b = xmlPullParser;
        }

        @Override // com.huawei.openalliance.ad.ppskit.vx.a
        public void a() {
            LinearCreative linearCreative = this.f19960a;
            if (linearCreative != null) {
                linearCreative.a(de.c(vx.a(vx.a(this.f19961b)), 0));
            }
        }
    }

    public static class b implements vx.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final List<VastMediaFile> f19962a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final XmlPullParser f19963b;

        public b(List<VastMediaFile> list, XmlPullParser xmlPullParser) {
            this.f19962a = list;
            this.f19963b = xmlPullParser;
        }

        private VastMediaFile a(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
            if (xmlPullParser == null) {
                return null;
            }
            lw.a(vq.f19959a, "start read media file");
            String str = com.huawei.openalliance.ad.ppskit.constant.fw.H;
            xmlPullParser.require(2, str, com.huawei.openalliance.ad.ppskit.constant.fw.f15069o);
            VastMediaFile vastMediaFile = new VastMediaFile();
            vastMediaFile.b(xmlPullParser.getAttributeValue(str, com.huawei.openalliance.ad.ppskit.constant.fv.f15037f));
            String attributeValue = xmlPullParser.getAttributeValue(str, "height");
            String attributeValue2 = xmlPullParser.getAttributeValue(str, "width");
            if (TextUtils.isEmpty(attributeValue) || TextUtils.isEmpty(attributeValue2)) {
                lw.b(vq.f19959a, "media file missing required attribute");
                return null;
            }
            int iC = de.c(attributeValue, 0);
            int iC2 = de.c(attributeValue2, 0);
            if (iC == 0 || iC2 == 0) {
                lw.a(vq.f19959a, "media file height or width is invalid.");
                return null;
            }
            vastMediaFile.b(iC);
            vastMediaFile.a(iC2);
            vastMediaFile.a(xmlPullParser.getAttributeValue(str, "id"));
            vastMediaFile.c(vx.a(xmlPullParser, "type"));
            String strA = vx.a(xmlPullParser);
            if (TextUtils.isEmpty(strA) || strA.trim().isEmpty()) {
                lw.d(vq.f19959a, "media file url not be empty");
                return null;
            }
            vastMediaFile.d(strA);
            return vastMediaFile;
        }

        @Override // com.huawei.openalliance.ad.ppskit.vx.a
        public void a() {
            List<VastMediaFile> list = this.f19962a;
            if (list != null) {
                list.add(a(this.f19963b));
            }
        }
    }

    public static class c implements vx.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final LinearCreative f19964a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final XmlPullParser f19965b;

        public static class a implements vx.a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            private final XmlPullParser f19966a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            private final Map<String, List<Tracking>> f19967b;

            public a(XmlPullParser xmlPullParser, Map<String, List<Tracking>> map) {
                this.f19966a = xmlPullParser;
                this.f19967b = map;
            }

            @Override // com.huawei.openalliance.ad.ppskit.vx.a
            public void a() throws XmlPullParserException, IOException {
                XmlPullParser xmlPullParser = this.f19966a;
                if (xmlPullParser == null || this.f19967b == null) {
                    return;
                }
                String attributeValue = xmlPullParser.getAttributeValue(com.huawei.openalliance.ad.ppskit.constant.fw.H, com.huawei.openalliance.ad.ppskit.constant.fv.j);
                String strA = vx.a(this.f19966a);
                if (vy.d().a().contains(attributeValue)) {
                    if (this.f19967b.get(attributeValue) == null) {
                        this.f19967b.put(attributeValue, new ArrayList());
                    }
                    this.f19967b.get(attributeValue).add(new Tracking(strA, attributeValue));
                }
            }
        }

        public c(LinearCreative linearCreative, XmlPullParser xmlPullParser) {
            this.f19964a = linearCreative;
            this.f19965b = xmlPullParser;
        }

        private Map<String, List<Tracking>> a(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
            if (xmlPullParser == null) {
                return null;
            }
            lw.a(vq.f19959a, "start read tracking events");
            xmlPullParser.require(2, com.huawei.openalliance.ad.ppskit.constant.fw.H, com.huawei.openalliance.ad.ppskit.constant.fw.f15070p);
            HashMap map = new HashMap();
            HashMap map2 = new HashMap();
            map2.put(com.huawei.openalliance.ad.ppskit.constant.fw.f15071q, new a(xmlPullParser, map));
            vx.a(xmlPullParser, map2, (List<String>) Collections.EMPTY_LIST);
            lw.a(vq.f19959a, "read tracking events finish, tracking events: %s", map);
            return map;
        }

        @Override // com.huawei.openalliance.ad.ppskit.vx.a
        public void a() {
            LinearCreative linearCreative = this.f19964a;
            if (linearCreative != null) {
                linearCreative.a(a(this.f19965b));
            }
        }
    }

    public static class d implements vx.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final XmlPullParser f19968a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final LinearCreative f19969b;

        public d(LinearCreative linearCreative, XmlPullParser xmlPullParser) {
            this.f19968a = xmlPullParser;
            this.f19969b = linearCreative;
        }

        @Override // com.huawei.openalliance.ad.ppskit.vx.a
        public void a() throws XmlPullParserException, IOException {
            XmlPullParser xmlPullParser = this.f19968a;
            if (xmlPullParser == null || this.f19969b == null) {
                return;
            }
            xmlPullParser.require(2, com.huawei.openalliance.ad.ppskit.constant.fw.H, com.huawei.openalliance.ad.ppskit.constant.fw.f15068n);
            ArrayList arrayList = new ArrayList();
            HashMap map = new HashMap();
            map.put(com.huawei.openalliance.ad.ppskit.constant.fw.f15069o, new b(arrayList, this.f19968a));
            vx.a(this.f19968a, map, (List<String>) Collections.singletonList(com.huawei.openalliance.ad.ppskit.constant.fw.f15069o));
            this.f19969b.a(arrayList);
        }
    }

    public static class e implements vx.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final VideoClicks f19970a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final XmlPullParser f19971b;

        public e(VideoClicks videoClicks, XmlPullParser xmlPullParser) {
            this.f19970a = videoClicks;
            this.f19971b = xmlPullParser;
        }

        private ClickThrough a(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
            if (xmlPullParser == null) {
                return null;
            }
            lw.a(vq.f19959a, "start read click through");
            String str = com.huawei.openalliance.ad.ppskit.constant.fw.H;
            xmlPullParser.require(2, str, com.huawei.openalliance.ad.ppskit.constant.fw.f15079z);
            ClickThrough clickThrough = new ClickThrough();
            clickThrough.a(xmlPullParser.getAttributeValue(str, "id"));
            clickThrough.b(vx.a(xmlPullParser));
            lw.a(vq.f19959a, "finish read click trough: %s", clickThrough);
            return clickThrough;
        }

        @Override // com.huawei.openalliance.ad.ppskit.vx.a
        public void a() {
            VideoClicks videoClicks = this.f19970a;
            if (videoClicks != null) {
                videoClicks.a(a(this.f19971b));
            }
        }
    }

    public static class f implements vx.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final LinearCreative f19972a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final XmlPullParser f19973b;

        public static class a implements vx.a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            private final XmlPullParser f19974a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            private final List<Tracking> f19975b;

            public a(XmlPullParser xmlPullParser, List<Tracking> list) {
                this.f19974a = xmlPullParser;
                this.f19975b = list;
            }

            @Override // com.huawei.openalliance.ad.ppskit.vx.a
            public void a() throws XmlPullParserException, IOException {
                XmlPullParser xmlPullParser = this.f19974a;
                if (xmlPullParser == null || this.f19975b == null) {
                    return;
                }
                String attributeValue = xmlPullParser.getAttributeValue(com.huawei.openalliance.ad.ppskit.constant.fw.H, "id");
                this.f19975b.add(new Tracking(vx.a(this.f19974a), attributeValue));
            }
        }

        public f(LinearCreative linearCreative, XmlPullParser xmlPullParser) {
            this.f19972a = linearCreative;
            this.f19973b = xmlPullParser;
        }

        private VideoClicks a(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
            if (xmlPullParser == null) {
                return null;
            }
            lw.a(vq.f19959a, "start read video clicks");
            xmlPullParser.require(2, com.huawei.openalliance.ad.ppskit.constant.fw.H, com.huawei.openalliance.ad.ppskit.constant.fw.f15078y);
            VideoClicks videoClicks = new VideoClicks();
            ArrayList arrayList = new ArrayList();
            HashMap map = new HashMap();
            map.put(com.huawei.openalliance.ad.ppskit.constant.fw.f15079z, new e(videoClicks, xmlPullParser));
            map.put("ClickTracking", new a(xmlPullParser, arrayList));
            vx.a(xmlPullParser, map, (List<String>) Collections.EMPTY_LIST);
            videoClicks.b(arrayList);
            lw.a(vq.f19959a, "finish read video clicks, video clicks: %s", videoClicks);
            return videoClicks;
        }

        @Override // com.huawei.openalliance.ad.ppskit.vx.a
        public void a() {
            LinearCreative linearCreative = this.f19972a;
            if (linearCreative != null) {
                linearCreative.a(a(this.f19973b));
            }
        }
    }

    private void b(LinearCreative linearCreative, XmlPullParser xmlPullParser, Map<String, vx.a> map) {
        if (map == null) {
            return;
        }
        map.put(com.huawei.openalliance.ad.ppskit.constant.fw.f15067m, new a(linearCreative, xmlPullParser));
        map.put(com.huawei.openalliance.ad.ppskit.constant.fw.f15068n, new d(linearCreative, xmlPullParser));
        map.put(com.huawei.openalliance.ad.ppskit.constant.fw.f15078y, new f(linearCreative, xmlPullParser));
        map.put(com.huawei.openalliance.ad.ppskit.constant.fw.f15070p, new c(linearCreative, xmlPullParser));
        a(linearCreative, xmlPullParser, map);
    }

    public abstract Set<String> a();

    public void a(LinearCreative linearCreative, XmlPullParser xmlPullParser, VastContent vastContent) {
        if (linearCreative == null || xmlPullParser == null || vastContent == null) {
            return;
        }
        lw.a(f19959a, "start read linear creative");
        xmlPullParser.require(2, com.huawei.openalliance.ad.ppskit.constant.fw.H, com.huawei.openalliance.ad.ppskit.constant.fw.f15066l);
        HashMap map = new HashMap();
        b(linearCreative, xmlPullParser, map);
        vx.a(xmlPullParser, map, (List<String>) (vastContent.j().booleanValue() ? Collections.EMPTY_LIST : Arrays.asList(com.huawei.openalliance.ad.ppskit.constant.fw.f15067m, com.huawei.openalliance.ad.ppskit.constant.fw.f15068n)));
        lw.a(f19959a, "read linear creative finish");
    }

    public abstract void a(LinearCreative linearCreative, XmlPullParser xmlPullParser, Map<String, vx.a> map);
}
