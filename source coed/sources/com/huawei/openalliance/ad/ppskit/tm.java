package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.graphics.Rect;
import android.text.TextUtils;
import android.util.Pair;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Ad30;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Content;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ImageInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ParamFromServer;
import com.huawei.openalliance.ad.ppskit.beans.metadata.VideoInfo;
import com.huawei.openalliance.ad.ppskit.beans.parameter.AdSlotParam;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.sourcefetch.SourceParam;
import com.huawei.openalliance.ad.ppskit.sourcefetch.d;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.bv;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.df;
import com.huawei.openalliance.ad.ppskit.utils.h;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class tm {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f17866b = "InterstitialAdProcessor";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected jx f17867a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Context f17868c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private a f17869d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private AdContentRsp f17870e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private iz f17871f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private vd f17872g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private ay f17873h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private String f17874i;
    private kg j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private long f17875k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private boolean f17876l = false;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private boolean f17877m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private String f17878n;

    public interface a {
        void a(int i10);

        void a(Map<String, List<AdContentData>> map);
    }

    public tm(Context context, a aVar) {
        a(context, aVar, false);
    }

    public tm(Context context, a aVar, boolean z10) {
        a(context, aVar, z10);
    }

    private Pair<Long, Long> a(Content content) {
        Pair<Long, Long> pair = null;
        if (!TextUtils.isEmpty(content.S())) {
            try {
                JSONObject jSONObject = new JSONObject(content.S()).getJSONObject("adPeriod");
                if (jSONObject != null) {
                    long j = jSONObject.getLong("stime");
                    String string = jSONObject.getString("pd");
                    if (j >= 0 && !TextUtils.isEmpty(string)) {
                        long j10 = 0;
                        long j11 = 0;
                        for (int i10 = 0; i10 < string.length(); i10++) {
                            Integer numA = df.a(string, i10);
                            if (j10 != 0) {
                                if (numA == null || numA.intValue() != 1) {
                                    break;
                                }
                                j11 = i10 + 1;
                            } else if (numA != null && numA.intValue() == 1) {
                                j10 = i10 + 1;
                                j11 = j10;
                            }
                        }
                        long j12 = j * 1000;
                        long j13 = ((j10 - 1) * 1800000) + j12;
                        long j14 = (1800000 * j11) + j12;
                        if (j10 == 0 && j11 == 0) {
                            lw.a(f17866b, "pd is all zero");
                            j14 = j12;
                        } else {
                            j12 = j13;
                        }
                        Pair<Long, Long> pair2 = new Pair<>(Long.valueOf(j12), Long.valueOf(j14));
                        try {
                            lw.a(f17866b, "dsp vaildStartTime : %s , vaildendTime : %s ", Long.valueOf(j12), Long.valueOf(j14));
                            return pair2;
                        } catch (Throwable unused) {
                            pair = pair2;
                            lw.a(f17866b, "get DspExt error");
                            return pair;
                        }
                    }
                }
            } catch (Throwable unused2) {
            }
        }
        return pair;
    }

    /* JADX WARN: Code duplicated, block: B:41:0x010f  */
    private List<AdContentData> a(ArrayList<ContentRecord> arrayList, String str, Ad30 ad30, byte[] bArr, boolean z10, boolean z11) {
        String str2;
        if (ad30 == null || TextUtils.isEmpty(ad30.a())) {
            return null;
        }
        String strA = ad30.a();
        List<Content> listC = ad30.c();
        String strG = ad30.g();
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listC)) {
            lw.c(f17866b, "content is null" + strA);
            return null;
        }
        ArrayList arrayList2 = new ArrayList(4);
        boolean z12 = true;
        for (Content content : listC) {
            if (content != null) {
                AdContentRsp adContentRsp = this.f17870e;
                if (adContentRsp != null) {
                    content.a(adContentRsp.k(), 12);
                }
                MetaData metaDataC = content.c();
                content.b(bq.b(metaDataC));
                if (metaDataC == null || !b(content)) {
                    lw.d(f17866b, "content is invalid:" + content.f());
                } else {
                    final ContentRecord contentRecordA = tr.a(str, this.f17874i, strA, content, 12, strG);
                    if (contentRecordA != null) {
                        contentRecordA.a(bArr);
                        contentRecordA.C(this.f17870e.n());
                        contentRecordA.F(this.f17870e.q());
                        contentRecordA.H(this.f17870e.s());
                        contentRecordA.I(this.f17870e.t());
                        contentRecordA.q(this.f17870e.x());
                        contentRecordA.d(tf.h(contentRecordA.T()));
                        if (z10) {
                            contentRecordA.e(this.f17875k);
                            Pair<Long, Long> pairA = a(content);
                            if (pairA != null) {
                                long jLongValue = ((Long) pairA.first).longValue();
                                long jLongValue2 = ((Long) pairA.second).longValue();
                                long jM = contentRecordA.m();
                                long jL = contentRecordA.l();
                                contentRecordA.c(jM > jLongValue ? jM : jLongValue);
                                if (jLongValue2 > 0) {
                                    if (jL < jLongValue2) {
                                        jLongValue2 = jL;
                                    }
                                    contentRecordA.b(jLongValue2);
                                }
                            } else {
                                z12 = z12;
                            }
                        } else {
                            z12 = z12;
                        }
                    } else {
                        z12 = z12;
                    }
                    AdContentData adContentDataA = AdContentData.a(this.f17868c, contentRecordA);
                    final List<ImageInfo> listM = metaDataC.m();
                    if (z10 && z12 && !z11) {
                        arrayList2.add(adContentDataA);
                        a(contentRecordA, listM);
                        ArrayList arrayList3 = new ArrayList();
                        arrayList3.add(contentRecordA);
                        this.f17867a.a(arrayList3, (List<String>) null);
                        lw.a(f17866b, "retrun first interstitialAd content: " + adContentDataA.i());
                    } else if (z10) {
                        com.huawei.openalliance.ad.ppskit.utils.r.c(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.tm.1
                            @Override // java.lang.Runnable
                            public void run() {
                                tm.this.a(contentRecordA, (List<ImageInfo>) listM);
                            }
                        });
                    } else {
                        arrayList2.add(adContentDataA);
                        a(contentRecordA, listM);
                    }
                    if (metaDataC.b() != null) {
                        str2 = strA;
                        a(metaDataC.b(), content.f(), str2, content.H(), z10);
                        lw.a(f17866b, "cache content %s Video: ", content.f());
                    } else {
                        str2 = strA;
                    }
                    a(contentRecordA);
                    arrayList.add(contentRecordA);
                    strA = str2;
                    z12 = false;
                }
            }
            strA = strA;
            z12 = z12;
        }
        return arrayList2;
    }

    private void a(Context context, a aVar, boolean z10) {
        this.f17868c = context;
        this.f17869d = aVar;
        this.f17872g = new te(context);
        this.f17867a = com.huawei.openalliance.ad.ppskit.handlers.m.a(context);
        this.f17871f = iz.a(context);
        this.f17873h = new ao(this.f17868c);
        this.j = com.huawei.openalliance.ad.ppskit.handlers.z.a(context);
        this.f17876l = z10;
        this.f17877m = s.a(context).c();
    }

    private void a(ImageInfo imageInfo, String str) {
        if (imageInfo.e() <= 0 || imageInfo.f() <= 0) {
            Rect rectA = com.huawei.openalliance.ad.ppskit.utils.bk.a(str);
            int iWidth = rectA.width();
            int iHeight = rectA.height();
            if (iWidth <= 0 || iHeight <= 0) {
                return;
            }
            imageInfo.a(iWidth);
            imageInfo.b(iHeight);
        }
    }

    private void a(final VideoInfo videoInfo, final String str, final String str2, final Integer num, final boolean z10) {
        if (z10) {
            com.huawei.openalliance.ad.ppskit.utils.r.k(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.tm.2
                @Override // java.lang.Runnable
                public void run() {
                    tm.this.b(videoInfo, str, str2, num, z10);
                }
            });
        } else {
            com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.tm.3
                @Override // java.lang.Runnable
                public void run() {
                    tm.this.b(videoInfo, str, str2, num, z10);
                }
            });
        }
    }

    private void a(ContentRecord contentRecord) {
        if (contentRecord == null || contentRecord.d() == null || contentRecord.d().I() == null) {
            return;
        }
        h.a(this.f17868c, contentRecord.d().I());
    }

    private void a(ContentRecord contentRecord, ImageInfo imageInfo) {
        lw.a(f17866b, "cache content %s image", contentRecord.h());
        SourceParam sourceParam = new SourceParam();
        sourceParam.a(contentRecord);
        sourceParam.c(imageInfo.c());
        sourceParam.a(52428800L);
        sourceParam.b(imageInfo.a());
        sourceParam.b(imageInfo.h() == 0);
        sourceParam.a(com.huawei.openalliance.ad.ppskit.constant.aw.aA);
        sourceParam.c(true);
        sourceParam.a(Long.valueOf(System.currentTimeMillis()));
        sourceParam.e(com.huawei.openalliance.ad.ppskit.constant.aw.hs);
        d dVarA = this.j.a(sourceParam);
        if (dVarA == null || de.a(dVarA.a())) {
            lw.c(f17866b, "download image failed");
        } else {
            contentRecord.i(dVarA.a());
            a(imageInfo, dVarA.a());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(ContentRecord contentRecord, List<ImageInfo> list) {
        ImageInfo imageInfo;
        if (list == null || list.size() <= 0 || (imageInfo = list.get(0)) == null) {
            return;
        }
        imageInfo.d(imageInfo.c());
        a(contentRecord, imageInfo);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(VideoInfo videoInfo, String str, String str2, Integer num, boolean z10) {
        lw.a(f17866b, "download interstitialAd video:%s", com.huawei.openalliance.ad.ppskit.utils.dp.a(videoInfo.a()));
        ix ixVar = new ix(videoInfo.a(), videoInfo.d(), videoInfo.j() == 0, videoInfo.h(), null, !z10 && videoInfo.m() == 1, 1, str, str2, 12, false);
        ixVar.a(num);
        ixVar.a(com.huawei.openalliance.ad.ppskit.constant.aw.hs);
        this.f17871f.a(ixVar);
    }

    private boolean b(Content content) {
        ParamFromServer paramFromServerM;
        return (content == null || TextUtils.isEmpty(content.f()) || content.j() <= 0 || content.c() == null || (paramFromServerM = content.m()) == null || (TextUtils.isEmpty(paramFromServerM.b()) && TextUtils.isEmpty(paramFromServerM.c()))) ? false : true;
    }

    public void a(String str) {
        this.f17874i = str;
    }

    public void a(String str, AdContentRsp adContentRsp) {
        a(str, adContentRsp, null, false);
    }

    /* JADX WARN: Code duplicated, block: B:12:0x002e  */
    /* JADX WARN: Code duplicated, block: B:20:0x0053  */
    /* JADX WARN: Code duplicated, block: B:22:0x0075  */
    /* JADX WARN: Code duplicated, block: B:25:0x0080  */
    /* JADX WARN: Code duplicated, block: B:27:0x0094  */
    /* JADX WARN: Code duplicated, block: B:33:0x00c3  */
    /* JADX WARN: Code duplicated, block: B:36:0x00e6  */
    /* JADX WARN: Code duplicated, block: B:40:0x00f6  */
    /* JADX WARN: Code duplicated, block: B:41:0x0105  */
    /* JADX WARN: Code duplicated, block: B:46:0x0111 A[PHI: r15
      0x0111: PHI (r15v4 com.huawei.openalliance.ad.ppskit.tm) = 
      (r15v0 com.huawei.openalliance.ad.ppskit.tm)
      (r15v0 com.huawei.openalliance.ad.ppskit.tm)
      (r15v5 com.huawei.openalliance.ad.ppskit.tm)
      (r15v5 com.huawei.openalliance.ad.ppskit.tm)
     binds: [B:59:0x0168, B:57:0x0164, B:48:0x0116, B:44:0x010e] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:51:0x011e  */
    /* JADX WARN: Code duplicated, block: B:53:0x0141  */
    /* JADX WARN: Code duplicated, block: B:55:0x0159  */
    /* JADX WARN: Code duplicated, block: B:63:0x017c  */
    /* JADX WARN: Code duplicated, block: B:65:0x0188  */
    /* JADX WARN: Code duplicated, block: B:69:0x00e9 A[SYNTHETIC] */
    public void a(String str, AdContentRsp adContentRsp, AdSlotParam adSlotParam, boolean z10) {
        String str2;
        String strN;
        String str3;
        List<Ad30> listD;
        HashMap map;
        ArrayList<ContentRecord> arrayList;
        byte[] bArrC;
        tm tmVar;
        a aVar;
        ay ayVar;
        String str4;
        boolean z11;
        boolean z12;
        int i10;
        int i11;
        ArrayList<ContentRecord> arrayList2;
        String strA;
        int iB;
        boolean z13;
        List<AdContentData> listA;
        a aVar2;
        tm tmVar2 = this;
        lw.b(f17866b, "parser");
        tmVar2.f17875k = System.currentTimeMillis();
        if (adSlotParam == null || TextUtils.isEmpty(adSlotParam.J())) {
            if (adContentRsp != null) {
                strN = adContentRsp.n();
            } else {
                str2 = null;
            }
            if (adContentRsp == null) {
                if ((tmVar2.f17876l || !z10) && (aVar2 = tmVar2.f17869d) != null) {
                    aVar2.a(499);
                    tmVar2.f17873h.a(str, str2, 12, tmVar2.f17878n, 0, tmVar2.f17876l, false);
                }
                lw.c(f17866b, "response is null");
                return;
            }
            str3 = str2;
            tmVar2.f17870e = adContentRsp;
            listD = adContentRsp.d();
            map = new HashMap(4);
            arrayList = new ArrayList<>();
            bArrC = com.huawei.openalliance.ad.ppskit.utils.cw.c(tmVar2.f17868c);
            if (com.huawei.openalliance.ad.ppskit.utils.br.a(listD)) {
                tmVar = tmVar2;
                lw.b(f17866b, "response ads is isEmpty");
                if ((tmVar.f17876l || !z10) && (aVar = tmVar.f17869d) != null) {
                    aVar.a(204);
                    ayVar = tmVar.f17873h;
                    str4 = tmVar.f17878n;
                    z11 = tmVar.f17876l;
                    z12 = false;
                    i10 = 12;
                    i11 = 0;
                    ayVar.a(str, str3, i10, str4, i11, z11, z12);
                } else {
                    str = str;
                }
            } else {
                for (Ad30 ad30 : listD) {
                    strA = ad30.a();
                    iB = ad30.b();
                    if (200 != iB) {
                        lw.b(f17866b, "ad failed, retcode30: %s, slotId: %s.", Integer.valueOf(iB), strA);
                    }
                    com.huawei.openalliance.ad.ppskit.handlers.af.a(tmVar2.f17868c).o(str, ad30.g());
                    if (com.huawei.openalliance.ad.ppskit.handlers.af.a(tmVar2.f17868c).aH(str) || tmVar2.f17877m) {
                        z13 = false;
                    } else {
                        z13 = true;
                    }
                    tmVar2.f17876l = z13;
                    lw.b(f17866b, "mIsNeedCacheAds: %s ", Boolean.valueOf(z13));
                    ArrayList<ContentRecord> arrayList3 = arrayList;
                    listA = tmVar2.a(arrayList3, str, ad30, bArrC, tmVar2.f17876l, z10);
                    tm tmVar3 = tmVar2;
                    if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listA)) {
                        map.put(strA, listA);
                    }
                    arrayList = arrayList3;
                    tmVar2 = tmVar3;
                }
                tmVar = tmVar2;
                arrayList2 = arrayList;
                if (tmVar.f17876l) {
                    tmVar.f17872g.a(arrayList2, (List<String>) null);
                    tmVar.f17872g.a(arrayList2, com.huawei.openalliance.ad.ppskit.constant.aw.hs, tmVar.f17875k);
                } else {
                    tmVar.f17867a.a(arrayList2, (List<String>) null);
                }
                if ((tmVar.f17876l || !z10) && tmVar.f17869d != null) {
                    if (bv.a(map)) {
                        lw.b(f17866b, "onAdFailed: %s", 204);
                        tmVar.f17869d.a(204);
                        ayVar = tmVar.f17873h;
                        str4 = tmVar.f17878n;
                        z11 = tmVar.f17876l;
                        z12 = false;
                        i10 = 12;
                        i11 = 0;
                        str3 = str3;
                    } else {
                        lw.b(f17866b, "onAdsLoaded");
                        tmVar.f17869d.a(map);
                        ayVar = tmVar.f17873h;
                        str4 = tmVar.f17878n;
                        z11 = tmVar.f17876l;
                        z12 = false;
                        i10 = 12;
                        i11 = 1;
                    }
                    ayVar.a(str, str3, i10, str4, i11, z11, z12);
                } else {
                    str = str;
                }
            }
            if (tmVar.f17876l) {
                com.huawei.openalliance.ad.ppskit.utils.bo.a(tmVar.f17868c, 12, adContentRsp.e(), str, System.currentTimeMillis());
            } else {
                com.huawei.openalliance.ad.ppskit.utils.bo.a(tmVar.f17868c, 12, adContentRsp.e(), str);
            }
        }
        strN = adSlotParam.J();
        str2 = strN;
        if (adContentRsp == null) {
            if (tmVar2.f17876l) {
                aVar2.a(499);
                tmVar2.f17873h.a(str, str2, 12, tmVar2.f17878n, 0, tmVar2.f17876l, false);
            } else {
                aVar2.a(499);
                tmVar2.f17873h.a(str, str2, 12, tmVar2.f17878n, 0, tmVar2.f17876l, false);
            }
            lw.c(f17866b, "response is null");
            return;
        }
        str3 = str2;
        tmVar2.f17870e = adContentRsp;
        listD = adContentRsp.d();
        map = new HashMap(4);
        arrayList = new ArrayList<>();
        bArrC = com.huawei.openalliance.ad.ppskit.utils.cw.c(tmVar2.f17868c);
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listD)) {
            while (r13.hasNext()) {
                strA = ad30.a();
                iB = ad30.b();
                if (200 != iB) {
                    lw.b(f17866b, "ad failed, retcode30: %s, slotId: %s.", Integer.valueOf(iB), strA);
                }
                com.huawei.openalliance.ad.ppskit.handlers.af.a(tmVar2.f17868c).o(str, ad30.g());
                if (com.huawei.openalliance.ad.ppskit.handlers.af.a(tmVar2.f17868c).aH(str)) {
                    z13 = false;
                } else {
                    z13 = false;
                }
                tmVar2.f17876l = z13;
                lw.b(f17866b, "mIsNeedCacheAds: %s ", Boolean.valueOf(z13));
                ArrayList<ContentRecord> arrayList4 = arrayList;
                listA = tmVar2.a(arrayList4, str, ad30, bArrC, tmVar2.f17876l, z10);
                tm tmVar4 = tmVar2;
                if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listA)) {
                    map.put(strA, listA);
                }
                arrayList = arrayList4;
                tmVar2 = tmVar4;
            }
            tmVar = tmVar2;
            arrayList2 = arrayList;
            if (tmVar.f17876l) {
                tmVar.f17872g.a(arrayList2, (List<String>) null);
                tmVar.f17872g.a(arrayList2, com.huawei.openalliance.ad.ppskit.constant.aw.hs, tmVar.f17875k);
            } else {
                tmVar.f17867a.a(arrayList2, (List<String>) null);
            }
            if (tmVar.f17876l) {
                if (bv.a(map)) {
                    lw.b(f17866b, "onAdFailed: %s", 204);
                    tmVar.f17869d.a(204);
                    ayVar = tmVar.f17873h;
                    str4 = tmVar.f17878n;
                    z11 = tmVar.f17876l;
                    z12 = false;
                    i10 = 12;
                    i11 = 0;
                    str3 = str3;
                } else {
                    lw.b(f17866b, "onAdsLoaded");
                    tmVar.f17869d.a(map);
                    ayVar = tmVar.f17873h;
                    str4 = tmVar.f17878n;
                    z11 = tmVar.f17876l;
                    z12 = false;
                    i10 = 12;
                    i11 = 1;
                }
                ayVar.a(str, str3, i10, str4, i11, z11, z12);
            } else {
                if (bv.a(map)) {
                    lw.b(f17866b, "onAdFailed: %s", 204);
                    tmVar.f17869d.a(204);
                    ayVar = tmVar.f17873h;
                    str4 = tmVar.f17878n;
                    z11 = tmVar.f17876l;
                    z12 = false;
                    i10 = 12;
                    i11 = 0;
                    str3 = str3;
                } else {
                    lw.b(f17866b, "onAdsLoaded");
                    tmVar.f17869d.a(map);
                    ayVar = tmVar.f17873h;
                    str4 = tmVar.f17878n;
                    z11 = tmVar.f17876l;
                    z12 = false;
                    i10 = 12;
                    i11 = 1;
                }
                ayVar.a(str, str3, i10, str4, i11, z11, z12);
            }
        } else {
            tmVar = tmVar2;
            lw.b(f17866b, "response ads is isEmpty");
            if (tmVar.f17876l) {
                aVar.a(204);
                ayVar = tmVar.f17873h;
                str4 = tmVar.f17878n;
                z11 = tmVar.f17876l;
                z12 = false;
                i10 = 12;
                i11 = 0;
                ayVar.a(str, str3, i10, str4, i11, z11, z12);
            } else {
                aVar.a(204);
                ayVar = tmVar.f17873h;
                str4 = tmVar.f17878n;
                z11 = tmVar.f17876l;
                z12 = false;
                i10 = 12;
                i11 = 0;
                ayVar.a(str, str3, i10, str4, i11, z11, z12);
            }
            str = str;
        }
        if (tmVar.f17876l) {
            com.huawei.openalliance.ad.ppskit.utils.bo.a(tmVar.f17868c, 12, adContentRsp.e(), str);
        } else {
            com.huawei.openalliance.ad.ppskit.utils.bo.a(tmVar.f17868c, 12, adContentRsp.e(), str, System.currentTimeMillis());
        }
    }

    public boolean a(boolean z10, String str, List<String> list, int i10, long j) {
        List<String> list2;
        String str2;
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(list)) {
            list2 = list;
        } else {
            list2 = list;
            this.f17878n = list2.get(0);
        }
        if (!z10) {
            str2 = "Do not Need cache ad";
        } else {
            if (!com.huawei.openalliance.ad.ppskit.utils.br.a(list2)) {
                HashMap map = new HashMap(4);
                String strX = null;
                for (String str3 : list2) {
                    ContentRecord contentRecordA = this.f17872g.a(str, i10, str3, j);
                    if (contentRecordA != null) {
                        lw.a(f17866b, "return Cached Content is %s ", contentRecordA.h());
                        AdContentData adContentDataA = AdContentData.a(this.f17868c, contentRecordA);
                        ArrayList arrayList = new ArrayList(4);
                        strX = adContentDataA.X();
                        arrayList.add(adContentDataA);
                        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(arrayList)) {
                            map.put(str3, arrayList);
                        }
                    }
                }
                if (this.f17869d == null || map.isEmpty()) {
                    return false;
                }
                this.f17869d.a(map);
                this.f17873h.a(str, strX, i10, this.f17878n, 1, z10, true);
                return true;
            }
            str2 = "adIds is null";
        }
        lw.b(f17866b, str2);
        return false;
    }
}
