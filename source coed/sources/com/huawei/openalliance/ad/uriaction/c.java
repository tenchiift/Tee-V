package com.huawei.openalliance.ad.uriaction;

import android.content.Context;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.jh;
import com.huawei.openalliance.ad.beans.metadata.ApkInfo;
import com.huawei.openalliance.ad.beans.metadata.MetaData;
import com.huawei.openalliance.ad.inter.data.AdContentData;

/* JADX INFO: loaded from: classes3.dex */
public class c extends q {
    private static final String Code = "AppEnterAction";

    public c(Context context, AdContentData adContentData) {
        super(context, adContentData);
    }

    @Override // com.huawei.openalliance.ad.uriaction.q
    public boolean Code() {
        ApkInfo apkInfoD;
        ex.V(Code, "handle app enter action");
        MetaData metaDataS = this.Z.S();
        if (!((metaDataS == null || (apkInfoD = metaDataS.d()) == null) ? false : com.huawei.openalliance.ad.utils.f.I(this.I, apkInfoD.Code()))) {
            return V();
        }
        Code("app");
        jh.Code(this.I, this.Z, (Integer) 1);
        return true;
    }
}
