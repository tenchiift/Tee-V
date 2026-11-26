package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.graphics.Rect;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.v3.Asset;
import com.huawei.openalliance.ad.ppskit.beans.metadata.v3.MotionData;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.provider.InnerApiProvider;
import com.huawei.openalliance.ad.ppskit.sourcefetch.SourceParam;
import com.huawei.openalliance.ad.ppskit.sourcefetch.d;
import com.huawei.openalliance.ad.ppskit.utils.db;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicInteger;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class vp implements vo {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f19930a = "_VIDEO_";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f19931b = "NativeAdParser3";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f19932c = "videoDwnNetwork";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f19933d = "videoPlayMode";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Context f19934e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private jw f19935f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private kg f19936g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private com.huawei.openalliance.ad.ppskit.handlers.ai f19937h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private String f19938i;
    private boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private boolean f19939k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private boolean f19940l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private int f19941m = 1;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private int f19942n = 0;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private int f19943o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private AtomicInteger f19944p;

    public vp(Context context, boolean z10, boolean z11, boolean z12, AtomicInteger atomicInteger, int i10) {
        this.f19943o = 0;
        this.f19934e = context;
        this.j = z10;
        this.f19939k = z11;
        this.f19940l = z12;
        this.f19935f = ConfigSpHandler.a(context);
        this.f19936g = com.huawei.openalliance.ad.ppskit.handlers.z.a(context);
        StringBuilder sb2 = new StringBuilder();
        sb2.append(db.a(context));
        String str = File.separator;
        a0.f.d(sb2, str, "pps", str, com.huawei.openalliance.ad.ppskit.constant.aw.aB);
        sb2.append(str);
        this.f19938i = sb2.toString();
        this.f19937h = new com.huawei.openalliance.ad.ppskit.handlers.ai(context);
        this.f19944p = atomicInteger;
        this.f19943o = i10;
    }

    private SourceParam a(Asset asset, long j) {
        if (asset == null || asset.d() == null) {
            return null;
        }
        SourceParam sourceParam = new SourceParam();
        sourceParam.c(asset.d().a());
        sourceParam.b(asset.d().d() != null ? asset.d().d().b() : null);
        sourceParam.b(asset.d().d() == null || asset.d().d().d() == 0);
        sourceParam.c(true);
        sourceParam.a(Long.valueOf(j));
        sourceParam.a(com.huawei.openalliance.ad.ppskit.constant.aw.aB);
        return sourceParam;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public SourceParam a(MotionData motionData, long j) {
        if (motionData == null) {
            return null;
        }
        SourceParam sourceParam = new SourceParam();
        sourceParam.c(motionData.g());
        sourceParam.b(motionData.h());
        sourceParam.b(true);
        sourceParam.c(true);
        sourceParam.e(com.huawei.openalliance.ad.ppskit.constant.aw.ht);
        sourceParam.a(Long.valueOf(j));
        return sourceParam;
    }

    private String a(ContentRecord contentRecord, SourceParam sourceParam) {
        String strA = InnerApiProvider.a(this.f19934e, b(contentRecord, sourceParam), com.huawei.openalliance.ad.ppskit.constant.aw.ht);
        if (de.a(strA)) {
            return null;
        }
        return strA;
    }

    private void a(Asset asset, String str) {
        if (asset.d().b() <= 0 || asset.d().c() <= 0) {
            Rect rectA = com.huawei.openalliance.ad.ppskit.utils.bk.a(str);
            int iWidth = rectA.width();
            int iHeight = rectA.height();
            if (iWidth <= 0 || iHeight <= 0) {
                return;
            }
            asset.d().a(iWidth);
            asset.d().b(iHeight);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(ContentRecord contentRecord) {
        try {
            JSONArray jSONArray = new JSONArray(contentRecord.aX().a());
            for (int i10 = 0; i10 < jSONArray.length(); i10++) {
                JSONObject jSONObject = jSONArray.getJSONObject(i10);
                if (!jSONObject.isNull(f19932c)) {
                    this.f19942n = jSONObject.optInt(f19932c);
                } else if (!jSONObject.isNull(f19933d)) {
                    this.f19941m = jSONObject.optInt(f19933d);
                }
            }
        } catch (Throwable th2) {
            lw.b(f19931b, "getTemplateContext err: %s", th2.getClass().getSimpleName());
        }
    }

    private void a(final ContentRecord contentRecord, final long j) {
        com.huawei.openalliance.ad.ppskit.utils.r.c(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.vp.3
            @Override // java.lang.Runnable
            public void run() {
                ContentRecord contentRecord2 = contentRecord;
                if (contentRecord2 == null || contentRecord2.aX() == null || !vp.this.a()) {
                    return;
                }
                if ((1 == vp.this.f19941m || vp.this.f19939k) && !com.huawei.openalliance.ad.ppskit.utils.br.a(contentRecord.aX().c())) {
                    Iterator<MotionData> it = contentRecord.aX().c().iterator();
                    while (it.hasNext()) {
                        SourceParam sourceParamA = vp.this.a(it.next(), j);
                        sourceParamA.a(contentRecord);
                        vp.this.b(contentRecord, sourceParamA);
                    }
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(ContentRecord contentRecord, AdContentData adContentData, String str, tq.a aVar) {
        this.f19937h.a(contentRecord, contentRecord.aW(), contentRecord.aX());
        Map<String, List<AdContentData>> map = new HashMap<>();
        ArrayList arrayList = new ArrayList(1);
        this.f19944p.getAndIncrement();
        adContentData.d(this.f19943o == this.f19944p.intValue());
        arrayList.add(adContentData);
        a(map, str, arrayList);
        aVar.a(map);
    }

    private void a(tq.a aVar) {
        this.f19944p.getAndIncrement();
        aVar.a(-10, this.f19944p.intValue() == this.f19943o);
    }

    private void a(final String str, final AdContentData adContentData, final long j, final ContentRecord contentRecord, final tq.a aVar) {
        lw.b(f19931b, "dealVideo, adId: %s, directCacheVideo: %s.", str, Boolean.valueOf(this.f19939k));
        com.huawei.openalliance.ad.ppskit.utils.r.c(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.vp.2
            @Override // java.lang.Runnable
            public void run() {
                vp.this.a(contentRecord);
                if (vp.this.a(contentRecord, adContentData, j, aVar)) {
                    vp.this.a(contentRecord, adContentData, str, aVar);
                }
            }
        });
    }

    private void a(Map<String, List<AdContentData>> map, String str, List<AdContentData> list) {
        if (map == null || TextUtils.isEmpty(str) || list == null || list.isEmpty()) {
            return;
        }
        List<AdContentData> list2 = map.get(str);
        int size = list.size();
        this.f19944p.getAndAdd(size);
        if (this.f19943o == this.f19944p.intValue()) {
            list.get(size - 1).d(true);
        }
        if (list2 != null) {
            list2.addAll(list);
        } else {
            map.put(str, list);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean a() {
        if (1 != this.f19941m || b()) {
            return true;
        }
        lw.c(f19931b, "cache mode video is not allowed to download in network %d", Integer.valueOf(this.f19942n));
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean a(ContentRecord contentRecord, AdContentData adContentData, long j, tq.a aVar) {
        c();
        if (contentRecord == null || com.huawei.openalliance.ad.ppskit.utils.br.a(contentRecord.aW())) {
            return false;
        }
        ArrayList arrayList = new ArrayList();
        boolean z10 = true;
        for (Asset asset : contentRecord.aW()) {
            if (asset != null) {
                if (asset.d() != null) {
                    String strA = a(contentRecord, a(asset, j));
                    if (TextUtils.isEmpty(strA)) {
                        lw.c(f19931b, "download img: %s failed", asset.b());
                        if (!a(asset.h())) {
                            a(aVar);
                            z10 = false;
                        }
                    } else {
                        asset.d().b(strA);
                        a(asset, strA);
                    }
                }
                if (asset.e() != null) {
                    if (!a()) {
                        z10 = false;
                    } else if (1 == this.f19941m || this.f19939k) {
                        lw.b(f19931b, "cacheVideo");
                        String strA2 = a(contentRecord, b(asset, j));
                        if (TextUtils.isEmpty(strA2)) {
                            lw.c(f19931b, "dealVideo, download video failed!");
                            if (!a(asset.h())) {
                                a(aVar);
                                z10 = false;
                            }
                        } else {
                            asset.e().d(strA2);
                        }
                    }
                }
                arrayList.add(asset);
            }
        }
        if (z10) {
            adContentData.i(arrayList);
            contentRecord.l(arrayList);
        }
        a(contentRecord, j);
        return z10;
    }

    private boolean a(String str) {
        try {
            return new JSONObject(str).optInt("optional", 0) == 1;
        } catch (Throwable th2) {
            lw.b(f19931b, "isOptional err: %s", th2.getClass().getSimpleName());
            return false;
        }
    }

    private SourceParam b(Asset asset, long j) {
        if (asset == null || asset.e() == null) {
            return null;
        }
        SourceParam sourceParam = new SourceParam();
        sourceParam.c(asset.e().a());
        sourceParam.b(asset.e().f());
        sourceParam.b(asset.e().h() == 0);
        sourceParam.c(true);
        sourceParam.a(Long.valueOf(j));
        sourceParam.a(com.huawei.openalliance.ad.ppskit.constant.aw.aB);
        sourceParam.a(true);
        return sourceParam;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String b(ContentRecord contentRecord, SourceParam sourceParam) {
        if (sourceParam == null) {
            return null;
        }
        sourceParam.a(contentRecord);
        sourceParam.c(true);
        sourceParam.e(com.huawei.openalliance.ad.ppskit.constant.aw.ht);
        d dVarA = this.f19936g.a(sourceParam);
        if (dVarA != null) {
            return dVarA.a();
        }
        return null;
    }

    private boolean b() {
        int i10;
        if (this.f19940l || this.f19939k || (i10 = this.f19942n) == 1) {
            return true;
        }
        return i10 == 0 && com.huawei.openalliance.ad.ppskit.utils.cf.c(this.f19934e);
    }

    private void c() {
        if (this.f19935f.y() + 86400000 < com.huawei.openalliance.ad.ppskit.utils.ay.d()) {
            this.f19935f.d(com.huawei.openalliance.ad.ppskit.utils.ay.d());
            com.huawei.openalliance.ad.ppskit.utils.ao.a(this.f19938i, 604800000L);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.vo
    public boolean a(String str, final long j, ArrayList<AdContentData> arrayList, final AdContentData adContentData, final ContentRecord contentRecord, final tq.a aVar) {
        adContentData.i(99);
        if (this.j) {
            adContentData.c(true);
        }
        if (!this.j) {
            a(str, adContentData, j, contentRecord, aVar);
            return true;
        }
        lw.b(f19931b, "parser, add nativeAd");
        arrayList.add(adContentData);
        this.f19937h.a(contentRecord, contentRecord.aW(), contentRecord.aX());
        if (!com.huawei.openalliance.ad.ppskit.utils.bp.a(adContentData.ap()) || this.f19939k) {
            com.huawei.openalliance.ad.ppskit.utils.r.c(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.vp.1
                @Override // java.lang.Runnable
                public void run() {
                    vp.this.a(contentRecord);
                    if (vp.this.a(contentRecord, adContentData, j, aVar)) {
                        com.huawei.openalliance.ad.ppskit.handlers.ai aiVar = vp.this.f19937h;
                        ContentRecord contentRecord2 = contentRecord;
                        aiVar.a(contentRecord2, contentRecord2.aW(), contentRecord.aX());
                        lw.a(vp.f19931b, "directCacheVideo success");
                    }
                }
            });
            return false;
        }
        lw.b(f19931b, "no cache");
        return false;
    }
}
