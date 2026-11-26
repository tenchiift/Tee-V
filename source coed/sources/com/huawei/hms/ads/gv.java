package com.huawei.hms.ads;

import com.huawei.openalliance.ad.inter.data.AdContentData;

/* JADX INFO: loaded from: classes3.dex */
public class gv {
    public static gw Code(AdContentData adContentData) {
        if (adContentData == null) {
            return new gu();
        }
        if (adContentData.s() != null || (adContentData.t() != null && "video/mp4".equals(adContentData.t().Code()))) {
            if (gz.C()) {
                return new gz();
            }
        } else if (gr.Code()) {
            return new gr();
        }
        return new gu();
    }
}
