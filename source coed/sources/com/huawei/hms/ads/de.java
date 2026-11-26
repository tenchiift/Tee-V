package com.huawei.hms.ads;

import android.content.Context;
import com.huawei.openalliance.ad.beans.inner.SourceParam;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.MaterialClickInfo;
import java.util.HashMap;

/* JADX INFO: loaded from: classes3.dex */
public class de extends fz implements df {
    private static final String V = "com.huawei.hms.ads.de";
    private Context I;

    public de(Context context, com.huawei.openalliance.ad.augreality.views.a aVar) {
        this.I = context;
        Code(aVar);
    }

    private void V(com.huawei.openalliance.ad.inter.data.k kVar, com.huawei.openalliance.ad.utils.am amVar) {
        String strL;
        String strD;
        if (kVar == null) {
            ex.I(V, "loadImage imageInfo is null");
            amVar.Code();
            return;
        }
        SourceParam sourceParam = new SourceParam();
        sourceParam.I(kVar.Z());
        sourceParam.Code(52428800L);
        sourceParam.V(kVar.I());
        sourceParam.V(kVar.S());
        sourceParam.I(true);
        AdContentData adContentData = this.Code;
        if (adContentData != null) {
            strL = adContentData.L();
            strD = this.Code.D();
        } else {
            strL = null;
            strD = null;
        }
        com.huawei.openalliance.ad.utils.z.Code(this.I, sourceParam, strL, strD, amVar);
    }

    private void V(String str) {
        AdContentData adContentData = this.Code;
        if (adContentData == null) {
            return;
        }
        jh.Code(this.I, adContentData, (String) null, 0, 0, str, 1, com.huawei.openalliance.ad.utils.b.Code(I()), (MaterialClickInfo) null);
    }

    @Override // com.huawei.hms.ads.df
    public void Code(AdContentData adContentData) {
        if (adContentData == null) {
            return;
        }
        this.Code = adContentData;
    }

    @Override // com.huawei.hms.ads.df
    public void Code(com.huawei.openalliance.ad.inter.data.k kVar, com.huawei.openalliance.ad.utils.am amVar) {
        String str = V;
        ex.V(str, "checkArImageHashAndLoad " + kVar);
        if (kVar == null) {
            ex.I(str, "checkArImageHashAndLoad imageInfo is null");
        } else {
            V(kVar, amVar);
        }
    }

    @Override // com.huawei.hms.ads.df
    public boolean Code() {
        com.huawei.openalliance.ad.uriaction.q qVarCode = com.huawei.openalliance.ad.uriaction.r.Code(this.I, this.Code, new HashMap(0));
        if (!qVarCode.Code()) {
            return true;
        }
        V(qVarCode.I());
        return true;
    }

    @Override // com.huawei.hms.ads.df
    public boolean V() {
        return false;
    }
}
