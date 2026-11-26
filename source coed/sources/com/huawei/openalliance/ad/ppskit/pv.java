package com.huawei.openalliance.ad.ppskit;

import com.iab.omid.library.huawei.adsession.AdEvents;
import com.iab.omid.library.huawei.adsession.AdSession;
import com.iab.omid.library.huawei.adsession.media.VastProperties;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class pv extends pw implements qa {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17320a = "DisplayEventAgent";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static boolean f17321b = qf.a("com.iab.omid.library.huawei.adsession.AdEvents");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final List<AdEvents> f17322c = new ArrayList();

    public static boolean a() {
        return f17321b;
    }

    @Override // com.huawei.openalliance.ad.ppskit.qa
    public void a(qp qpVar) {
        if (qpVar instanceof pt) {
            List<AdSession> listG = ((pt) qpVar).g();
            if (listG.isEmpty()) {
                return;
            }
            for (AdSession adSession : listG) {
                if (adSession != null) {
                    this.f17322c.add(AdEvents.createAdEvents(adSession));
                }
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.pw, com.huawei.openalliance.ad.ppskit.qu
    public void a(qy qyVar) {
        VastProperties vastPropertiesF;
        if (qyVar == null || !qy.a() || (vastPropertiesF = qyVar.f()) == null) {
            return;
        }
        a(vastPropertiesF);
    }

    @Override // com.huawei.openalliance.ad.ppskit.pw
    public void a(VastProperties vastProperties) {
        if (this.f17322c.isEmpty()) {
            return;
        }
        try {
            for (AdEvents adEvents : this.f17322c) {
            }
        } catch (IllegalStateException unused) {
            lw.b(f17320a, "loaded, fail");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qa
    public void b() {
        this.f17322c.clear();
    }

    @Override // com.huawei.openalliance.ad.ppskit.pw, com.huawei.openalliance.ad.ppskit.qu
    public void g() {
        if (this.f17322c.isEmpty()) {
            return;
        }
        try {
            Iterator<AdEvents> it = this.f17322c.iterator();
            while (it.hasNext()) {
                it.next().impressionOccurred();
            }
        } catch (IllegalStateException unused) {
            lw.b(f17320a, "impressionOccurred, fail");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.pw, com.huawei.openalliance.ad.ppskit.qu
    public void h() {
        if (this.f17322c.isEmpty()) {
            return;
        }
        try {
            for (AdEvents adEvents : this.f17322c) {
            }
        } catch (IllegalStateException unused) {
            lw.b(f17320a, "loaded, fail");
        }
    }
}
