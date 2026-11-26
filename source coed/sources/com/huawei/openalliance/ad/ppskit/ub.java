package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import android.util.Xml;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ImageInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MediaFile;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Monitor;
import com.huawei.openalliance.ad.ppskit.beans.metadata.VideoInfo;
import com.huawei.openalliance.ad.ppskit.beans.vast.ClickThrough;
import com.huawei.openalliance.ad.ppskit.beans.vast.Creative;
import com.huawei.openalliance.ad.ppskit.beans.vast.Impression;
import com.huawei.openalliance.ad.ppskit.beans.vast.LinearCreative;
import com.huawei.openalliance.ad.ppskit.beans.vast.NonLinear;
import com.huawei.openalliance.ad.ppskit.beans.vast.NonLinearAds;
import com.huawei.openalliance.ad.ppskit.beans.vast.StaticResource;
import com.huawei.openalliance.ad.ppskit.beans.vast.Tracking;
import com.huawei.openalliance.ad.ppskit.beans.vast.VastContent;
import com.huawei.openalliance.ad.ppskit.beans.vast.VastIcon;
import com.huawei.openalliance.ad.ppskit.beans.vast.VastMediaFile;
import com.huawei.openalliance.ad.ppskit.beans.vast.VideoClicks;
import com.huawei.openalliance.ad.ppskit.constant.bj;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.EncryptionField;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.bv;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes3.dex */
public class ub {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18013a = "VastAdapter";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static Map<String, String> f18014b;

    static {
        HashMap map = new HashMap();
        f18014b = map;
        map.put("mute", bj.U);
        f18014b.put("complete", bj.ao);
        f18014b.put("start", bj.an);
        f18014b.put("unmute", bj.T);
        f18014b.put("skip", bj.f14415i);
        f18014b.put("firstQuartile", bj.ak);
        f18014b.put("midpoint", bj.al);
        f18014b.put("thirdQuartile", bj.am);
    }

    private static ImageInfo a(StaticResource staticResource) {
        if (staticResource == null || TextUtils.isEmpty(staticResource.b())) {
            return null;
        }
        ImageInfo imageInfo = new ImageInfo();
        imageInfo.c(staticResource.b());
        imageInfo.b("image/gif".equalsIgnoreCase(staticResource.a()) ? "gif" : "img");
        imageInfo.d(1);
        return imageInfo;
    }

