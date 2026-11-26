package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.beans.server.AdContentReq;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import com.huawei.openalliance.ad.ppskit.beans.server.AdPreReq;
import com.huawei.openalliance.ad.ppskit.beans.server.AdPreRsp;
import com.huawei.openalliance.ad.ppskit.beans.server.AnalysisReportReq;
import com.huawei.openalliance.ad.ppskit.beans.server.AppConfigReq;
import com.huawei.openalliance.ad.ppskit.beans.server.AppConfigRsp;
import com.huawei.openalliance.ad.ppskit.beans.server.AppDataCollectionReq;
import com.huawei.openalliance.ad.ppskit.beans.server.AppDataCollectionRsp;
import com.huawei.openalliance.ad.ppskit.beans.server.EventReportReq;
import com.huawei.openalliance.ad.ppskit.beans.server.EventReportRsp;
import com.huawei.openalliance.ad.ppskit.beans.server.InstallAuthReq;
import com.huawei.openalliance.ad.ppskit.beans.server.InstallAuthRsp;
import com.huawei.openalliance.ad.ppskit.beans.server.PermissionReq;
import com.huawei.openalliance.ad.ppskit.beans.server.PermissionRsp;
import com.huawei.openalliance.ad.ppskit.net.http.Response;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public interface od {
    @oo
    @ou(a = "analyticsServer")
    Response<EventReportRsp> a(@oi AnalysisReportReq analysisReportReq, @om Map<String, String> map, @ot Map<String, String> map2);

    @oo
    @ou(a = "eventServer")
    Response<EventReportRsp> a(@oi EventReportReq eventReportReq, @om Map<String, String> map, @ot Map<String, String> map2);

    @oo
    @ou(a = "installAuthServer")
    Response<InstallAuthRsp> a(@oi InstallAuthReq installAuthReq, @om Map<String, String> map, @ot Map<String, String> map2);

    @oo
    @ou(a = "permissionServer")
    Response<PermissionRsp> a(@oi PermissionReq permissionReq, @om Map<String, String> map, @ot Map<String, String> map2);

    @oo
    @ou(a = "adxServer")
    Response<AdContentRsp> a(@ok boolean z10, @oi AdContentReq adContentReq, @om Map<String, String> map, @ot Map<String, String> map2);

    @oo
    @ou(a = "adxServer")
    Response<AdPreRsp> a(@ok boolean z10, @oi AdPreReq adPreReq, @om Map<String, String> map, @ot Map<String, String> map2);

    @oo
    @ou(a = "configServer")
    Response<AppConfigRsp> a(@ok boolean z10, @oi AppConfigReq appConfigReq, @om Map<String, String> map, @ot Map<String, String> map2);

    @oo
    @ou(a = "appDataServer")
    Response<AppDataCollectionRsp> a(@ok boolean z10, @oi AppDataCollectionReq appDataCollectionReq, @om Map<String, String> map, @ot Map<String, String> map2);

    @oo
    @ou(a = "adxServer")
    Response<String> b(@ok boolean z10, @oi AdContentReq adContentReq, @om Map<String, String> map, @ot Map<String, String> map2);
}
