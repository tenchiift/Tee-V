package com.huawei.hms.ads;

import com.iab.omid.library.huawei.adsession.AdSessionConfiguration;

/* JADX INFO: loaded from: classes3.dex */
public class hf implements hm {
    private static boolean Code = hb.Code("com.iab.omid.library.huawei.adsession.AdSessionConfiguration");
    private static final String V = "AdSessionConfiguration";
    private AdSessionConfiguration I;

    private hf(hi hiVar, hn hnVar, ho hoVar, ho hoVar2, boolean z10) {
        this.I = null;
        if (hi.Code() && hn.Code() && ho.Code()) {
            this.I = AdSessionConfiguration.createAdSessionConfiguration(hi.Code(hiVar), hn.Code(hnVar), ho.Code(hoVar), ho.Code(hoVar2), z10);
        }
    }

    public static hf Code(hi hiVar, hn hnVar, ho hoVar, ho hoVar2, boolean z10) {
        if (Code) {
            return new hf(hiVar, hnVar, hoVar, hoVar2, z10);
        }
        return null;
    }

    public static boolean Code() {
        return Code;
    }

    public AdSessionConfiguration V() {
        return this.I;
    }
}
