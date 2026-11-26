package com.huawei.hms.ads;

import android.content.Context;
import com.huawei.openalliance.ad.beans.metadata.MetaData;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.c;
import com.huawei.openalliance.ad.inter.data.d;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class dm implements dn {
    private static long V;

    private Map<String, String> Code(AdContentData adContentData) {
        HashMap map = new HashMap();
        if (adContentData != null && adContentData.S() != null) {
            MetaData metaDataS = adContentData.S();
            String strA = metaDataS.a();
            String strL = metaDataS.L();
            if (strA != null && strL != null) {
                map.put("appId", strA);
                map.put("thirdId", strL);
            }
        }
        return map;
    }

    private void Code(final Context context, final d dVar) {
        long jCode = com.huawei.openalliance.ad.utils.w.Code();
        ex.V("DownloadChecker", "trigger action list lastTime:%s curTime:%s", Long.valueOf(V), Long.valueOf(jCode));
        if (jCode - V < 500) {
            ex.V("DownloadChecker", "trigger action list too frequently");
        } else {
            V = jCode;
            com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.dm.1
                @Override // java.lang.Runnable
                public void run() {
                    dm.this.Code(dVar, context);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(d dVar, Context context) {
        if (dVar == null || context == null) {
            return;
        }
        if (dVar instanceof com.huawei.openalliance.ad.inter.data.m) {
            ex.V("DownloadChecker", "native trigger action list result:%s", Boolean.valueOf(((com.huawei.openalliance.ad.inter.data.m) dVar).B(context, null)));
        } else if (!(dVar instanceof c)) {
            ex.V("DownloadChecker", "not baseAd no need trigger action list");
        } else {
            AdContentData adContentDataM = dVar.m();
            ex.V("DownloadChecker", "trigger action list result:%s", Boolean.valueOf(com.huawei.openalliance.ad.uriaction.r.Code(context, adContentDataM, Code(adContentDataM)).Code()));
        }
    }

    @Override // com.huawei.hms.ads.dn
    public boolean Code(Context context, d dVar, boolean z10) {
        if (context == null || dVar == null) {
            return false;
        }
        if (dVar instanceof com.huawei.openalliance.ad.inter.data.t) {
            return true;
        }
        int iZ = dVar.z();
        ex.Code("DownloadChecker", "api control flag:%s", Integer.valueOf(iZ));
        if (iZ == 0) {
            return true;
        }
        if (iZ != 1) {
            if (iZ != 2) {
                ex.I("DownloadChecker", "invalid apiDownloadFlag value!");
            }
            return false;
        }
        if (z10) {
            Code(context, dVar);
        }
        return false;
    }
}
