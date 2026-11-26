package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.applovin.impl.mediation.ads.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class tv extends tb {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f17957e = "PlacementPreloadProcessor";

    public tv(Context context, vm vmVar) {
        super(context, vmVar);
    }

    @Override // com.huawei.openalliance.ad.ppskit.tb
    public void b(String str, AdContentRsp adContentRsp) {
        if (adContentRsp == null) {
            this.f17755c.a(499);
            lw.c(f17957e, "response is null");
            return;
        }
        Map<String, List<AdContentData>> mapB = b(str, adContentRsp.h());
        if (mapB.isEmpty()) {
            this.f17755c.a(800);
        } else {
            this.f17755c.a(null, mapB);
        }
        kl klVarA = com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f17754b);
        long jBn = klVarA.bn(str);
        long jBc = ((long) klVarA.bc(str)) * 60000;
        if (System.currentTimeMillis() - jBn < jBc) {
            StringBuilder sbD = d.d("AR Preload request time limit, timeInter=", jBc, ", lastTime=");
            sbD.append(jBn);
            sbD.append(" callerPkg: ");
            sbD.append(str);
            lw.b(f17957e, sbD.toString());
            return;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        klVarA.h(str, jCurrentTimeMillis);
        sx sxVar = new sx(this.f17754b);
        sxVar.a(this.f17756d);
        sxVar.a(str, adContentRsp, (vl) new eg.a(this.f17756d), 60, jCurrentTimeMillis, true);
    }
}
