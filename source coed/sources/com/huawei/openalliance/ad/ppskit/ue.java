package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ApkInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Content;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;

/* JADX INFO: loaded from: classes3.dex */
public class ue extends ug {
    public ue(Context context) {
        super(context);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ug
    public String a() {
        return "AppPromoteAdFilter";
    }

    @Override // com.huawei.openalliance.ad.ppskit.ug
    public boolean a(Content content) {
        MetaData metaDataC = content.c();
        if (metaDataC == null) {
            lw.c(a(), "metaData is null");
            return false;
        }
        String strL = metaDataC.l();
        ApkInfo apkInfoP = metaDataC.p();
        return com.huawei.openalliance.ad.ppskit.utils.n.a(this.f18017a, strL, apkInfoP == null ? null : apkInfoP.a()) == null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.ug, com.huawei.openalliance.ad.ppskit.uj
    public int b() {
        return 2;
    }
}
