package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class sy implements tl {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17706a = "ApiProcessor";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private a f17707b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private String f17708c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Context f17709d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f17710e = false;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f17711f = false;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f17712g = false;

    public interface a {
        void a(int i10, int i11);

        void a(int i10, int i11, boolean z10);

        void a(int i10, Map<String, List<AdContentData>> map);

        void a(Map<String, List<AdContentData>> map, Map<String, List<AdContentData>> map2);
    }

    public sy(Context context, String str, a aVar) {
        this.f17709d = context;
        this.f17707b = aVar;
        this.f17708c = str;
    }

    private void a(final int i10, AdContentRsp adContentRsp) {
        lw.a(f17706a, "parsePlacementAds");
        tb.a(this.f17709d, new vm() { // from class: com.huawei.openalliance.ad.ppskit.sy.1
            @Override // com.huawei.openalliance.ad.ppskit.vm
            public void a(int i11) {
                sy.this.f17707b.a(i10, i11);
            }

            @Override // com.huawei.openalliance.ad.ppskit.vm
            public void a(Map<String, List<AdContentData>> map, Map<String, List<AdContentData>> map2) {
                sy.this.f17707b.a(map, map2);
            }
        }, false).a(this.f17708c, adContentRsp);
    }

    private void a(int i10, AdContentRsp adContentRsp, long j) {
        if (i10 != 3) {
            if (i10 == 7) {
                c(i10, adContentRsp);
                return;
            }
            if (i10 != 9) {
                if (i10 == 60) {
                    a(i10, adContentRsp);
                    return;
                } else if (i10 == 12) {
                    b(i10, adContentRsp);
                    return;
                } else if (i10 != 13) {
                    return;
                }
            }
        }
        b(i10, adContentRsp, j);
    }

    private void b(final int i10, AdContentRsp adContentRsp) {
        lw.a(f17706a, "parseInterstitialAds");
        new tm(this.f17709d, new tm.a() { // from class: com.huawei.openalliance.ad.ppskit.sy.2
            @Override // com.huawei.openalliance.ad.ppskit.tm.a
            public void a(int i11) {
                sy.this.f17707b.a(i10, i11);
            }

            @Override // com.huawei.openalliance.ad.ppskit.tm.a
            public void a(Map<String, List<AdContentData>> map) {
                sy.this.f17707b.a(i10, map);
            }
        }).a(this.f17708c, adContentRsp);
    }

    private void b(final int i10, AdContentRsp adContentRsp, long j) {
        lw.a(f17706a, "parseNativeAds");
        tq tqVar = new tq(this.f17709d, new tq.a() { // from class: com.huawei.openalliance.ad.ppskit.sy.4
            @Override // com.huawei.openalliance.ad.ppskit.tq.a
            public void a(int i11, boolean z10) {
                sy.this.f17707b.a(i10, i11);
            }

            @Override // com.huawei.openalliance.ad.ppskit.tq.a
            public void a(List<String> list) {
            }

            @Override // com.huawei.openalliance.ad.ppskit.tq.a
            public void a(Map<String, List<AdContentData>> map) {
                sy.this.f17707b.a(i10, map);
            }
        });
        tqVar.a(this.f17710e);
        tqVar.c(this.f17711f);
        tqVar.b(this.f17712g);
        tqVar.a(i10);
        tqVar.e(true);
        tqVar.a(this.f17708c, adContentRsp, j);
    }

    private void c(final int i10, AdContentRsp adContentRsp) {
        lw.a(f17706a, "parseRewardAds");
        new ta(this.f17709d, new ta.a() { // from class: com.huawei.openalliance.ad.ppskit.sy.3
            @Override // com.huawei.openalliance.ad.ppskit.ta.a
            public void a(int i11) {
                sy.this.f17707b.a(i10, i11);
            }

            @Override // com.huawei.openalliance.ad.ppskit.ta.a
            public void a(Map<String, List<AdContentData>> map) {
                if (map == null || map.isEmpty()) {
                    sy.this.f17707b.a(i10, 204);
                } else {
                    sy.this.f17707b.a(i10, map);
                }
            }
        }).a(this.f17708c, adContentRsp);
    }

    @Override // com.huawei.openalliance.ad.ppskit.tl
    public void a(Map<Integer, AdContentRsp> map, long j) {
        lw.b(f17706a, "api parser");
        if (map.isEmpty()) {
            return;
        }
        for (Map.Entry<Integer, AdContentRsp> entry : map.entrySet()) {
            Integer key = entry.getKey();
            int iIntValue = key.intValue();
            lw.a(f17706a, "adType: %d", key);
            a(iIntValue, entry.getValue(), j);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.tl
    public void a(boolean z10) {
        this.f17710e = z10;
    }

    public boolean a() {
        return this.f17710e;
    }

    @Override // com.huawei.openalliance.ad.ppskit.tl
    public void b(boolean z10) {
        this.f17711f = z10;
    }

    public boolean b() {
        return this.f17711f;
    }

    @Override // com.huawei.openalliance.ad.ppskit.tl
    public void c(boolean z10) {
        this.f17712g = z10;
    }
}
