package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;

/* JADX INFO: loaded from: classes3.dex */
public class pz {
    public static qa a(AdContentData adContentData) {
        if (adContentData == null || adContentData.e() == null) {
            return new py();
        }
        if (adContentData.e().b() != null || (adContentData.e().s() != null && "video/mp4".equals(adContentData.e().s().a()))) {
            if (qd.f()) {
                return new qd();
            }
        } else if (pv.a()) {
            return new pv();
        }
        return new py();
    }
}
