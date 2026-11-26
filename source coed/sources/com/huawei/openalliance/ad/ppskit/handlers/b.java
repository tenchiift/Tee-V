package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.Context;
import com.huawei.ads.adsrec.AdRecommendEngine;
import com.huawei.ads.adsrec.bean.AdAffair;
import com.huawei.ads.adsrec.recall.AdRecallParam;
import com.huawei.ads.adsrec.recall.IAdRequestDelegate;
import com.huawei.ads.fund.util.AsyncExec;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AdSlot30;
import com.huawei.openalliance.ad.ppskit.beans.metadata.App;
import com.huawei.openalliance.ad.ppskit.beans.metadata.PostBackEvent;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentReq;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.net.http.Response;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.br;
import com.huawei.openalliance.ad.ppskit.utils.cr;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f15901a = "AdRecommendEngineCaller";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static volatile boolean f15902b;

    private static AdRecallParam a(Context context, String str, AdContentReq adContentReq) {
        AdRecallParam adRecallParamA = a(adContentReq);
        if (adRecallParamA != null) {
            adRecallParamA.setLocalRecallMaxCount(Integer.valueOf(af.a(context).cj(str)));
        }
        return adRecallParamA;
    }

    private static AdRecallParam a(AdContentReq adContentReq) {
        String str;
        App appH = adContentReq.h();
        if (appH == null) {
            str = "compose param - app is null";
        } else {
            String strC = appH.c();
            List<AdSlot30> listK = adContentReq.k();
            if (!br.a(listK)) {
                ArrayList arrayList = new ArrayList(listK.size());
                Integer numF = null;
                int iD = 3;
                for (AdSlot30 adSlot30 : listK) {
                    arrayList.add(adSlot30.a());
                    if (numF == null) {
                        numF = adSlot30.f();
                    }
                    iD = adSlot30.d();
                }
                return new AdRecallParam(strC, adContentReq.s(), arrayList, numF, iD);
            }
            str = "slots is empty";
        }
        lw.c(f15901a, str);
        return null;
    }

    public static Response<String> a(Context context, String str, AdContentRsp adContentRsp, List<String> list, int i10, List<String> list2) {
        AdRecallParam adRecallParam = new AdRecallParam(str, adContentRsp.n(), list, (Integer) null, 3);
        if (!br.a(list2)) {
            adRecallParam.setAllowedTradeModes(list2);
        }
        adRecallParam.setLocalRecallMaxCount(Integer.valueOf(i10));
        AdRecommendEngine adRecommendEngine = new AdRecommendEngine(context);
        Response<String> response = new Response<>();
        response.a(200);
        JSONObject jSONObjectRecallAdsViaApi = adRecommendEngine.recallAdsViaApi(adRecallParam, bq.b(adContentRsp));
        lw.a(f15901a, "api request for fat recall result: %s", jSONObjectRecallAdsViaApi);
        a(response, jSONObjectRecallAdsViaApi);
        return response;
    }

    public static Response<AdContentRsp> a(Context context, String str, String str2, AdContentReq adContentReq) {
        long jD = ay.d();
        AdRecallParam adRecallParamA = a(context, str, adContentReq);
        if (adRecallParamA == null) {
            lw.c(f15901a, "request ads param is null");
            return null;
        }
        Response<AdContentRsp> response = new Response<>();
        response.a(200);
        JSONObject jSONObjectA = a(context, str, str2, adContentReq, adRecallParamA, response);
        lw.a(f15901a, "recall result: %s", jSONObjectA);
        if (jSONObjectA == null) {
            response.a(-1);
        }
        AdContentRsp adContentRsp = (AdContentRsp) bq.b(context, jSONObjectA, AdContentRsp.class, new Class[0]);
        response.a(adContentRsp);
        if (adContentRsp != null) {
            response.a(adContentRsp.toString());
        } else {
            response.a(-1);
        }
        response.h(ay.d() - jD);
        return response;
    }

    public static Response<String> a(Context context, String str, String str2, AdContentReq adContentReq, List<String> list, int i10) {
        long jD = ay.d();
        AdRecallParam adRecallParamA = a(adContentReq);
        if (adRecallParamA == null) {
            lw.c(f15901a, "request ads param is null");
            return null;
        }
        adRecallParamA.setLocalRecallMaxCount(Integer.valueOf(i10));
        if (!br.a(list)) {
            adRecallParamA.setAllowedTradeModes(list);
        }
        Response<String> response = new Response<>();
        response.a(200);
        JSONObject jSONObjectA = a(context, str, str2, adContentReq, adRecallParamA, response);
        lw.a(f15901a, "request for fat recall result: %s", jSONObjectA);
        a(response, jSONObjectA);
        response.h(ay.d() - jD);
        return response;
    }

    private static JSONObject a(final Context context, final String str, final String str2, final AdContentReq adContentReq, AdRecallParam adRecallParam, final Response response) {
        return new AdRecommendEngine(context).recallAds(adRecallParam, new IAdRequestDelegate() { // from class: com.huawei.openalliance.ad.ppskit.handlers.b.1
            public String requestAd() {
                lw.a(b.f15901a, "do ad request");
                Response<String> responseA = z.a(context).a(str, str2, adContentReq);
                response.a((Response) responseA);
                return responseA.b();
            }
        });
    }

    private static void a() {
        new AsyncExec.ExecutorFactory();
    }

    public static void a(Context context, PostBackEvent postBackEvent) {
        String strG = postBackEvent.g();
        if (!com.huawei.openalliance.ad.ppskit.constant.e.f14792a.contains(strG)) {
            lw.a(f15901a, "no need report to rec engine");
            return;
        }
        lw.a(f15901a, "post ad affair to rec engine: %s", strG);
        AdRecommendEngine adRecommendEngine = new AdRecommendEngine(context);
        AdAffair.Builder builder = new AdAffair.Builder();
        builder.setPkgName(postBackEvent.a()).setSlotId(postBackEvent.b()).setContentId(postBackEvent.c()).setShowId(postBackEvent.d()).setShowDuration(Long.valueOf(postBackEvent.e())).setMaxShowRatio(Integer.valueOf(postBackEvent.f())).setEventType(strG).setEventTime(Long.valueOf(postBackEvent.h()));
        adRecommendEngine.postAdAffair(builder.build());
    }

    private static void a(Response<String> response, JSONObject jSONObject) {
        if (jSONObject == null) {
            response.a(-1);
        } else {
            response.a(jSONObject.toString());
        }
    }

    public static boolean a(Context context, String str) {
        try {
            b(context, str);
            return true;
        } catch (Throwable th2) {
            lw.d(f15901a, "check ad rec engine error:%s", th2.getClass().getSimpleName());
            return false;
        }
    }

    private static synchronized void b(Context context, String str) {
        if (!f15902b) {
            com.huawei.openalliance.ad.ppskit.utils.ab.a(context);
            a();
            f15902b = true;
            lw.b(f15901a, "common lib inited");
            cr.a(context, str);
        }
    }
}
