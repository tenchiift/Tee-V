package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.beans.server.AppInsListConfigReq;
import com.huawei.openalliance.ad.ppskit.beans.server.AppInsListConfigRsp;
import com.huawei.openalliance.ad.ppskit.beans.server.ConsentConfigReq;
import com.huawei.openalliance.ad.ppskit.beans.server.ConsentConfigRsp;
import com.huawei.openalliance.ad.ppskit.beans.server.ConsentSyncReq;
import com.huawei.openalliance.ad.ppskit.beans.server.ConsentSyncRsp;
import com.huawei.openalliance.ad.ppskit.beans.server.ExSplashConfigReq;
import com.huawei.openalliance.ad.ppskit.beans.server.ExSplashConfigRsp;
import com.huawei.openalliance.ad.ppskit.beans.server.KitConfigReq;
import com.huawei.openalliance.ad.ppskit.beans.server.KitConfigRsp;
import com.huawei.openalliance.ad.ppskit.beans.server.OaidPortraitReq;
import com.huawei.openalliance.ad.ppskit.beans.server.OaidPortraitRsp;
import com.huawei.openalliance.ad.ppskit.net.http.Response;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public interface oe {
    @oo
    @ou(a = "consentConfigServer")
    Response<ConsentConfigRsp> a(@oi ConsentConfigReq consentConfigReq, @om Map<String, String> map, @ot Map<String, String> map2);

    @oo
    @ou(a = "consentSync")
    Response<ConsentSyncRsp> a(@oi ConsentSyncReq consentSyncReq, @om Map<String, String> map);

    @oo
    @ou(a = "oaidPortrait")
    Response<OaidPortraitRsp> a(@oi OaidPortraitReq oaidPortraitReq, @om Map<String, String> map);

    @oo
    Response<String> a(@ou String str, @oi String str2, @om Map<String, String> map);

    @oo
    @ou(a = "appInsListConfigServer")
    Response<AppInsListConfigRsp> a(@ok boolean z10, @oi AppInsListConfigReq appInsListConfigReq, @om Map<String, String> map);

    @oo
    @ou(a = "exSplashConfig")
    Response<ExSplashConfigRsp> a(@ok boolean z10, @oi ExSplashConfigReq exSplashConfigReq, @om Map<String, String> map, @ot Map<String, String> map2);

    @oo
    @ou(a = "kitConfigServer")
    Response<KitConfigRsp> a(@ok boolean z10, @oi KitConfigReq kitConfigReq, @om Map<String, String> map);
}
