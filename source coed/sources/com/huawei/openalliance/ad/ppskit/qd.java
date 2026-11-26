package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.iab.omid.library.huawei.adsession.AdEvents;
import com.iab.omid.library.huawei.adsession.AdSession;
import com.iab.omid.library.huawei.adsession.media.InteractionType;
import com.iab.omid.library.huawei.adsession.media.MediaEvents;
import com.iab.omid.library.huawei.adsession.media.PlayerState;
import com.iab.omid.library.huawei.adsession.media.VastProperties;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class qd extends qc implements qa {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int f17332a = 200;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f17333b = "VideoEventAgent";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static boolean f17334c;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private qh f17337f;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final List<MediaEvents> f17335d = new ArrayList();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final List<AdEvents> f17336e = new ArrayList();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f17338g = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f17339h = 0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private float f17340i = 0.0f;

    static {
        f17334c = qf.a("com.iab.omid.library.huawei.adsession.media.MediaEvents") && qf.a("com.iab.omid.library.huawei.adsession.AdEvents");
    }

    public static boolean f() {
        return f17334c;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void h() {
        if (lw.a()) {
            lw.a(o(), "volumeChangeInner %s", Boolean.valueOf(this.f17338g));
        }
        b(this.f17338g ? 0.0f : 1.0f);
    }

    private String o() {
        return f17333b + hashCode();
    }

    @Override // com.huawei.openalliance.ad.ppskit.qc
    public void a() {
        if (this.f17335d.isEmpty()) {
            lw.c(o(), "firstQuartile, mVideoEventsList isEmpty");
            return;
        }
        try {
            for (MediaEvents mediaEvents : this.f17335d) {
                if (mediaEvents != null) {
                    lw.b(o(), "firstQuartile");
                    mediaEvents.firstQuartile();
                }
            }
        } catch (IllegalStateException unused) {
            lw.b(o(), "firstQuartile, fail");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qz
    public void a(float f10) {
        int iA = qg.a(this.f17340i, f10);
        if (lw.a()) {
            lw.a(o(), "onProgress %s", Integer.valueOf(iA));
        }
        if (iA == 25) {
            this.f17340i = iA;
            a();
        } else if (iA == 50) {
            this.f17340i = iA;
            c();
        } else {
            if (iA != 75) {
                return;
            }
            this.f17340i = iA;
            d();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qc
    public void a(float f10, float f11) {
        if (this.f17335d.isEmpty()) {
            return;
        }
        try {
            for (MediaEvents mediaEvents : this.f17335d) {
                if (mediaEvents != null) {
                    if (lw.a()) {
                        lw.a(o(), "start，duration %s", Float.valueOf(f10));
                    }
                    mediaEvents.start(f10, f11);
                }
            }
        } catch (IllegalStateException unused) {
            lw.b(o(), "start, fail");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qz
    public void a(float f10, boolean z10) {
        this.f17339h = 1;
        this.f17338g = z10;
        a(f10, z10 ? 0.0f : 1.0f);
    }

    @Override // com.huawei.openalliance.ad.ppskit.qa
    public void a(qp qpVar) {
        lw.b(o(), "setAdSessionAgent");
        if (f17334c) {
            if (!(qpVar instanceof pt) || !f()) {
                lw.b(o(), "adsessionAgent is null");
                return;
            }
            pt ptVar = (pt) qpVar;
            Context contextH = ptVar.h();
            if (contextH != null) {
                lw.b(o(), "Set VolumeChange observer");
                qh qhVar = new qh(contextH);
                this.f17337f = qhVar;
                qhVar.a(new qh.b() { // from class: com.huawei.openalliance.ad.ppskit.qd.1
                    @Override // com.huawei.openalliance.ad.ppskit.qh.b
                    public void a() {
                        qd.this.h();
                    }
                });
            }
            List<AdSession> listG = ptVar.g();
            if (listG.isEmpty()) {
                return;
            }
            for (AdSession adSession : listG) {
                if (adSession != null) {
                    this.f17335d.add(MediaEvents.createMediaEvents(adSession));
                    this.f17336e.add(AdEvents.createAdEvents(adSession));
                }
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qc, com.huawei.openalliance.ad.ppskit.qz
    public void a(ra raVar) {
        InteractionType interactionTypeA;
        if (!ra.a() || (interactionTypeA = ra.a(raVar)) == null) {
            return;
        }
        a(interactionTypeA);
    }

    @Override // com.huawei.openalliance.ad.ppskit.qz
    public void a(rb rbVar) {
        PlayerState playerStateA;
        if (!rb.a() || (playerStateA = rb.a(rbVar)) == null) {
            return;
        }
        if (lw.a()) {
            lw.a(o(), "playerStateChange %s", rbVar.toString());
        }
        a(playerStateA);
    }

    @Override // com.huawei.openalliance.ad.ppskit.qc, com.huawei.openalliance.ad.ppskit.qz
    public void a(rd rdVar) {
        VastProperties vastPropertiesB;
        if (rdVar == null || !rd.a() || (vastPropertiesB = rdVar.b()) == null) {
            return;
        }
        a(vastPropertiesB);
    }

    @Override // com.huawei.openalliance.ad.ppskit.qc
    public void a(InteractionType interactionType) {
        if (this.f17335d.isEmpty()) {
            return;
        }
        try {
            for (MediaEvents mediaEvents : this.f17335d) {
                if (mediaEvents != null) {
                    if (lw.a()) {
                        lw.a(o(), "adUserInteraction ");
                    }
                    mediaEvents.adUserInteraction(interactionType);
                }
            }
        } catch (IllegalStateException unused) {
            lw.b(o(), "adUserInteraction, fail");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qc
    public void a(PlayerState playerState) {
        if (this.f17335d.isEmpty()) {
            return;
        }
        try {
            for (MediaEvents mediaEvents : this.f17335d) {
                if (mediaEvents != null) {
                    mediaEvents.playerStateChange(PlayerState.COLLAPSED);
                }
            }
        } catch (IllegalStateException unused) {
            lw.b(o(), "playerStateChange, fail");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qc
    public void a(VastProperties vastProperties) {
        if (this.f17336e.isEmpty()) {
            return;
        }
        try {
            Iterator<AdEvents> it = this.f17336e.iterator();
            while (it.hasNext()) {
                if (it.next() != null && lw.a()) {
                    lw.a(o(), "loaded ");
                }
            }
        } catch (IllegalStateException unused) {
            lw.b(o(), "loaded, fail");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qa
    public void b() {
        this.f17339h = 0;
        if (lw.a()) {
            lw.a(o(), "release ");
        }
        qh qhVar = this.f17337f;
        if (qhVar != null) {
            qhVar.b();
        }
        com.huawei.openalliance.ad.ppskit.utils.by.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.qd.2
            @Override // java.lang.Runnable
            public void run() {
                qd.this.f17335d.clear();
                qd.this.f17336e.clear();
            }
        }, 200L);
    }

    @Override // com.huawei.openalliance.ad.ppskit.qc, com.huawei.openalliance.ad.ppskit.qz
    public void b(float f10) {
        qh qhVar;
        lw.b(o(), "volumeChange %s", Float.valueOf(f10));
        this.f17338g = Math.abs(f10 - 0.0f) < 1.0E-8f;
        if (this.f17335d.isEmpty() || this.f17339h != 1) {
            return;
        }
        try {
            for (MediaEvents mediaEvents : this.f17335d) {
                if (mediaEvents != null && (qhVar = this.f17337f) != null) {
                    if (f10 == -1.0f) {
                        mediaEvents.volumeChange(qhVar.a(this.f17338g));
                    } else {
                        mediaEvents.volumeChange(f10);
                    }
                }
            }
        } catch (IllegalStateException unused) {
            lw.b(o(), "volumeChange, fail");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qc
    public void c() {
        if (this.f17335d.isEmpty()) {
            lw.c(o(), "midpoint, mVideoEventsList isEmpty");
            return;
        }
        try {
            for (MediaEvents mediaEvents : this.f17335d) {
                if (mediaEvents != null) {
                    lw.b(o(), "midpoint ");
                    mediaEvents.midpoint();
                }
            }
        } catch (IllegalStateException unused) {
            lw.b(o(), "midpoint, fail");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qc
    public void d() {
        if (this.f17335d.isEmpty()) {
            lw.c(o(), "thirdQuartile, mVideoEventsList isEmpty");
            return;
        }
        try {
            for (MediaEvents mediaEvents : this.f17335d) {
                if (mediaEvents != null) {
                    lw.b(o(), "thirdQuartile ");
                    mediaEvents.thirdQuartile();
                }
            }
        } catch (IllegalStateException unused) {
            lw.b(o(), "thirdQuartile, fail");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qc
    public void e() {
        if (this.f17336e.isEmpty()) {
            lw.c(o(), "impressionOccurred, mAdEventList isEmpty");
            return;
        }
        try {
            Iterator<AdEvents> it = this.f17336e.iterator();
            while (it.hasNext()) {
                it.next().impressionOccurred();
            }
        } catch (IllegalStateException unused) {
            lw.b(o(), "impressionOccurred, fail");
        }
    }

    public qh g() {
        return this.f17337f;
    }

    @Override // com.huawei.openalliance.ad.ppskit.qc, com.huawei.openalliance.ad.ppskit.qz
    public void i() {
        this.f17340i = 0.0f;
        this.f17339h = 0;
        if (this.f17335d.isEmpty()) {
            return;
        }
        try {
            for (MediaEvents mediaEvents : this.f17335d) {
                if (mediaEvents != null) {
                    if (lw.a()) {
                        lw.a(o(), "complete ");
                    }
                    mediaEvents.complete();
                }
            }
        } catch (IllegalStateException unused) {
            lw.b(o(), "complete, fail");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qc, com.huawei.openalliance.ad.ppskit.qz
    public void j() {
        if (this.f17335d.isEmpty()) {
            return;
        }
        try {
            for (MediaEvents mediaEvents : this.f17335d) {
                if (mediaEvents != null) {
                    if (lw.a()) {
                        lw.a(o(), "bufferStart ");
                    }
                    mediaEvents.bufferStart();
                }
            }
        } catch (IllegalStateException unused) {
            lw.b(o(), "bufferStart, fail");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qc, com.huawei.openalliance.ad.ppskit.qz
    public void k() {
        if (this.f17335d.isEmpty()) {
            return;
        }
        try {
            for (MediaEvents mediaEvents : this.f17335d) {
                if (mediaEvents != null) {
                    if (lw.a()) {
                        lw.a(o(), "bufferFinish ");
                    }
                    mediaEvents.bufferFinish();
                }
            }
        } catch (IllegalStateException unused) {
            lw.b(o(), "bufferFinish, fail");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qc, com.huawei.openalliance.ad.ppskit.qz
    public void l() {
        this.f17339h = 0;
        if (this.f17335d.isEmpty()) {
            lw.c(o(), "skipped, mVideoEventsList isEmpty");
            return;
        }
        try {
            for (MediaEvents mediaEvents : this.f17335d) {
                if (mediaEvents != null) {
                    if (lw.a()) {
                        lw.a(o(), "skipped ");
                    }
                    mediaEvents.skipped();
                }
            }
        } catch (IllegalStateException unused) {
            lw.b(o(), "skipped, fail");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qc, com.huawei.openalliance.ad.ppskit.qz
    public void m() {
        if (this.f17335d.isEmpty() || 1 != this.f17339h) {
            return;
        }
        try {
            this.f17339h = 2;
            for (MediaEvents mediaEvents : this.f17335d) {
                if (mediaEvents != null) {
                    if (lw.a()) {
                        lw.a(o(), "pause ");
                    }
                    mediaEvents.pause();
                }
            }
        } catch (IllegalStateException unused) {
            lw.b(o(), "pause, fail");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qc, com.huawei.openalliance.ad.ppskit.qz
    public void n() {
        this.f17339h = 1;
        if (this.f17335d.isEmpty()) {
            lw.c(o(), "resume, mVideoEventsList isEmpty");
            return;
        }
        try {
            for (MediaEvents mediaEvents : this.f17335d) {
                if (mediaEvents != null) {
                    if (lw.a()) {
                        lw.a(o(), "resume ");
                    }
                    mediaEvents.resume();
                }
            }
        } catch (IllegalStateException unused) {
            lw.b(o(), "resume, fail");
        }
    }
}
