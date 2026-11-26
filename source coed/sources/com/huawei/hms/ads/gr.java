package com.huawei.hms.ads;

import com.iab.omid.library.huawei.adsession.AdEvents;
import com.iab.omid.library.huawei.adsession.AdSession;
import com.iab.omid.library.huawei.adsession.media.VastProperties;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class gr extends gs implements gw {
    private static final String Code = "DisplayEventAgent";
    private static boolean V = hb.Code("com.iab.omid.library.huawei.adsession.AdEvents");
    private final List<AdEvents> I = new ArrayList();

    public static boolean Code() {
        return V;
    }

    @Override // com.huawei.hms.ads.gw
    public void Code(hl hlVar) {
        if (hlVar instanceof gp) {
            List<AdSession> listV = ((gp) hlVar).V();
            if (listV.isEmpty()) {
                return;
            }
            for (AdSession adSession : listV) {
                if (adSession != null) {
                    this.I.add(AdEvents.createAdEvents(adSession));
                }
            }
        }
    }

    @Override // com.huawei.hms.ads.gs, com.huawei.hms.ads.hq
    public void Code(hu huVar) {
        VastProperties vastPropertiesC;
        ex.V(Code, "load vastPropertiesWrapper");
        if (huVar == null || !hu.Code() || (vastPropertiesC = huVar.C()) == null) {
            return;
        }
        Code(vastPropertiesC);
    }

    @Override // com.huawei.hms.ads.gs
    public void Code(VastProperties vastProperties) {
        if (this.I.isEmpty()) {
            return;
        }
        try {
            for (AdEvents adEvents : this.I) {
            }
        } catch (IllegalStateException unused) {
            ex.V(Code, "loaded, fail");
        }
    }

    @Override // com.huawei.hms.ads.gs, com.huawei.hms.ads.hq
    public void D() {
        if (this.I.isEmpty()) {
            ex.I(Code, "impressionOccurred, mAdEventList isEmpty");
            return;
        }
        try {
            Iterator<AdEvents> it = this.I.iterator();
            while (it.hasNext()) {
                it.next().impressionOccurred();
            }
        } catch (IllegalStateException unused) {
            ex.V(Code, "impressionOccurred, fail");
        }
    }

    @Override // com.huawei.hms.ads.gs, com.huawei.hms.ads.hq
    public void L() {
        String str;
        ex.V(Code, "load");
        if (this.I.isEmpty()) {
            str = "load, AdEventList isEmpty";
        } else {
            try {
                for (AdEvents adEvents : this.I) {
                }
                return;
            } catch (IllegalStateException unused) {
                str = "loaded, fail";
            }
        }
        ex.V(Code, str);
    }

    @Override // com.huawei.hms.ads.gw
    public void V() {
        this.I.clear();
    }
}
