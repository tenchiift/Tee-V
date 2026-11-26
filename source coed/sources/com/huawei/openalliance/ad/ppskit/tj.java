package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.beans.metadata.Ad30;
import com.huawei.openalliance.ad.ppskit.beans.metadata.CacheContentStatus;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Content;
import com.huawei.openalliance.ad.ppskit.beans.metadata.SiteAd;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class tj implements vl {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17863a = "ExSplashCacheAdParser";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private List<String> f17864b = new ArrayList(4);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private List<String> f17865c = new ArrayList(4);

    public List<String> a() {
        return this.f17864b;
    }

    @Override // com.huawei.openalliance.ad.ppskit.vl
    public List<ContentRecord> a(String str, AdContentRsp adContentRsp, int i10) {
        List<SiteAd> listR = adContentRsp.r();
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listR)) {
            return null;
        }
        ArrayList arrayList = new ArrayList(4);
        String strN = adContentRsp.n();
        for (SiteAd siteAd : listR) {
            List<Ad30> listB = siteAd.b();
            String strA = siteAd.a();
            List<CacheContentStatus> listD = siteAd.d();
            if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listD)) {
                for (CacheContentStatus cacheContentStatus : listD) {
                    if (cacheContentStatus.b() != null && 1 == cacheContentStatus.b().intValue()) {
                        this.f17864b.add(cacheContentStatus.a());
                    }
                }
            }
            if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listB)) {
                for (Ad30 ad30 : listB) {
                    String strA2 = ad30.a();
                    int iB = ad30.b();
                    String strG = ad30.g();
                    if (200 != iB) {
                        lw.b(f17863a, "ad failed, retcode30: %s, slotId: %s.", Integer.valueOf(iB), strA2);
                    }
                    List<Content> listC = ad30.c();
                    if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listC)) {
                        Iterator<Content> it = listC.iterator();
                        while (it.hasNext()) {
                            ContentRecord contentRecordA = tr.a(strA, com.huawei.openalliance.ad.ppskit.constant.aw.fi, strA2, it.next(), 1, strG);
                            if (contentRecordA != null) {
                                contentRecordA.C(strN);
                                contentRecordA.H(adContentRsp.s());
                                contentRecordA.I(adContentRsp.t());
                                arrayList.add(contentRecordA);
                            }
                        }
                    }
                }
            }
            if (!com.huawei.openalliance.ad.ppskit.utils.br.a(siteAd.c())) {
                this.f17865c.addAll(siteAd.c());
            }
        }
        return arrayList;
    }

    public List<String> b() {
        return this.f17865c;
    }

    @Override // com.huawei.openalliance.ad.ppskit.vl
    public List<ContentRecord> b(String str, AdContentRsp adContentRsp, int i10) {
        return null;
    }
}
