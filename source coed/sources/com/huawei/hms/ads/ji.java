package com.huawei.hms.ads;

import com.huawei.openalliance.ad.beans.metadata.ApkInfo;
import com.huawei.openalliance.ad.beans.metadata.MetaData;
import com.huawei.openalliance.ad.inter.data.AdContentData;

/* JADX INFO: loaded from: classes3.dex */
public class ji {
    public static com.huawei.openalliance.ad.inter.data.l Code(AdContentData adContentData) {
        com.huawei.openalliance.ad.inter.data.l lVar = new com.huawei.openalliance.ad.inter.data.l(adContentData);
        lVar.Code(adContentData);
        lVar.S(1);
        lVar.Code(adContentData.x());
        lVar.Z(adContentData.p());
        lVar.V(adContentData.n());
        lVar.F(adContentData.k());
        lVar.n(adContentData.L());
        lVar.I(adContentData.U());
        lVar.a(adContentData.h());
        lVar.i(adContentData.D());
        lVar.m(adContentData.F());
        lVar.j(adContentData.v());
        lVar.Z(adContentData.i());
        lVar.Code(adContentData.S());
        lVar.C(adContentData.W());
        lVar.e(adContentData.X());
        lVar.f(adContentData.u());
        lVar.Code(new com.huawei.openalliance.ad.inter.data.u(adContentData.s()));
        MetaData metaDataS = adContentData.S();
        if (metaDataS != null) {
            lVar.D(com.huawei.openalliance.ad.utils.ax.V(metaDataS.Z()));
            lVar.L(com.huawei.openalliance.ad.utils.ax.V(metaDataS.B()));
            lVar.V(metaDataS.S());
            lVar.B(metaDataS.F());
            lVar.p(com.huawei.openalliance.ad.utils.ax.V(adContentData.S().D()));
            lVar.b(metaDataS.L());
            lVar.c(metaDataS.a());
            lVar.o(com.huawei.openalliance.ad.utils.ax.V(metaDataS.Code()));
            ApkInfo apkInfoD = metaDataS.d();
            if (apkInfoD != null) {
                com.huawei.openalliance.ad.inter.data.AppInfo appInfo = new com.huawei.openalliance.ad.inter.data.AppInfo(apkInfoD);
                appInfo.Code(lVar.k());
                appInfo.V(lVar.v());
                appInfo.D(metaDataS.I());
                lVar.Code(appInfo);
            }
        }
        lVar.Code(adContentData.b());
        lVar.Z(adContentData.r());
        lVar.I(adContentData.q());
        lVar.C(adContentData.B());
        lVar.S(adContentData.o());
        lVar.V(adContentData.af());
        lVar.I(adContentData.ag());
        lVar.B(adContentData.g());
        lVar.q(adContentData.au());
        return lVar;
    }
}
