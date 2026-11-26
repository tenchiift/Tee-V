package com.huawei.hms.ads;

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
public class gz extends gy implements gw {
    public static final int Code = 200;
    private static boolean I = false;
    private static final String V = "VideoEventAgent";
    private hd C;
    private final List<MediaEvents> Z = new ArrayList();
    private final List<AdEvents> B = new ArrayList();
    private boolean S = false;
    private int F = 0;
    private float D = 0.0f;
    private boolean L = false;

    static {
        I = hb.Code("com.iab.omid.library.huawei.adsession.media.MediaEvents") && hb.Code("com.iab.omid.library.huawei.adsession.AdEvents");
    }

    public static boolean C() {
        return I;
    }

    private String D() {
        return V + hashCode();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void F() {
        if (ex.Code()) {
            ex.Code(D(), "volumeChangeInner %s", Boolean.valueOf(this.S));
        }
        V(this.S ? 0.0f : 1.0f);
    }

    @Override // com.huawei.hms.ads.gy
    public void B() {
        if (this.B.isEmpty()) {
            ex.I(D(), "impressionOccurred, mAdEventList isEmpty");
            return;
        }
        try {
            Iterator<AdEvents> it = this.B.iterator();
            while (it.hasNext()) {
                it.next().impressionOccurred();
            }
        } catch (IllegalStateException unused) {
            ex.V(D(), "impressionOccurred, fail");
        }
    }

    @Override // com.huawei.hms.ads.gy
    public void Code() {
        if (this.Z.isEmpty()) {
            ex.I(D(), "firstQuartile, mVideoEventsList isEmpty");
            return;
        }
        try {
            for (MediaEvents mediaEvents : this.Z) {
                if (mediaEvents != null) {
                    ex.V(D(), "firstQuartile");
                    mediaEvents.firstQuartile();
                }
            }
        } catch (IllegalStateException unused) {
            ex.V(D(), "firstQuartile, fail");
        }
    }

    @Override // com.huawei.hms.ads.hv
    public void Code(float f10) {
        int iCode = hc.Code(this.D, f10);
        if (ex.Code()) {
            ex.Code(D(), "onProgress %s", Integer.valueOf(iCode));
        }
        if (iCode == 25) {
            this.D = iCode;
            Code();
        } else if (iCode == 50) {
            this.D = iCode;
            I();
        } else {
            if (iCode != 75) {
                return;
            }
            this.D = iCode;
            Z();
        }
    }

    @Override // com.huawei.hms.ads.gy
    public void Code(float f10, float f11) {
        if (this.Z.isEmpty()) {
            return;
        }
        try {
            for (MediaEvents mediaEvents : this.Z) {
                if (mediaEvents != null) {
                    if (ex.Code()) {
                        ex.Code(D(), "start，duration %s", Float.valueOf(f10));
                    }
                    mediaEvents.start(f10, f11);
                }
            }
        } catch (IllegalStateException unused) {
            ex.V(D(), "start, fail");
        }
    }

    @Override // com.huawei.hms.ads.hv
    public void Code(float f10, boolean z10) {
        this.F = 1;
        this.S = z10;
        Code(f10, z10 ? 0.0f : 1.0f);
    }

    @Override // com.huawei.hms.ads.gw
    public void Code(hl hlVar) {
        String strD;
        String str;
        if (I) {
            if ((hlVar instanceof gp) && C()) {
                gp gpVar = (gp) hlVar;
                Context contextI = gpVar.I();
                if (contextI != null) {
                    ex.V(D(), "Set VolumeChange observer");
                    hd hdVar = new hd(contextI);
                    this.C = hdVar;
                    hdVar.Code(new hd.b() { // from class: com.huawei.hms.ads.gz.1
                        @Override // com.huawei.hms.ads.hd.b
                        public void Code() {
                            gz.this.F();
                        }
                    });
                }
                List<AdSession> listV = gpVar.V();
                if (!listV.isEmpty()) {
                    for (AdSession adSession : listV) {
                        if (adSession != null) {
                            if (ex.Code()) {
                                ex.Code(D(), "setAdSessionAgent, add mVideoEventsList ");
                            }
                            this.Z.add(MediaEvents.createMediaEvents(adSession));
                            this.B.add(AdEvents.createAdEvents(adSession));
                        }
                    }
                    return;
                }
                strD = D();
                str = "adSessionList is empty";
            } else {
                strD = D();
                str = "adsessionAgent is null";
            }
            ex.V(strD, str);
        }
    }

    @Override // com.huawei.hms.ads.gy, com.huawei.hms.ads.hv
    public void Code(hw hwVar) {
        InteractionType interactionTypeCode;
        if (!hw.Code() || (interactionTypeCode = hw.Code(hwVar)) == null) {
            return;
        }
        Code(interactionTypeCode);
    }

    @Override // com.huawei.hms.ads.hv
    public void Code(hx hxVar) {
        PlayerState playerStateCode;
        if (!hx.Code() || (playerStateCode = hx.Code(hxVar)) == null) {
            return;
        }
        if (ex.Code()) {
            ex.Code(D(), "playerStateChange %s", hxVar.toString());
        }
        Code(playerStateCode);
    }

    @Override // com.huawei.hms.ads.gy, com.huawei.hms.ads.hv
    public void Code(hz hzVar) {
        VastProperties vastPropertiesV;
        if (hzVar == null || !hz.Code() || (vastPropertiesV = hzVar.V()) == null) {
            return;
        }
        Code(vastPropertiesV);
    }

    @Override // com.huawei.hms.ads.gy
    public void Code(InteractionType interactionType) {
        if (this.Z.isEmpty()) {
            return;
        }
        try {
            for (MediaEvents mediaEvents : this.Z) {
                if (mediaEvents != null) {
                    if (ex.Code()) {
                        ex.Code(D(), "adUserInteraction ");
                    }
                    mediaEvents.adUserInteraction(interactionType);
                }
            }
        } catch (IllegalStateException unused) {
            ex.V(D(), "adUserInteraction, fail");
        }
    }

    @Override // com.huawei.hms.ads.gy
    public void Code(PlayerState playerState) {
        if (this.Z.isEmpty()) {
            return;
        }
        try {
            for (MediaEvents mediaEvents : this.Z) {
                if (mediaEvents != null) {
                    mediaEvents.playerStateChange(PlayerState.COLLAPSED);
                }
            }
        } catch (IllegalStateException unused) {
            ex.V(D(), "playerStateChange, fail");
        }
    }

    @Override // com.huawei.hms.ads.gy
    public void Code(VastProperties vastProperties) {
        if (this.B.isEmpty()) {
            return;
        }
        try {
            Iterator<AdEvents> it = this.B.iterator();
            while (it.hasNext()) {
                if (it.next() != null && ex.Code()) {
                    ex.Code(D(), "loaded ");
                }
            }
        } catch (IllegalStateException unused) {
            ex.V(D(), "loaded, fail");
        }
    }

    @Override // com.huawei.hms.ads.gy
    public void I() {
        if (this.Z.isEmpty()) {
            ex.I(D(), "midpoint, mVideoEventsList isEmpty");
            return;
        }
        try {
            for (MediaEvents mediaEvents : this.Z) {
                if (mediaEvents != null) {
                    ex.V(D(), "midpoint ");
                    mediaEvents.midpoint();
                }
            }
        } catch (IllegalStateException unused) {
            ex.V(D(), "midpoint, fail");
        }
    }

    public hd S() {
        return this.C;
    }

    @Override // com.huawei.hms.ads.gw
    public void V() {
        if (ex.Code()) {
            ex.Code(D(), "release ");
        }
        this.F = 0;
        hd hdVar = this.C;
        if (hdVar != null) {
            hdVar.V();
        }
        com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.gz.2
            @Override // java.lang.Runnable
            public void run() {
                gz.this.Z.clear();
                gz.this.B.clear();
            }
        }, 200L);
    }

    @Override // com.huawei.hms.ads.gy, com.huawei.hms.ads.hv
    public void V(float f10) {
        hd hdVar;
        ex.V(D(), "volumeChange %s", Float.valueOf(f10));
        this.S = Math.abs(f10 - 0.0f) < 1.0E-8f;
        if (this.Z.isEmpty() || this.F != 1) {
            return;
        }
        try {
            for (MediaEvents mediaEvents : this.Z) {
                if (mediaEvents != null && (hdVar = this.C) != null) {
                    if (f10 == -1.0f) {
                        mediaEvents.volumeChange(hdVar.Code(this.S));
                    } else {
                        mediaEvents.volumeChange(f10);
                    }
                }
            }
        } catch (IllegalStateException unused) {
            ex.V(D(), "volumeChange, fail");
        }
    }

    @Override // com.huawei.hms.ads.hv
    public void V(boolean z10) {
        this.L = z10;
    }

    @Override // com.huawei.hms.ads.gy
    public void Z() {
        if (this.Z.isEmpty()) {
            ex.I(D(), "thirdQuartile, mVideoEventsList isEmpty");
            return;
        }
        try {
            for (MediaEvents mediaEvents : this.Z) {
                if (mediaEvents != null) {
                    ex.V(D(), "thirdQuartile ");
                    mediaEvents.thirdQuartile();
                }
            }
        } catch (IllegalStateException unused) {
            ex.V(D(), "thirdQuartile, fail");
        }
    }

    @Override // com.huawei.hms.ads.gy, com.huawei.hms.ads.hv
    public void a() {
        this.D = 0.0f;
        this.F = 0;
        if (this.Z.isEmpty()) {
            return;
        }
        try {
            for (MediaEvents mediaEvents : this.Z) {
                if (mediaEvents != null) {
                    if (ex.Code()) {
                        ex.Code(D(), "complete ");
                    }
                    mediaEvents.complete();
                }
            }
        } catch (IllegalStateException unused) {
            ex.V(D(), "complete, fail");
        }
    }

    @Override // com.huawei.hms.ads.gy, com.huawei.hms.ads.hv
    public void b() {
        if (this.Z.isEmpty()) {
            return;
        }
        try {
            for (MediaEvents mediaEvents : this.Z) {
                if (mediaEvents != null) {
                    if (ex.Code()) {
                        ex.Code(D(), "bufferStart ");
                    }
                    mediaEvents.bufferStart();
                }
            }
        } catch (IllegalStateException unused) {
            ex.V(D(), "bufferStart, fail");
        }
    }

    @Override // com.huawei.hms.ads.gy, com.huawei.hms.ads.hv
    public void c() {
        if (this.Z.isEmpty()) {
            return;
        }
        try {
            for (MediaEvents mediaEvents : this.Z) {
                if (mediaEvents != null) {
                    if (ex.Code()) {
                        ex.Code(D(), "bufferFinish ");
                    }
                    mediaEvents.bufferFinish();
                }
            }
        } catch (IllegalStateException unused) {
            ex.V(D(), "bufferFinish, fail");
        }
    }

    @Override // com.huawei.hms.ads.gy, com.huawei.hms.ads.hv
    public void d() {
        if (!this.L) {
            this.F = 0;
        }
        if (this.Z.isEmpty()) {
            ex.I(D(), "skipped, mVideoEventsList isEmpty");
            return;
        }
        try {
            for (MediaEvents mediaEvents : this.Z) {
                if (mediaEvents != null) {
                    if (ex.Code()) {
                        ex.Code(D(), "skipped ");
                    }
                    mediaEvents.skipped();
                }
            }
        } catch (IllegalStateException unused) {
            ex.V(D(), "skipped, fail");
        }
    }

    @Override // com.huawei.hms.ads.gy, com.huawei.hms.ads.hv
    public void e() {
        if (this.Z.isEmpty() || 1 != this.F) {
            return;
        }
        try {
            this.F = 2;
            for (MediaEvents mediaEvents : this.Z) {
                if (mediaEvents != null) {
                    if (ex.Code()) {
                        ex.Code(D(), "pause ");
                    }
                    mediaEvents.pause();
                }
            }
        } catch (IllegalStateException unused) {
            ex.V(D(), "pause, fail");
        }
    }

    @Override // com.huawei.hms.ads.gy, com.huawei.hms.ads.hv
    public void f() {
        this.F = 1;
        if (this.Z.isEmpty()) {
            ex.I(D(), "resume, mVideoEventsList isEmpty");
            return;
        }
        try {
            for (MediaEvents mediaEvents : this.Z) {
                if (mediaEvents != null) {
                    if (ex.Code()) {
                        ex.Code(D(), "resume ");
                    }
                    mediaEvents.resume();
                }
            }
        } catch (IllegalStateException unused) {
            ex.V(D(), "resume, fail");
        }
    }
}
