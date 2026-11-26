package com.huawei.hms.ads;

import android.content.Context;
import com.iab.omid.library.huawei.adsession.AdSessionContext;
import com.iab.omid.library.huawei.adsession.Partner;
import com.iab.omid.library.huawei.adsession.VerificationScriptResource;
import java.io.IOException;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class hg implements hm {
    private static final String Code = "AdSessionContextWrapper";
    private static boolean I = hb.Code("com.iab.omid.library.huawei.adsession.AdSessionContext");
    private static final String V = "Huawei";
    private Context Z;

    public hg(Context context) {
        this.Z = context;
    }

    public static boolean Code() {
        return I;
    }

    public AdSessionContext Code(hp hpVar, String str) {
        String strCode;
        if (!hb.Code("com.iab.omid.library.huawei.adsession.Partner") || !hb.Code("com.iab.omid.library.huawei.adsession.VerificationScriptResource") || !hb.Code("com.iab.omid.library.huawei.adsession.AdSessionContext")) {
            ex.I(Code, "createNativeAdSessionContext, not available ");
            return null;
        }
        List<VerificationScriptResource> listV = hpVar.V();
        if (listV.isEmpty()) {
            return null;
        }
        try {
            strCode = com.huawei.openalliance.ad.utils.ax.Code("openmeasure/omsdk-v1.js", this.Z);
        } catch (IOException e10) {
            ex.I(Code, "getNativeAdSession: " + com.huawei.openalliance.ad.utils.bf.Code(e10.getMessage()));
            strCode = null;
        }
        if (strCode == null) {
            return null;
        }
        return AdSessionContext.createNativeAdSessionContext(Partner.createPartner(V, "13.4.66.300"), strCode, listV, str, (String) null);
    }
}
