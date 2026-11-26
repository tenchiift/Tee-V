package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.VideoInfo;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.inter.data.MaterialClickInfo;
import com.huawei.openalliance.ad.ppskit.inter.data.c;
import com.huawei.openalliance.ad.ppskit.uriaction.j;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.views.PPSRewardView;
import java.io.File;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class sg extends nx implements sr {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f17547b = "RewardAdPresenter";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f17548c = 5000;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f17549d = 25;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Context f17550e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private c f17551f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private com.huawei.openalliance.ad.ppskit.inter.listeners.g f17552g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private ao f17553h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private aw f17554i;
    private boolean j = false;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private boolean f17555k = false;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private int f17556l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private int f17557m;

    public sg(Context context, yf yfVar) {
        this.f17550e = context;
        a(yfVar);
        this.f17553h = new ao(context);
        this.f17554i = new aw(context);
    }

    private void a(xe xeVar, int i10, MaterialClickInfo materialClickInfo) {
        ul.a aVar = new ul.a();
        aVar.a(xeVar.d()).a(Integer.valueOf(i10)).a(materialClickInfo);
        th.a(this.f17550e, this.f17192a, dh.a(f()), aVar.a());
    }

    private boolean d(String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        str.getClass();
        switch (str) {
            case "127":
            case "128":
            case "129":
            case "130":
                return true;
            default:
                return false;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.sr
    public int a(ContentRecord contentRecord, int i10) {
        int iE = (contentRecord == null || contentRecord.d() == null) ? 2 : contentRecord.d().E();
        if (!a(contentRecord) || iE < 1 || iE > 5 || ((iE == 1 || iE == 5) && (contentRecord == null || contentRecord.P() == null || TextUtils.isEmpty(contentRecord.P().getIconUrl())))) {
            return 2;
        }
        lw.b(f17547b, "request orientation %s", Integer.valueOf(i10));
        if (dh.a(i10) || iE == 1) {
            return iE;
        }
        return 2;
    }

    @Override // com.huawei.openalliance.ad.ppskit.sr
    public void a() {
        th.b(this.f17550e, this.f17192a);
    }

    @Override // com.huawei.openalliance.ad.ppskit.sr
    public void a(int i10, MaterialClickInfo materialClickInfo) {
        ul.a aVar = new ul.a();
        aVar.a("web").a(Integer.valueOf(i10)).a(materialClickInfo);
        th.a(this.f17550e, this.f17192a, dh.a(f()), aVar.a());
    }

    @Override // com.huawei.openalliance.ad.ppskit.sr
    public void a(long j, int i10) {
        th.a(this.f17550e, this.f17192a, Long.valueOf(j), Integer.valueOf(i10));
    }

    @Override // com.huawei.openalliance.ad.ppskit.sr
    public void a(long j, int i10, int i11, int i12) {
        tg tgVar = new tg();
        tgVar.b(Integer.valueOf(i11));
        tgVar.a(Integer.valueOf(i12));
        th.a(this.f17550e, this.f17192a, Long.valueOf(j), Integer.valueOf(i10), tgVar);
    }

    @Override // com.huawei.openalliance.ad.ppskit.sr
    public void a(long j, int i10, Integer num) {
        String strG = g();
        c cVar = this.f17551f;
        if (cVar != null) {
            lw.a(f17547b, "slotId: %s, contentId: %s, slot pos: %s", cVar.s(), this.f17551f.c(), strG);
        }
        th.a(this.f17550e, this.f17192a, Long.valueOf(j), Integer.valueOf(i10), num, "", strG);
    }

    @Override // com.huawei.openalliance.ad.ppskit.sr
    public void a(c cVar, ContentRecord contentRecord) {
        this.f17551f = cVar;
        this.f17192a = contentRecord;
    }

    @Override // com.huawei.openalliance.ad.ppskit.sr
    public void a(com.huawei.openalliance.ad.ppskit.inter.listeners.g gVar) {
        this.f17552g = gVar;
    }

    @Override // com.huawei.openalliance.ad.ppskit.sr
    public void a(PPSRewardView pPSRewardView) {
        long jD = com.huawei.openalliance.ad.ppskit.utils.ay.d();
        String strValueOf = String.valueOf(jD);
        if (pPSRewardView.getRewardAd() != null) {
            pPSRewardView.getRewardAd().f(false);
            pPSRewardView.getRewardAd().b(false);
            pPSRewardView.getRewardAd().a(strValueOf);
            pPSRewardView.getRewardAd().a(jD);
        }
        a(strValueOf);
        a(jD);
        if (pPSRewardView.getRewardVideoView() != null) {
            pPSRewardView.getRewardVideoView().a(strValueOf);
            pPSRewardView.getRewardVideoView().a(jD);
        }
        if (pPSRewardView.getEndCardView() != null) {
            pPSRewardView.getEndCardView().a(strValueOf);
            pPSRewardView.getEndCardView().a(jD);
        }
        c();
    }

    @Override // com.huawei.openalliance.ad.ppskit.sr
    public void a(String str) {
        ContentRecord contentRecord = this.f17192a;
        if (contentRecord == null) {
            return;
        }
        contentRecord.c(str);
    }

    @Override // com.huawei.openalliance.ad.ppskit.sr
    public void a(String str, int i10, MaterialClickInfo materialClickInfo) {
        c cVar = this.f17551f;
        if (cVar == null) {
            return;
        }
        cVar.c(true);
        lw.a(f17547b, "begin to deal click");
        HashMap map = new HashMap();
        map.put("appId", this.f17551f.v());
        map.put("thirdId", this.f17551f.w());
        xe xeVarA = com.huawei.openalliance.ad.ppskit.uriaction.p.a(this.f17550e, this.f17192a, (Map<String, String>) map, true);
        if (xeVarA instanceof j) {
            xeVarA.b(false);
        }
        if (xeVarA.a()) {
            a(xeVarA, i10, materialClickInfo);
            com.huawei.openalliance.ad.ppskit.inter.listeners.g gVar = this.f17552g;
            if (gVar != null) {
                gVar.b();
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.sr
    public void a(String str, ContentRecord contentRecord, int i10) {
        this.f17553h.a(str, contentRecord, i10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.sr
    public void a(String str, MaterialClickInfo materialClickInfo) {
        a(str, 7, materialClickInfo);
    }

    @Override // com.huawei.openalliance.ad.ppskit.sr
    public void a(boolean z10) {
        th.a(this.f17550e, this.f17192a, 0, 0, (List<String>) null, Boolean.valueOf(z10));
    }

    @Override // com.huawei.openalliance.ad.ppskit.sr
    public boolean a(ContentRecord contentRecord) {
        if (contentRecord == null) {
            return false;
        }
        return com.huawei.openalliance.ad.ppskit.utils.bn.a(contentRecord.x());
    }

    @Override // com.huawei.openalliance.ad.ppskit.sr
    public boolean a(String str, int i10) {
        if (TextUtils.isEmpty(str) || de.i(str)) {
            this.f17557m = 0;
            return false;
        }
        if (this.f17556l == i10) {
            this.f17557m++;
        } else {
            this.f17557m = 0;
            this.f17556l = i10;
        }
        return this.f17557m > 25;
    }

    @Override // com.huawei.openalliance.ad.ppskit.sr
    public void b() {
    }

    @Override // com.huawei.openalliance.ad.ppskit.sr
    public void b(long j, int i10) {
        ContentRecord contentRecord;
        if (this.j && this.f17555k) {
            return;
        }
        if (i10 == -2) {
            this.f17555k = true;
        } else {
            this.j = true;
        }
        ao aoVar = this.f17553h;
        if (aoVar == null || (contentRecord = this.f17192a) == null) {
            return;
        }
        this.j = true;
        aoVar.a(contentRecord, j, i10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.sr
    public void b(String str) {
        if (!d(str)) {
            lw.c(f17547b, "invalid parameter");
            return;
        }
        lw.b(f17547b, "report Type is " + str);
        this.f17554i.b(this.f17192a, str);
    }

    @Override // com.huawei.openalliance.ad.ppskit.sr
    public void b(boolean z10) {
        th.a(this.f17550e, this.f17192a, z10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.sr
    public boolean b(ContentRecord contentRecord) {
        return contentRecord != null && contentRecord.d() != null && "1".equals(contentRecord.aa()) && "4".equals(contentRecord.d().A());
    }

    @Override // com.huawei.openalliance.ad.ppskit.sr
    public void c() {
        th.a(this.f17550e, this.f17192a);
    }

    @Override // com.huawei.openalliance.ad.ppskit.sr
    public void c(final String str) {
        if (TextUtils.isEmpty(str) || de.i(str)) {
            return;
        }
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.sg.2
            @Override // java.lang.Runnable
            public void run() {
                File file = new File(str);
                if (com.huawei.openalliance.ad.ppskit.utils.ao.a(file)) {
                    VideoInfo videoInfoO = sg.this.f17192a == null ? null : sg.this.f17192a.O();
                    if (videoInfoO == null || !com.huawei.openalliance.ad.ppskit.utils.ao.a(videoInfoO.h(), file)) {
                        lw.b(sg.f17547b, "delete invalid cacheFile.");
                        com.huawei.openalliance.ad.ppskit.utils.ao.a(sg.this.f17550e, str, com.huawei.openalliance.ad.ppskit.constant.aw.hr);
                        com.huawei.openalliance.ad.ppskit.utils.ao.a(sg.this.f17550e, str, com.huawei.openalliance.ad.ppskit.constant.aw.hs);
                    }
                }
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.sr
    public void d() {
        com.huawei.openalliance.ad.ppskit.utils.r.b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.sg.1
            @Override // java.lang.Runnable
            public void run() {
                VideoInfo videoInfoO = sg.this.f17192a.O();
                lw.b(sg.f17547b, "online stream error, cache file:%s", com.huawei.openalliance.ad.ppskit.utils.dp.a(videoInfoO.a()));
                ix ixVar = new ix(videoInfoO.a(), videoInfoO.d(), videoInfoO.j() == 0, videoInfoO.h(), null, true, 1, sg.this.f17192a.h(), sg.this.f17192a.g(), 7, false);
                ixVar.a(com.huawei.openalliance.ad.ppskit.constant.aw.hs);
                iz.a(sg.this.f17550e.getApplicationContext()).a(ixVar);
            }
        });
    }
}
