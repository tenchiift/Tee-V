package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.graphics.Rect;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Ad30;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Content;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ImageInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Template;
import com.huawei.openalliance.ad.ppskit.beans.metadata.VideoInfo;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.sourcefetch.SourceParam;
import com.huawei.openalliance.ad.ppskit.sourcefetch.d;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.db;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.h;
import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: classes3.dex */
public class tq implements vi {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17913a = "NativeAdProcessor";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private AdContentRsp f17914b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private a f17915c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private kg f17916d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private jw f17917e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private jx f17918f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private String f17919g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private Context f17920h;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private String f17924m;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private AtomicInteger f17929r;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f17921i = false;
    private boolean j = false;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private boolean f17922k = false;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private int f17923l = 0;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private int f17925n = 3;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private boolean f17926o = false;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private boolean f17927p = false;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private int f17928q = 0;

    public interface a {
        void a(int i10, boolean z10);

        void a(List<String> list);

        void a(Map<String, List<AdContentData>> map);
    }

    public tq(Context context, a aVar) {
        this.f17920h = context.getApplicationContext();
        this.f17915c = aVar;
        this.f17916d = com.huawei.openalliance.ad.ppskit.handlers.z.a(context);
        this.f17917e = ConfigSpHandler.a(context);
        this.f17918f = com.huawei.openalliance.ad.ppskit.handlers.m.a(context);
        Context contextF = com.huawei.openalliance.ad.ppskit.utils.ah.f(context);
        StringBuilder sb2 = new StringBuilder();
        sb2.append(db.a(contextF));
        String str = File.separator;
        a0.f.d(sb2, str, "pps", str, com.huawei.openalliance.ad.ppskit.constant.aw.aA);
        sb2.append(str);
        this.f17919g = sb2.toString();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public VideoInfo a(MetaData metaData) {
        if (metaData != null) {
            return metaData.b();
        }
        return null;
    }

    private ContentRecord a(String str, String str2, Content content, String str3) {
        return tr.a(str, this.f17924m, str2, content, this.f17925n, str3);
    }

    private d a(ImageInfo imageInfo, ContentRecord contentRecord, long j) {
        SourceParam sourceParam = new SourceParam();
        sourceParam.a(contentRecord);
        sourceParam.c(imageInfo.c());
        sourceParam.a(52428800L);
        sourceParam.b(imageInfo.a());
        sourceParam.b(imageInfo.h() == 0);
        sourceParam.a(com.huawei.openalliance.ad.ppskit.constant.aw.aA);
        sourceParam.a(Long.valueOf(j));
        sourceParam.c(true);
        return this.f17916d.a(sourceParam);
    }

    private void a(AdContentData adContentData) {
        if (adContentData == null || adContentData.e() == null || adContentData.e().I() == null) {
            return;
        }
        h.a(this.f17920h, adContentData.e().I());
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

    /* JADX INFO: Access modifiers changed from: private */
    public void a(MetaData metaData, ContentRecord contentRecord, AdContentData adContentData, String str) {
        contentRecord.b(bq.b(metaData));
        adContentData.c(contentRecord.c());
        this.f17918f.a(contentRecord);
        Map<String, List<AdContentData>> map = new HashMap<>();
        ArrayList arrayList = new ArrayList(1);
        this.f17929r.getAndIncrement();
        adContentData.d(this.f17928q == this.f17929r.intValue());
        arrayList.add(adContentData);
        a(map, str, arrayList);
        this.f17915c.a(map);
    }

    private void a(String str, long j) {
        String str2;
        boolean zA;
        lw.b(f17913a, "parser");
        AdContentRsp adContentRsp = this.f17914b;
        char c10 = 1;
        if (adContentRsp == null) {
            this.f17915c.a(499, true);
            return;
        }
        List<String> listE = adContentRsp.e();
        if (listE != null && !listE.isEmpty()) {
            this.f17915c.a(listE);
        }
        com.huawei.openalliance.ad.ppskit.utils.bo.a(this.f17920h, this.f17925n, this.f17914b.e(), str);
        List<Ad30> listD = this.f17914b.d();
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listD)) {
            this.f17915c.a(700, true);
            return;
        }
        a(this.f17914b.l());
        HashMap map = new HashMap(0);
        ArrayList<ContentRecord> arrayList = new ArrayList<>();
        byte[] bArrC = com.huawei.openalliance.ad.ppskit.utils.cw.c(this.f17920h);
        this.f17928q = b(listD);
        this.f17929r = new AtomicInteger(0);
        boolean z10 = false;
        for (Ad30 ad30 : listD) {
            String strA = ad30.a();
            int iB = ad30.b();
            String strD = ad30.d();
            String strG = ad30.g();
            if (200 != iB) {
                Object[] objArr = new Object[2];
                objArr[0] = Integer.valueOf(iB);
                objArr[c10] = strA;
                lw.b(f17913a, "ad failed, retcode30: %s, slotId: %s.", objArr);
            }
            List<Content> listC = ad30.c();
            if (com.huawei.openalliance.ad.ppskit.utils.br.a(listC)) {
                lw.b(f17913a, "parser, contents is empty");
            } else {
                ArrayList<AdContentData> arrayList2 = new ArrayList<>(4);
                boolean z11 = z10;
                for (Content content : listC) {
                    if (content == null) {
                        lw.b(f17913a, "parser, content is null");
                        this.f17929r.getAndIncrement();
                    } else {
                        content.a(this.f17914b.k(), this.f17925n);
                        if (content.c() == null) {
                            lw.b(f17913a, "parser, metaData is null");
                        } else {
                            ContentRecord contentRecordA = a(str, strA, content, strG);
                            if (contentRecordA != null) {
                                contentRecordA.a(bArrC);
                                contentRecordA.C(this.f17914b.n());
                                contentRecordA.F(this.f17914b.q());
                                contentRecordA.H(this.f17914b.s());
                                contentRecordA.I(this.f17914b.t());
                                contentRecordA.q(this.f17914b.x());
                                contentRecordA.t(UUID.randomUUID().toString());
                            }
                            AdContentData adContentDataA = AdContentData.a(this.f17920h, contentRecordA);
                            if (adContentDataA != null) {
                                adContentDataA.C(strD);
                            }
                            if (adContentDataA == null || contentRecordA == null) {
                                str2 = strA;
                                zA = false;
                            } else if (contentRecordA.aV() == 3) {
                                String str3 = strA;
                                zA = new vp(this.f17920h, this.j, this.f17922k, this.f17921i, this.f17929r, this.f17928q).a(str3, j, arrayList2, adContentDataA, contentRecordA, this.f17915c);
                                str2 = str3;
                            } else {
                                str2 = strA;
                                zA = a(str2, j, arrayList2, arrayList, adContentDataA, contentRecordA);
                            }
                            if (zA) {
                                z11 = true;
                            }
                            strA = str2;
                            strD = strD;
                            strG = strG;
                        }
                    }
                }
                String str4 = strA;
                if (!arrayList2.isEmpty()) {
                    a(map, str4, arrayList2);
                }
                z10 = z11;
                c10 = 1;
            }
        }
        this.f17918f.c(arrayList);
        if (!map.isEmpty()) {
            this.f17915c.a(map);
            return;
        }
        lw.b(f17913a, "parser, nativeAdsMap is empty");
        if (z10) {
            return;
        }
        this.f17915c.a(700, true);
    }