    private static Monitor a(List<Tracking> list, String str) {
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(list) || str == null) {
            return null;
        }
        Monitor monitor = new Monitor();
        monitor.a(str);
        ArrayList arrayList = new ArrayList();
        Iterator<Tracking> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().a());
        }
        monitor.a(arrayList);
        return monitor;
    }

    private static VideoInfo a(VastMediaFile vastMediaFile, MetaData metaData) {
        if (vastMediaFile == null) {
            return null;
        }
        VideoInfo videoInfo = metaData.b() == null ? new VideoInfo() : metaData.b();
        videoInfo.a(vastMediaFile.f());
        if (vastMediaFile.e() != 0) {
            videoInfo.a(Float.valueOf(vastMediaFile.d() / vastMediaFile.e()));
        }
        videoInfo.e(1);
        videoInfo.b(0);
        return videoInfo;
    }

    public static VastContent a(MetaData metaData, int i10, int i11) {
        if (metaData == null) {
            return null;
        }
        String strH = metaData.H();
        if (TextUtils.isEmpty(strH)) {
            return null;
        }
        if (lw.a()) {
            lw.a(f18013a, "parse vastInfo.");
        }
        try {
            XmlPullParser xmlPullParserA = a(new ByteArrayInputStream(strH.getBytes("UTF-8")));
            vy.a(a(xmlPullParserA));
            List<VastContent> listA = vy.b().a(xmlPullParserA);
            if (com.huawei.openalliance.ad.ppskit.utils.br.a(listA)) {
                lw.b(f18013a, "parse vast info but vast content is empty");
                return null;
            }
            if (listA.size() > 1) {
                lw.b(f18013a, "multi vast content, skip parse vastInfo.");
                return null;
            }
            VastContent vastContent = listA.get(0);
            List<Creative> listH = vastContent.h();
            if (com.huawei.openalliance.ad.ppskit.utils.br.a(listH)) {
                lw.b(f18013a, "vast creatives empty, skip parse vastInfo.");
                return null;
            }
            if (listH.size() > 1) {
                lw.b(f18013a, "multi vast creative, skip parse vastInfo.");
                return null;
            }
            Creative creative = listH.get(0);
            if (creative == null) {
                lw.b(f18013a, "creative null, skip parse vastInfo.");
                return null;
            }
            LinearCreative linearCreativeD = creative.d();
            NonLinearAds nonLinearAdsE = creative.e();
            if (a(i10, i11, linearCreativeD)) {
                if (linearCreativeD != null && nonLinearAdsE != null) {
                    if (!a(linearCreativeD, nonLinearAdsE)) {
                        lw.b(f18013a, "check ads with linear and nonlinear failed, skip parse vastInfo.");
                        return null;
                    }
                }
                lw.b(f18013a, "need both linear and nonlinear ad, skip parse vastInfo.");
                return null;
            }
            if (!a(linearCreativeD)) {
                lw.b(f18013a, "not valid linear creative, skip parse vastInfo.");
                return null;
            }
            return vastContent;
        } catch (Throwable th2) {
            lw.c(f18013a, "parseVastInfo error: %s", th2.getClass().getSimpleName());
            return null;
        }
    }

    private static VastMediaFile a(List<VastMediaFile> list) {
        VastMediaFile next;
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(list)) {
            return null;
        }
        Iterator<VastMediaFile> it = list.iterator();
        while (true) {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
            if (next != null && "video/mp4".equalsIgnoreCase(next.c())) {
                break;
            }
        }
        if (next != null && !TextUtils.isEmpty(next.f()) && next.e() != 0 && next.d() != 0) {
            return next;
        }
        lw.b(f18013a, "vast mediaFile missing required attribute.");
        return null;
    }

    private static com.huawei.openalliance.ad.ppskit.constant.fy a(XmlPullParser xmlPullParser) {
        String attributeValue = xmlPullParser.getAttributeValue(com.huawei.openalliance.ad.ppskit.constant.fw.H, "version");
        if (de.a(attributeValue)) {
            lw.d(f18013a, "Required version attribute in VAST tag");
        }
        return com.huawei.openalliance.ad.ppskit.constant.fy.a(attributeValue);
    }

    public static List<Monitor> a(VastContent vastContent) {
        ArrayList arrayList = null;
        if (vastContent == null) {
            return null;
        }
        List<Creative> listH = vastContent.h();
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listH) && listH.size() <= 1) {
            Creative creative = listH.get(0);
            if (creative == null) {
                return null;
            }
            arrayList = new ArrayList();
            List<Impression> listG = vastContent.g();
            if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listG)) {
                Monitor monitor = new Monitor();
                monitor.a("imp");
                ArrayList arrayList2 = new ArrayList();
                Iterator<Impression> it = listG.iterator();
                while (it.hasNext()) {
                    arrayList2.add(it.next().b());
                }
                monitor.a(arrayList2);
                arrayList.add(monitor);
            }
            if (creative.d() != null && creative.d().e() != null) {
                List<Tracking> listB = creative.d().e().b();
                if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listB)) {
                    arrayList.add(a(listB, "click"));
                }
            }
            HashMap map = new HashMap();
            if (creative.d() != null && !bv.a(creative.d().c())) {
                map.putAll(creative.d().c());
            }
            if (creative.e() != null && !bv.a(creative.e().b())) {
                map.putAll(creative.e().b());
            }
            if (!bv.a(map)) {
                for (Map.Entry<String, String> entry : f18014b.entrySet()) {
                    a(arrayList, map, entry.getKey(), entry.getValue());
                }
            }
        }
        return arrayList;
    }

    private static List<Monitor> a(List<Monitor> list, List<Monitor> list2) {
        HashMap map = new HashMap();
        a(map, list);
        a(map, list2);
        return bv.a(map) ? Collections.EMPTY_LIST : new ArrayList(map.values());
    }

    private static XmlPullParser a(InputStream inputStream) throws XmlPullParserException, IOException {
        XmlPullParser xmlPullParserNewPullParser = Xml.newPullParser();
        xmlPullParserNewPullParser.setFeature("http://xmlpull.org/v1/doc/features.html#process-namespaces", false);
        xmlPullParserNewPullParser.setInput(inputStream, "utf-8");
        xmlPullParserNewPullParser.nextTag();
        xmlPullParserNewPullParser.require(2, com.huawei.openalliance.ad.ppskit.constant.fw.H, com.huawei.openalliance.ad.ppskit.constant.fw.f15056a);
        return xmlPullParserNewPullParser;
    }

    private static void a(MetaData metaData, int i10, LinearCreative linearCreative) {
        VideoInfo videoInfoA;
        MediaFile mediaFileB;
        VastMediaFile vastMediaFileA = a(linearCreative.b());
        if (vastMediaFileA != null && 60 == i10 && (mediaFileB = b(vastMediaFileA, metaData)) != null) {
            metaData.a(mediaFileB);
            if (linearCreative.a() > 0) {
                metaData.b(linearCreative.a());
            }
        }
        if (vastMediaFileA != null && 60 != i10 && (videoInfoA = a(vastMediaFileA, metaData)) != null) {
            metaData.a(videoInfoA);
            if (linearCreative.a() > 0) {
                videoInfoA.a(linearCreative.a());
                metaData.b(linearCreative.a());
            }
        }
        String strC = c(linearCreative);
        if (!TextUtils.isEmpty(strC)) {
            metaData.d(strC);
        }
        List<ImageInfo> listB = b(linearCreative);
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listB)) {
            return;
        }
        metaData.a(listB);
    }

    private static void a(MetaData metaData, NonLinearAds nonLinearAds) {
        List<ImageInfo> listC = c(nonLinearAds);
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listC)) {
            Iterator<ImageInfo> it = listC.iterator();
            while (it.hasNext()) {
                it.next().d(1);
            }
            metaData.b(listC);
        }
        String strB = b(nonLinearAds);
        if (TextUtils.isEmpty(strB)) {
            return;
        }
        metaData.d(strB);
    }

    public static void a(MetaData metaData, VastContent vastContent, int i10) {
        a(metaData, vastContent, i10, true);
    }

    public static void a(MetaData metaData, VastContent vastContent, int i10, boolean z10) {
        if (metaData == null || vastContent == null) {
            return;
        }
        List<Creative> listH = vastContent.h();
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listH)) {
            metaData.q(null);
            return;
        }
        Creative creative = listH.get(0);
        if (creative == null) {
            lw.b(f18013a, "vast creative empty, skip merge.");
            metaData.q(null);
            return;
        }
        lw.a(f18013a, "merge metadata.");
        a(metaData, creative.e());
        a(metaData, i10, creative.d());
        if (!TextUtils.isEmpty(vastContent.f())) {
            metaData.c(vastContent.f());
        }
        if (!TextUtils.isEmpty(vastContent.i())) {
            metaData.e(vastContent.i());
        }
        if (!TextUtils.isEmpty(vastContent.e())) {
            metaData.b(vastContent.e());
        }
        if (z10) {
            metaData.q(null);
        }
    }

    private static void a(VastContent vastContent, ContentRecord contentRecord) {
        List<ImageInfo> listM;
        int iF;
        if (vastContent == null || contentRecord == null) {
            return;
        }
        contentRecord.g(true);
        MetaData metaDataD = contentRecord.d();
        if (metaDataD != null) {
            contentRecord.j(metaDataD.f());
        }
        List<Monitor> listA = a(vastContent);
        if (lw.a()) {
            lw.a(f18013a, "monitors from vast: %s", com.huawei.openalliance.ad.ppskit.utils.dp.a(bq.b(listA)));
        }
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listA)) {
            List<Monitor> listB = b(contentRecord);
            if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listB)) {
                listA = a(listB, listA);
            }
            contentRecord.d(listA);
        }
        VideoInfo videoInfoO = contentRecord.O();
        if (videoInfoO != null) {
            Float fN = videoInfoO.n();
            if (fN == null) {
                return;
            }
            iF = (int) ((720 * 1.0f) / fN.floatValue());
            contentRecord.e(720);
        } else {
            if (metaDataD == null || (listM = metaDataD.m()) == null || listM.size() <= 0) {
                return;
            }
            ImageInfo imageInfo = listM.get(0);
            contentRecord.i(imageInfo.c());
            contentRecord.e(imageInfo.e());
            iF = imageInfo.f();
        }
        contentRecord.f(iF);
    }

    public static void a(ContentRecord contentRecord) {
        if (contentRecord == null) {
            return;
        }
        MetaData metaDataD = contentRecord.d();
        int iA = contentRecord.a();
        VastContent vastContentA = a(metaDataD, iA, contentRecord.z());
        if (vastContentA != null) {
            lw.b(f18013a, "content:%s is vast ad.", contentRecord.h());
        }
        a(metaDataD, vastContentA, iA);
        contentRecord.b(bq.b(metaDataD));
        a(vastContentA, contentRecord);
    }

    private static void a(List<Monitor> list, Map<String, List<Tracking>> map, String str, String str2) {
        if (list == null || bv.a(map) || TextUtils.isEmpty(str) || str2 == null || !map.containsKey(str)) {
            return;
        }
        List<Tracking> list2 = map.get(str);
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(list2)) {
            return;
        }
        list.add(a(list2, str2));
    }

    private static void a(Map<String, Monitor> map, List<Monitor> list) {
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(list) || map == null) {
            return;
        }
        for (Monitor monitor : list) {
            if (monitor != null) {
                String strA = monitor.a();
                Monitor monitor2 = map.get(strA);
                if (monitor2 != null) {
                    HashSet hashSet = new HashSet(monitor2.b());
                    hashSet.addAll(monitor.b());
                    monitor2.a(new ArrayList(hashSet));
                    map.put(strA, monitor2);
                } else {
                    map.put(monitor.a(), monitor);
                }
            }
        }
    }

    private static boolean a(int i10, int i11, LinearCreative linearCreative) {
        if (i10 != 3) {
            return i10 == 7 && com.huawei.openalliance.ad.ppskit.utils.bn.e(i11);
        }
        if (9 == i11 || 12 == i11 || 106 == i11 || 6 == i11) {
            return true;
        }
        return linearCreative != null && a(linearCreative);
    }

    private static boolean a(LinearCreative linearCreative) {
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(linearCreative.b())) {
            return true;
        }
        lw.b(f18013a, "no media file in linear creative, skip parse vastInfo.");
        return false;
    }

    private static boolean a(LinearCreative linearCreative, NonLinearAds nonLinearAds) {
        return a(linearCreative) && a(nonLinearAds);
    }

    private static boolean a(NonLinearAds nonLinearAds) {
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(nonLinearAds.c())) {
            return true;
        }
        lw.b(f18013a, "no nonlinear ads in nonlinear creative, skip parse vastInfo.");
        return false;
    }

    private static MediaFile b(VastMediaFile vastMediaFile, MetaData metaData) {
        if (vastMediaFile == null) {
            return null;
        }
        MediaFile mediaFile = metaData.s() == null ? new MediaFile() : metaData.s();
        mediaFile.b(vastMediaFile.f());
        mediaFile.b(vastMediaFile.e());
        mediaFile.a(vastMediaFile.d());
        mediaFile.e(2);
        return mediaFile;
    }

    private static String b(NonLinearAds nonLinearAds) {
        NonLinear nonLinear;
        if (nonLinearAds == null) {
            return null;
        }
        List<NonLinear> listC = nonLinearAds.c();
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listC) || (nonLinear = listC.get(0)) == null) {
            return null;
        }
        return nonLinear.g();
    }

    private static List<ImageInfo> b(LinearCreative linearCreative) {
        if (linearCreative == null) {
            return null;
        }
        List<VastIcon> listD = linearCreative.d();
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listD)) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        for (VastIcon vastIcon : listD) {
            ImageInfo imageInfoA = a(vastIcon.f());
            if (imageInfoA != null) {
                imageInfoA.b(vastIcon.b());
                imageInfoA.a(vastIcon.c());
                arrayList.add(imageInfoA);
            }
        }
        return arrayList;
    }

    private static List<Monitor> b(ContentRecord contentRecord) {
        EncryptionField<List<Monitor>> encryptionFieldG;
        if (contentRecord == null || (encryptionFieldG = contentRecord.G()) == null) {
            return null;
        }
        i iVarA = i.a();
        Context contextB = iVarA == null ? null : iVarA.b();
        if (contextB == null) {
            return null;
        }
        return encryptionFieldG.a(contextB);
    }

    private static String c(LinearCreative linearCreative) {
        VideoClicks videoClicksE;
        ClickThrough clickThroughA;
        if (linearCreative == null || (videoClicksE = linearCreative.e()) == null || (clickThroughA = videoClicksE.a()) == null) {
            return null;
        }
        return clickThroughA.b();
    }

    private static List<ImageInfo> c(NonLinearAds nonLinearAds) {
        List<NonLinear> listC;
        ImageInfo imageInfoA;
        if (nonLinearAds == null || (listC = nonLinearAds.c()) == null) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        for (NonLinear nonLinear : listC) {
            if (nonLinear != null && (imageInfoA = a(nonLinear.b())) != null) {
                arrayList.add(imageInfoA);
            }
        }
        return arrayList;
    }
}