    private void a(final String str, final AdContentData adContentData, final long j, final ContentRecord contentRecord) {
        lw.b(f17913a, "dealVideo, adId: %s, directCacheVideo: %s", str, Boolean.valueOf(this.f17922k));
        com.huawei.openalliance.ad.ppskit.utils.r.c(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.tq.2
            @Override // java.lang.Runnable
            public void run() {
                MetaData metaDataE = adContentData.e();
                VideoInfo videoInfoA = tq.this.a(metaDataE);
                ImageInfo imageInfoB = tq.this.b(metaDataE);
                if (tq.this.a(videoInfoA, imageInfoB) && tq.this.a(metaDataE, j, contentRecord, videoInfoA, imageInfoB)) {
                    tq.this.a(metaDataE, contentRecord, adContentData, str);
                }
            }
        });
    }

    private void a(String str, AdContentData adContentData, ArrayList<AdContentData> arrayList, ArrayList<ContentRecord> arrayList2, ContentRecord contentRecord) {
        ArrayList arrayList3;
        List<ImageInfo> listM;
        lw.b(f17913a, "dealImage, adId:" + str);
        MetaData metaDataE = adContentData.e();
        if (this.f17927p) {
            listM = metaDataE.m();
        } else {
            arrayList3 = new ArrayList();
            if (!com.huawei.openalliance.ad.ppskit.utils.br.a(metaDataE.m())) {
                listM = arrayList3;
                arrayList3.add(metaDataE.m().get(0));
                listM = arrayList3;
            }
        }
        listM = arrayList3;
        metaDataE.b(listM);
        contentRecord.b(bq.b(metaDataE));
        adContentData.c(contentRecord.c());
        arrayList2.add(contentRecord);
        arrayList.add(adContentData);
    }

    private void a(List<Template> list) {
        new ua(this.f17920h).a(list);
    }

    private void a(Map<String, List<AdContentData>> map, String str, List<AdContentData> list) {
        if (map == null || TextUtils.isEmpty(str) || list == null || list.isEmpty()) {
            return;
        }
        List<AdContentData> list2 = map.get(str);
        int size = list.size();
        this.f17929r.getAndAdd(size);
        if (this.f17928q == this.f17929r.intValue()) {
            list.get(size - 1).d(true);
        }
        if (list2 != null) {
            list2.addAll(list);
        } else {
            map.put(str, list);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean a(MetaData metaData, long j, ContentRecord contentRecord, VideoInfo videoInfo, ImageInfo imageInfo) {
        String str;
        c();
        List<ImageInfo> listM = metaData.m();
        imageInfo.d(imageInfo.c());
        d dVarA = a(imageInfo, contentRecord, j);
        if (dVarA != null && !de.a(dVarA.a())) {
            imageInfo.c(com.huawei.openalliance.ad.ppskit.provider.a.b.a(this.f17920h, dVarA.a()));
            a(imageInfo, dVarA.a());
            if (1 == videoInfo.i() || this.f17922k) {
                lw.a(f17913a, "cacheVideo.");
                SourceParam sourceParam = new SourceParam();
                sourceParam.a(contentRecord);
                sourceParam.c(videoInfo.a());
                sourceParam.a(com.huawei.openalliance.ad.ppskit.constant.aw.jF);
                sourceParam.b(videoInfo.h());
                sourceParam.b(videoInfo.j() == 0);
                sourceParam.a(com.huawei.openalliance.ad.ppskit.constant.aw.aA);
                sourceParam.a(true);
                sourceParam.a(Long.valueOf(j));
                sourceParam.c(true);
                d dVarA2 = this.f17916d.a(sourceParam);
                if (dVarA2 == null || de.a(dVarA2.a())) {
                    str = "dealVideo, download video failed!";
                } else {
                    String strA = dVarA2.a();
                    videoInfo.a(com.huawei.openalliance.ad.ppskit.provider.a.b.a(this.f17920h, strA));
                    contentRecord.i(strA);
                }
            }
            metaData.a(videoInfo);
            listM.set(0, imageInfo);
            metaData.b(listM);
            return true;
        }
        str = "dealVideo, download cover failed!";
        lw.c(f17913a, str);
        b();
        return false;
    }

    private boolean a(VideoInfo videoInfo) {
        if (this.f17921i || this.f17922k || videoInfo.m() == 1) {
            return true;
        }
        return videoInfo.m() == 0 && com.huawei.openalliance.ad.ppskit.utils.cf.c(this.f17920h);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean a(VideoInfo videoInfo, ImageInfo imageInfo) {
        if (videoInfo == null || imageInfo == null) {
            b();
            return false;
        }
        if (1 != videoInfo.i() || a(videoInfo)) {
            return true;
        }
        lw.c(f17913a, "cache mode video is only allowed to download in network %d", Integer.valueOf(videoInfo.m()));
        b();
        return false;
    }

    private boolean a(String str, final long j, ArrayList<AdContentData> arrayList, ArrayList<ContentRecord> arrayList2, final AdContentData adContentData, final ContentRecord contentRecord) {
        boolean zB = b(adContentData);
        if (this.j && zB) {
            adContentData.c(true);
        }
        a(adContentData);
        adContentData.l(10);
        if (!this.j && zB) {
            a(str, adContentData, j, contentRecord);
            return true;
        }
        if (!zB && c(adContentData)) {
            a(str, adContentData, arrayList, arrayList2, contentRecord);
            return false;
        }
        lw.b(f17913a, "parser, add nativeAd");
        contentRecord.b(bq.b(adContentData.e()));
        adContentData.c(contentRecord.c());
        arrayList2.add(contentRecord);
        arrayList.add(adContentData);
        if (this.f17922k && zB) {
            com.huawei.openalliance.ad.ppskit.utils.r.c(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.tq.1
                @Override // java.lang.Runnable
                public void run() {
                    MetaData metaDataE = adContentData.e();
                    VideoInfo videoInfoA = tq.this.a(metaDataE);
                    ImageInfo imageInfoB = tq.this.b(metaDataE);
                    if (tq.this.a(videoInfoA, imageInfoB) && tq.this.a(metaDataE, j, contentRecord, videoInfoA, imageInfoB)) {
                        tq.this.f17918f.a(contentRecord);
                        lw.a(tq.f17913a, "directCacheVideo success");
                    }
                }
            });
        }
        return false;
    }

    private int b(List<Ad30> list) {
        int size = 0;
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(list)) {
            return 0;
        }
        Iterator<Ad30> it = list.iterator();
        while (it.hasNext()) {
            List<Content> listC = it.next().c();
            if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listC)) {
                size = listC.size() + size;
            }
        }
        return size;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public ImageInfo b(MetaData metaData) {
        List<ImageInfo> listM = metaData != null ? metaData.m() : null;
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listM)) {
            return null;
        }
        return listM.get(0);
    }

    private void b() {
        this.f17929r.getAndIncrement();
        this.f17915c.a(-10, this.f17929r.intValue() == this.f17928q);
    }

    private boolean b(AdContentData adContentData) {
        MetaData metaDataE = adContentData.e();
        return (metaDataE == null || metaDataE.b() == null) ? false : true;
    }

    private void c() {
        if (this.f17917e.y() + 86400000 < com.huawei.openalliance.ad.ppskit.utils.ay.d()) {
            this.f17917e.d(com.huawei.openalliance.ad.ppskit.utils.ay.d());
            com.huawei.openalliance.ad.ppskit.utils.ao.a(this.f17919g, 604800000L);
        }
    }

    private boolean c(AdContentData adContentData) {
        MetaData metaDataE = adContentData.e();
        if (metaDataE == null) {
            return false;
        }
        return (com.huawei.openalliance.ad.ppskit.utils.br.a(metaDataE.m()) && com.huawei.openalliance.ad.ppskit.utils.br.a(metaDataE.e())) ? false : true;
    }

    public int a() {
        return this.f17923l;
    }

    @Override // com.huawei.openalliance.ad.ppskit.vi
    public void a(int i10) {
        this.f17925n = i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.vi
    public void a(String str) {
        this.f17924m = str;
    }

    @Override // com.huawei.openalliance.ad.ppskit.vi
    public void a(String str, AdContentRsp adContentRsp, long j) {
        this.f17914b = adContentRsp;
        a(str, j);
    }

    @Override // com.huawei.openalliance.ad.ppskit.vi
    public void a(boolean z10) {
        this.j = z10;
    }

    public void b(int i10) {
        this.f17923l = i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.vi
    public void b(boolean z10) {
        this.f17922k = z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.vi
    public void c(boolean z10) {
        this.f17921i = z10;
    }

    public void d(boolean z10) {
        this.f17926o = z10;
    }

    public void e(boolean z10) {
        this.f17927p = z10;
    }
}
