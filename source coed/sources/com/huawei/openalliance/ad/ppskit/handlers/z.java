package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import android.util.Pair;
import com.huawei.hms.ads.consent.inter.Consent;
import com.huawei.openalliance.ad.ppskit.av;
import com.huawei.openalliance.ad.ppskit.beans.base.ReqBean;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Ad30;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AdEvent;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AdEventResult;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AdEventResultV2;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AdSlot30;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AdTimeStatistics;
import com.huawei.openalliance.ad.ppskit.beans.metadata.App;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AppCollection;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AppExt;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Device;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ImpEX;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ImpEXs;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Location;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Options;
import com.huawei.openalliance.ad.ppskit.beans.metadata.SearchInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.v3.CachedContentTplate;
import com.huawei.openalliance.ad.ppskit.beans.parameter.AdSlotParam;
import com.huawei.openalliance.ad.ppskit.beans.parameter.RequestOptions;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentReq;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import com.huawei.openalliance.ad.ppskit.beans.server.AdPreReq;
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
import com.huawei.openalliance.ad.ppskit.beans.server.ThirdReportRsp;
import com.huawei.openalliance.ad.ppskit.constant.aq;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.bj;
import com.huawei.openalliance.ad.ppskit.constant.fj;
import com.huawei.openalliance.ad.ppskit.fe;
import com.huawei.openalliance.ad.ppskit.kg;
import com.huawei.openalliance.ad.ppskit.kj;
import com.huawei.openalliance.ad.ppskit.kl;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.net.http.Response;
import com.huawei.openalliance.ad.ppskit.ob;
import com.huawei.openalliance.ad.ppskit.oc;
import com.huawei.openalliance.ad.ppskit.od;
import com.huawei.openalliance.ad.ppskit.of;
import com.huawei.openalliance.ad.ppskit.og;
import com.huawei.openalliance.ad.ppskit.oh;
import com.huawei.openalliance.ad.ppskit.pj;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.sourcefetch.SourceParam;
import com.huawei.openalliance.ad.ppskit.tc;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bp;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.br;
import com.huawei.openalliance.ad.ppskit.utils.bs;
import com.huawei.openalliance.ad.ppskit.utils.bv;
import com.huawei.openalliance.ad.ppskit.utils.cp;
import com.huawei.openalliance.ad.ppskit.utils.cr;
import com.huawei.openalliance.ad.ppskit.utils.cy;
import com.huawei.openalliance.ad.ppskit.utils.dd;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.t;
import com.huawei.openalliance.ad.ppskit.uw;
import com.huawei.openalliance.ad.ppskit.xd;
import com.huawei.openalliance.ad.ppskit.xj;
import com.huawei.openalliance.ad.ppskit.xt;
import java.io.BufferedInputStream;
import java.io.ByteArrayInputStream;
import java.io.Closeable;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class z implements kg {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static final Map<Integer, Integer> f16041a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    static final Map<Integer, Integer> f16042b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f16043c = "z";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static kg f16044d = null;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final byte[] f16045e = new byte[0];

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int f16046f = 1;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final int f16047g = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final int f16048h = 0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final int f16049i = 1;
    private static final int j = 2;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private Context f16050k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private kl f16051l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private kj f16052m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private od f16053n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private of f16054o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private int f16055p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private int f16056q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private boolean f16057r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private final byte[] f16058s = new byte[0];

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private final byte[] f16059t = new byte[0];

    static {
        HashMap map = new HashMap();
        f16041a = map;
        HashMap map2 = new HashMap();
        f16042b = map2;
        map.put(3, Integer.valueOf(aw.kj));
        map.put(9, Integer.valueOf(aw.kl));
        map2.put(3, Integer.valueOf(aw.kk));
        map2.put(9, Integer.valueOf(aw.km));
    }

    private z(Context context) {
        final Context applicationContext = context.getApplicationContext();
        this.f16050k = applicationContext;
        this.f16051l = af.a(context);
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.handlers.z.1
            @Override // java.lang.Runnable
            public void run() {
                cy.a(applicationContext);
            }
        });
    }

    private int a(Device device, String str) {
        if (!b(device)) {
            return 9;
        }
        if (this.f16051l.bU(str)) {
            return 1 == com.huawei.openalliance.ad.ppskit.utils.f.b(this.f16050k, true) ? 6 : 0;
        }
        return 7;
    }

    private AdSlot30 a(int i10, AdSlotParam adSlotParam, Map<String, ImpEXs> map, String str, String str2, String str3) {
        AdSlot30 adSlot30 = new AdSlot30(str, adSlotParam.e(), adSlotParam.f(), i10, adSlotParam.c());
        int iR = adSlotParam.r();
        if (iR > 0) {
            adSlot30.a(Integer.valueOf(iR));
        }
        int iA = adSlotParam.A();
        if (iA > 0) {
            adSlot30.f(Integer.valueOf(iA));
        } else if (60 == i10) {
            adSlot30.f(300);
            adSlot30.a((Integer) 1);
        }
        List<String> listK = adSlotParam.K();
        if (!br.a(listK)) {
            adSlot30.b(listK);
        }
        if (1 == i10 || 18 == i10) {
            Integer numD = adSlotParam.D();
            if (numD != null) {
                adSlot30.i(numD);
            }
            Integer numC = adSlotParam.C();
            if (numC != null) {
                adSlot30.h(numC);
            }
            int iB = adSlotParam.b();
            if (iB == 1 || iB == 0) {
                adSlot30.j(Integer.valueOf(iB));
            }
        }
        adSlot30.b(adSlotParam.t());
        adSlot30.c(adSlotParam.w());
        adSlot30.d(adSlotParam.x());
        adSlot30.e(adSlotParam.y());
        adSlot30.g(adSlotParam.B());
        if (!bv.a(map) && map.get(str) != null) {
            adSlot30.a(map.get(str).a());
        }
        adSlot30.k(adSlotParam.I());
        Integer numF = de.f(str3);
        if (bp.a(adSlotParam.L())) {
            a(str, adSlotParam, adSlot30, i10);
            return adSlot30;
        }
        if (de.a(adSlotParam.Q())) {
            return adSlot30;
        }
        a(str, adSlotParam, adSlot30, i10, str2, numF);
        return adSlot30;
    }

    private Options a(RequestOptions requestOptions) {
        Options options = new Options();
        if (requestOptions != null) {
            options.a(requestOptions.c());
            options.b(requestOptions.d());
            options.a(requestOptions.t());
        }
        return options;
    }

    private AdContentReq a(String str, int i10, AdSlotParam adSlotParam, List<String> list, List<String> list2, List<String> list3, String str2, int i11) {
        Map<String, ImpEXs> mapM;
        SearchInfo searchInfoQ;
        String str3;
        String str4;
        String str5;
        lw.b(f16043c, "prep req info");
        if (d()) {
            adSlotParam.c((Integer) 0);
        }
        RequestOptions requestOptionsQ = adSlotParam.q();
        if (requestOptionsQ != null) {
            String strN = requestOptionsQ.n();
            String strH = requestOptionsQ.h();
            String strI = requestOptionsQ.i();
            mapM = requestOptionsQ.m();
            str3 = strN;
            str4 = strH;
            str5 = strI;
            searchInfoQ = requestOptionsQ.q();
        } else {
            mapM = null;
            searchInfoQ = null;
            str3 = null;
            str4 = null;
            str5 = null;
        }
        ArrayList arrayList = new ArrayList(4);
        a(i10, adSlotParam, arrayList, mapM, str, str2);
        SearchInfo searchInfo = searchInfoQ;
        String str6 = str4;
        AdContentReq adContentReq = new AdContentReq(this.f16050k, arrayList, list, list2, list3, adSlotParam.e(), adSlotParam.f(), adSlotParam.d(), this.f16051l.c(), str);
        if (searchInfo != null) {
            adContentReq.a(searchInfo);
        }
        a(requestOptionsQ, adContentReq);
        adContentReq.f(str3);
        a(adSlotParam, str6, str5, adContentReq);
        Options optionsA = a(requestOptionsQ);
        if (optionsA.d()) {
            adContentReq.a(optionsA);
        }
        a(str, adSlotParam, a(str, requestOptionsQ, adContentReq), (requestOptionsQ == null || requestOptionsQ.d() == null || requestOptionsQ.d().intValue() != 1) ? false : true, adContentReq);
        adContentReq.d(!adSlotParam.m() ? 1 : 0);
        adContentReq.c(this.f16051l.h(str));
        if (adSlotParam.k()) {
            adContentReq.c(2);
            adContentReq.e(Integer.valueOf(com.huawei.openalliance.ad.ppskit.utils.f.b(i11)));
        } else {
            adContentReq.c(1);
        }
        adContentReq.a(b(str, adSlotParam, adContentReq));
        a(str, adContentReq);
        a(str, adSlotParam, adContentReq);
        if (adSlotParam.L() != null) {
            adContentReq.f(adSlotParam.L());
        }
        return adContentReq;
    }

    public static kg a(Context context) {
        return b(context);
    }

    private Response<AdContentRsp> a(String str, int i10, String str2, AdContentReq adContentReq) {
        if (adContentReq == null) {
            return null;
        }
        List<AdSlot30> listK = adContentReq.k();
        if (br.a(listK)) {
            lw.c(f16043c, "slots is empty");
            return null;
        }
        List<String> listA = a(listK);
        if (br.a(listA)) {
            return null;
        }
        if (!cr.a(this.f16050k, str, i10, adContentReq.p(), listA)) {
            return a(str).a(this.f16051l.aG(str), adContentReq, a(adContentReq, aq.f14160a, str, str2), com.huawei.openalliance.ad.ppskit.utils.g.a(str));
        }
        lw.b(f16043c, "request from ad rec engine");
        return b.a(this.f16050k, str, str2, adContentReq);
    }

    /* JADX WARN: Code duplicated, block: B:101:0x01ab A[Catch: all -> 0x00d3, TryCatch #11 {all -> 0x00d3, blocks: (B:45:0x00c6, B:88:0x014f, B:90:0x0158, B:91:0x015d, B:107:0x01d6, B:99:0x01a2, B:101:0x01ab, B:103:0x01b2, B:65:0x00f7, B:76:0x0129), top: B:118:0x0015 }] */
    /* JADX WARN: Code duplicated, block: B:102:0x01b1  */
    /* JADX WARN: Code duplicated, block: B:105:0x01d3  */
    /* JADX WARN: Code duplicated, block: B:106:0x01d5  */
    /* JADX WARN: Code duplicated, block: B:119:0x005b A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:123:0x0074 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:129:0x00f7 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:23:0x0061 A[Catch: all -> 0x0049, Exception -> 0x004d, IllegalArgumentException -> 0x00eb, TRY_LEAVE, TryCatch #1 {Exception -> 0x004d, blocks: (B:10:0x002d, B:21:0x005b, B:23:0x0061, B:28:0x0083, B:37:0x009f, B:41:0x00b1), top: B:112:0x002d }] */
    /* JADX WARN: Code duplicated, block: B:36:0x009d  */
    /* JADX WARN: Code duplicated, block: B:39:0x00ae  */
    /* JADX WARN: Code duplicated, block: B:40:0x00b0  */
    /* JADX WARN: Code duplicated, block: B:75:0x0127  */
    /* JADX WARN: Code duplicated, block: B:90:0x0158 A[Catch: all -> 0x00d3, TryCatch #11 {all -> 0x00d3, blocks: (B:45:0x00c6, B:88:0x014f, B:90:0x0158, B:91:0x015d, B:107:0x01d6, B:99:0x01a2, B:101:0x01ab, B:103:0x01b2, B:65:0x00f7, B:76:0x0129), top: B:118:0x0015 }] */
    /* JADX WARN: Code duplicated, block: B:94:0x018e  */
    /* JADX WARN: Code duplicated, block: B:95:0x0190  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r15v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r15v1, types: [android.util.Pair] */
    /* JADX WARN: Type inference failed for: r15v19 */
    /* JADX WARN: Type inference failed for: r15v24, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r15v25, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r15v4 */
    /* JADX WARN: Type inference failed for: r20v0 */
    /* JADX WARN: Type inference failed for: r20v1 */
    /* JADX WARN: Type inference failed for: r20v15 */
    /* JADX WARN: Type inference failed for: r20v16 */
    /* JADX WARN: Type inference failed for: r20v3 */
    /* JADX WARN: Type inference failed for: r2v2, types: [com.huawei.openalliance.ad.ppskit.handlers.a] */
    /* JADX WARN: Type inference failed for: r5v3, types: [java.lang.String] */
    private Response<AdContentRsp> a(String str, String str2, AdContentReq adContentReq, int i10, String str3, long j10, AdTimeStatistics adTimeStatistics, boolean z10) throws Throwable {
        Pair<Integer, Pair<String, String>> pair;
        Response<AdContentRsp> response;
        ?? r20;
        Response<AdContentRsp> responseA;
        Response<AdContentRsp> response2;
        String str4;
        long jD;
        boolean z11;
        Response<AdContentRsp> response3;
        Object obj;
        ?? r21;
        AdContentRsp adContentRspB;
        int iB;
        int i11;
        ?? r15 = "IllegalArgumentException:";
        int i12 = 2;
        try {
            try {
                try {
                    responseA = a(str, i10, str2, adContentReq);
                    try {
                        boolean z12 = adContentReq.p() == 2;
                        long jD2 = ay.d();
                        long j11 = jD2 - j10;
                        adTimeStatistics.e(jD2);
                        if (responseA == null) {
                            if (responseA != null) {
                                if (responseA.b() != null) {
                                    adContentRspB = responseA.b();
                                    uw.a(this.f16050k, str, adContentRspB);
                                    iB = adContentRspB.b();
                                    if (200 != iB) {
                                        lw.b(f16043c, "ad failed, retcode: %s, reason: %s, requestId: %s.", Integer.valueOf(iB), adContentRspB.c(), str3);
                                    }
                                    this.f16051l.b(str, adContentRspB.i());
                                    if (responseA.a() == 200) {
                                        i11 = 0;
                                    } else {
                                        i11 = 1;
                                    }
                                    adContentRspB.responseCode = i11;
                                    pair = null;
                                    a(str, str2, i10, str3, iB, responseA.a(), responseA.d(), j11, z12, responseA, adTimeStatistics, z10);
                                    a.a(this.f16050k).a((Pair<Integer, Pair<String, String>>) null);
                                    return responseA;
                                }
                            }
                            obj = "IllegalArgumentException:";
                            pair = null;
                            if (responseA != null) {
                                a(str, str2, i10, str3, -1, responseA.a(), responseA.d(), j11, z12, responseA, adTimeStatistics, z10);
                                response3 = responseA;
                            } else {
                                response3 = responseA;
                                a(str, str2, i10, str3, -1, -1, "unknown", j11, z12, null, adTimeStatistics, z10);
                            }
                            a.a(this.f16050k).a((Pair<Integer, Pair<String, String>>) null);
                            return response3;
                        }
                        try {
                            try {
                                responseA.d(adTimeStatistics.c() - adTimeStatistics.d());
                                adTimeStatistics.f(responseA.o());
                                adTimeStatistics.g(responseA.p());
                                if (responseA != null) {
                                    try {
                                        if (responseA.b() != null) {
                                            adContentRspB = responseA.b();
                                            uw.a(this.f16050k, str, adContentRspB);
                                            iB = adContentRspB.b();
                                            if (200 != iB) {
                                                try {
                                                    try {
                                                        lw.b(f16043c, "ad failed, retcode: %s, reason: %s, requestId: %s.", Integer.valueOf(iB), adContentRspB.c(), str3);
                                                    } catch (IllegalArgumentException e10) {
                                                        e = e10;
                                                        i12 = 2;
                                                        pair = null;
                                                        r20 = r15;
                                                        lw.c(f16043c, "requestAdContent IllegalArgumentException");
                                                        if (responseA == null) {
                                                            response2 = new Response<>();
                                                        } else {
                                                            response2 = responseA;
                                                        }
                                                        response2.a(e);
                                                        str4 = ((String) r20) + e.getMessage();
                                                        jD = ay.d() - j10;
                                                        if (adContentReq.p() == i12) {
                                                            z11 = true;
                                                        } else {
                                                            z11 = false;
                                                        }
                                                        Response<AdContentRsp> response4 = response2;
                                                        a(str, str2, i10, str3, -1, -1, str4, jD, z11, null, adTimeStatistics, z10);
                                                        a.a(this.f16050k).a(pair);
                                                        return response4;
                                                    }
                                                } catch (IllegalArgumentException e11) {
                                                    e = e11;
                                                } catch (Exception e12) {
                                                    e = e12;
                                                    pair = null;
                                                    response = responseA;
                                                    lw.c(f16043c, "requestAdContent Exception");
                                                    if (response == null) {
                                                        response = new Response<>();
                                                    }
                                                    response2 = response;
                                                    response2.a(e);
                                                    str4 = e.getClass().getSimpleName() + ":" + e.getMessage();
                                                    jD = ay.d() - j10;
                                                    if (adContentReq.p() == 2) {
                                                        z11 = true;
                                                    } else {
                                                        z11 = false;
                                                    }
                                                    Response<AdContentRsp> response5 = response2;
                                                    a(str, str2, i10, str3, -1, -1, str4, jD, z11, null, adTimeStatistics, z10);
                                                    a.a(this.f16050k).a(pair);
                                                    return response5;
                                                }
                                            }
                                            this.f16051l.b(str, adContentRspB.i());
                                            if (responseA.a() == 200) {
                                                i11 = 0;
                                            } else {
                                                i11 = 1;
                                            }
                                            adContentRspB.responseCode = i11;
                                            try {
                                                pair = null;
                                                try {
                                                    a(str, str2, i10, str3, iB, responseA.a(), responseA.d(), j11, z12, responseA, adTimeStatistics, z10);
                                                    a.a(this.f16050k).a((Pair<Integer, Pair<String, String>>) null);
                                                    return responseA;
                                                } catch (IllegalArgumentException e13) {
                                                    e = e13;
                                                    responseA = responseA;
                                                    r21 = r15;
                                                    i12 = 2;
                                                    r20 = r21;
                                                    lw.c(f16043c, "requestAdContent IllegalArgumentException");
                                                    if (responseA == null) {
                                                        response2 = new Response<>();
                                                    } else {
                                                        response2 = responseA;
                                                    }
                                                    response2.a(e);
                                                    str4 = ((String) r20) + e.getMessage();
                                                    jD = ay.d() - j10;
                                                    if (adContentReq.p() == i12) {
                                                        z11 = true;
                                                    } else {
                                                        z11 = false;
                                                    }
                                                    Response<AdContentRsp> response6 = response2;
                                                    a(str, str2, i10, str3, -1, -1, str4, jD, z11, null, adTimeStatistics, z10);
                                                    a.a(this.f16050k).a(pair);
                                                    return response6;
                                                } catch (Exception e14) {
                                                    e = e14;
                                                    response = responseA;
                                                    lw.c(f16043c, "requestAdContent Exception");
                                                    if (response == null) {
                                                        response = new Response<>();
                                                    }
                                                    response2 = response;
                                                    response2.a(e);
                                                    str4 = e.getClass().getSimpleName() + ":" + e.getMessage();
                                                    jD = ay.d() - j10;
                                                    if (adContentReq.p() == 2) {
                                                        z11 = true;
                                                    } else {
                                                        z11 = false;
                                                    }
                                                    Response<AdContentRsp> response7 = response2;
                                                    a(str, str2, i10, str3, -1, -1, str4, jD, z11, null, adTimeStatistics, z10);
                                                    a.a(this.f16050k).a(pair);
                                                    return response7;
                                                }
                                            } catch (IllegalArgumentException e15) {
                                                e = e15;
                                                pair = null;
                                            } catch (Exception e16) {
                                                e = e16;
                                                pair = null;
                                            } catch (Throwable th2) {
                                                th = th2;
                                                r15 = 0;
                                                a.a(this.f16050k).a(r15);
                                                throw th;
                                            }
                                        }
                                    } catch (IllegalArgumentException e17) {
                                        e = e17;
                                        pair = null;
                                    }
                                }
                                obj = "IllegalArgumentException:";
                                pair = null;
                                if (responseA != null) {
                                    try {
                                        a(str, str2, i10, str3, -1, responseA.a(), responseA.d(), j11, z12, responseA, adTimeStatistics, z10);
                                        response3 = responseA;
                                    } catch (IllegalArgumentException e18) {
                                        e = e18;
                                        response3 = responseA;
                                        responseA = response3;
                                        r21 = obj;
                                        i12 = 2;
                                        r20 = r21;
                                        lw.c(f16043c, "requestAdContent IllegalArgumentException");
                                        if (responseA == null) {
                                            response2 = new Response<>();
                                        } else {
                                            response2 = responseA;
                                        }
                                        response2.a(e);
                                        str4 = ((String) r20) + e.getMessage();
                                        jD = ay.d() - j10;
                                        if (adContentReq.p() == i12) {
                                            z11 = true;
                                        } else {
                                            z11 = false;
                                        }
                                        Response<AdContentRsp> response8 = response2;
                                        a(str, str2, i10, str3, -1, -1, str4, jD, z11, null, adTimeStatistics, z10);
                                        a.a(this.f16050k).a(pair);
                                        return response8;
                                    } catch (Exception e19) {
                                        e = e19;
                                        response3 = responseA;
                                        response = response3;
                                        lw.c(f16043c, "requestAdContent Exception");
                                        if (response == null) {
                                            response = new Response<>();
                                        }
                                        response2 = response;
                                        response2.a(e);
                                        str4 = e.getClass().getSimpleName() + ":" + e.getMessage();
                                        jD = ay.d() - j10;
                                        if (adContentReq.p() == 2) {
                                            z11 = true;
                                        } else {
                                            z11 = false;
                                        }
                                        Response<AdContentRsp> response9 = response2;
                                        a(str, str2, i10, str3, -1, -1, str4, jD, z11, null, adTimeStatistics, z10);
                                        a.a(this.f16050k).a(pair);
                                        return response9;
                                    }
                                } else {
                                    response3 = responseA;
                                    try {
                                        a(str, str2, i10, str3, -1, -1, "unknown", j11, z12, null, adTimeStatistics, z10);
                                    } catch (IllegalArgumentException e20) {
                                        e = e20;
                                        responseA = response3;
                                        r21 = obj;
                                        i12 = 2;
                                        r20 = r21;
                                        lw.c(f16043c, "requestAdContent IllegalArgumentException");
                                        if (responseA == null) {
                                            response2 = new Response<>();
                                        } else {
                                            response2 = responseA;
                                        }
                                        response2.a(e);
                                        str4 = ((String) r20) + e.getMessage();
                                        jD = ay.d() - j10;
                                        if (adContentReq.p() == i12) {
                                            z11 = true;
                                        } else {
                                            z11 = false;
                                        }
                                        Response<AdContentRsp> response10 = response2;
                                        a(str, str2, i10, str3, -1, -1, str4, jD, z11, null, adTimeStatistics, z10);
                                        a.a(this.f16050k).a(pair);
                                        return response10;
                                    } catch (Exception e21) {
                                        e = e21;
                                        response = response3;
                                        lw.c(f16043c, "requestAdContent Exception");
                                        if (response == null) {
                                            response = new Response<>();
                                        }
                                        response2 = response;
                                        response2.a(e);
                                        str4 = e.getClass().getSimpleName() + ":" + e.getMessage();
                                        jD = ay.d() - j10;
                                        if (adContentReq.p() == 2) {
                                            z11 = true;
                                        } else {
                                            z11 = false;
                                        }
                                        Response<AdContentRsp> response11 = response2;
                                        a(str, str2, i10, str3, -1, -1, str4, jD, z11, null, adTimeStatistics, z10);
                                        a.a(this.f16050k).a(pair);
                                        return response11;
                                    }
                                }
                                a.a(this.f16050k).a((Pair<Integer, Pair<String, String>>) null);
                                return response3;
                            } catch (IllegalArgumentException e22) {
                                e = e22;
                                pair = null;
                                r20 = r15;
                                lw.c(f16043c, "requestAdContent IllegalArgumentException");
                                if (responseA == null) {
                                    response2 = new Response<>();
                                } else {
                                    response2 = responseA;
                                }
                                response2.a(e);
                                str4 = ((String) r20) + e.getMessage();
                                jD = ay.d() - j10;
                                if (adContentReq.p() == i12) {
                                    z11 = true;
                                } else {
                                    z11 = false;
                                }
                                Response<AdContentRsp> response12 = response2;
                                a(str, str2, i10, str3, -1, -1, str4, jD, z11, null, adTimeStatistics, z10);
                                a.a(this.f16050k).a(pair);
                                return response12;
                            }
                        } catch (Exception e23) {
                            e = e23;
                            pair = null;
                            response = responseA;
                            lw.c(f16043c, "requestAdContent Exception");
                            if (response == null) {
                                response = new Response<>();
                            }
                            response2 = response;
                            response2.a(e);
                            str4 = e.getClass().getSimpleName() + ":" + e.getMessage();
                            jD = ay.d() - j10;
                            if (adContentReq.p() == 2) {
                                z11 = true;
                            } else {
                                z11 = false;
                            }
                            Response<AdContentRsp> response13 = response2;
                            a(str, str2, i10, str3, -1, -1, str4, jD, z11, null, adTimeStatistics, z10);
                            a.a(this.f16050k).a(pair);
                            return response13;
                        }
                    } catch (IllegalArgumentException e24) {
                        e = e24;
                        response3 = responseA;
                        obj = "IllegalArgumentException:";
                        pair = null;
                    } catch (Exception e25) {
                        e = e25;
                        pair = null;
                    }
                } catch (Throwable th3) {
                    th = th3;
                    r15 = 0;
                }
            } catch (IllegalArgumentException e26) {
                e = e26;
                r20 = "IllegalArgumentException:";
                pair = null;
                responseA = null;
            } catch (Exception e27) {
                e = e27;
                pair = null;
                response = null;
            }
            Response<AdContentRsp> response14 = response2;
            a(str, str2, i10, str3, -1, -1, str4, jD, z11, null, adTimeStatistics, z10);
            a.a(this.f16050k).a(pair);
            return response14;
        } catch (Throwable th4) {
            th = th4;
        }
    }

    private od a(String str) {
        od odVar;
        synchronized (this.f16058s) {
            try {
                boolean zA = og.a(this.f16050k).a();
                if (this.f16053n == null || zA != this.f16057r || this.f16055p != this.f16051l.n(str)) {
                    this.f16055p = this.f16051l.n(str);
                    c();
                }
                odVar = this.f16053n;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return odVar;
    }

    private Integer a(String str, RequestOptions requestOptions, AdContentReq adContentReq) {
        if (requestOptions == null) {
            return null;
        }
        Integer numE = requestOptions.e();
        int iC = c(str);
        if (-1 != iC) {
            numE = Integer.valueOf(iC);
        }
        adContentReq.a(numE);
        adContentReq.b(requestOptions.f());
        adContentReq.c(requestOptions.g());
        return numE;
    }

    private static List<String> a(List<AdSlot30> list) {
        ArrayList arrayList = new ArrayList(list.size());
        Iterator<AdSlot30> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().a());
        }
        return arrayList;
    }

    private List<CachedContentTplate> a(List<CachedContentTplate> list, List<CachedContentTplate> list2) {
        if (!br.a(list2)) {
            Map<String, List<String>> mapB = b(list);
            Map<String, List<String>> mapB2 = b(list2);
            if (!bv.a(mapB2)) {
                for (Map.Entry<String, List<String>> entry : mapB2.entrySet()) {
                    if (entry != null) {
                        String key = entry.getKey();
                        List<String> value = entry.getValue();
                        if (mapB.containsKey(key)) {
                            List<String> arrayList = mapB.get(key);
                            if (arrayList == null) {
                                arrayList = new ArrayList<>();
                            }
                            HashSet hashSet = new HashSet(arrayList);
                            hashSet.addAll(value);
                            value = new ArrayList<>(hashSet);
                        }
                        mapB.put(key, value);
                    }
                }
                return a(mapB);
            }
        }
        return list;
    }

    private List<CachedContentTplate> a(Map<String, List<String>> map) {
        if (bv.a(map)) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        for (Map.Entry<String, List<String>> entry : map.entrySet()) {
            if (entry != null) {
                arrayList.add(new CachedContentTplate(entry.getKey(), entry.getValue()));
            }
        }
        return arrayList;
    }

    private Map<String, String> a(ReqBean reqBean, String str, String str2, String str3) {
        oh ohVar = new oh(this.f16050k);
        ohVar.a(this.f16051l.c());
        ohVar.a(reqBean, str, str2, str3);
        return ohVar.a();
    }

    private Map<String, String> a(String str, ReqBean reqBean) {
        oh ohVar = new oh(this.f16050k);
        ohVar.a(str, reqBean);
        return ohVar.a();
    }

    private Map<Integer, AdContentRsp> a(String str, String str2, Map<Integer, AdContentRsp> map, AdContentRsp adContentRsp, List<String> list, String str3, Response response, long j10) {
        String str4 = str3;
        int iB = adContentRsp.b();
        if (200 != iB) {
            lw.b(f16043c, "ad failed, retcode: %s, reason: %s, requestId: %s.", Integer.valueOf(iB), adContentRsp.c(), str4);
        }
        List<Ad30> listD = adContentRsp.d();
        if (listD == null || listD.isEmpty()) {
            map.put(-1, adContentRsp);
            a(str, str2, -1, str3, iB, response.a(), response.d(), j10, false, response, null, false);
            return map;
        }
        HashMap map2 = new HashMap();
        for (Ad30 ad30 : listD) {
            if (ad30 != null) {
                int iF = ad30.f();
                String strA = ad30.a();
                int iB2 = ad30.b();
                if (200 != iB2) {
                    lw.b(f16043c, "ad failed, retcode30: %s, slotId: %s.", Integer.valueOf(iB2), list);
                }
                list.add(strA);
                if (!map2.containsKey(Integer.valueOf(iF))) {
                    map2.put(Integer.valueOf(iF), new ArrayList());
                }
                ((List) map2.get(Integer.valueOf(iF))).add(ad30);
            }
        }
        for (Map.Entry entry : map2.entrySet()) {
            Integer num = (Integer) entry.getKey();
            int iIntValue = num.intValue();
            List<Ad30> list2 = (List) entry.getValue();
            AdContentRsp adContentRspA = adContentRsp.a();
            adContentRspA.c(str4);
            adContentRspA.a(list2);
            adContentRspA.f(1);
            map.put(num, adContentRspA);
            a(str, str2, iIntValue, str4, iB, response.a(), response.d(), j10, false, response, null, false);
            str4 = str3;
        }
        return map;
    }

    private void a(int i10, AdSlotParam adSlotParam, List<AdSlot30> list, Map<String, ImpEXs> map, String str, String str2) {
        List<String> listA = adSlotParam.a();
        Map<String, Integer> mapT = adSlotParam.T();
        if (listA == null || listA.size() <= 0) {
            return;
        }
        for (String str3 : listA) {
            AdSlot30 adSlot30A = a(i10, adSlotParam, map, str3, str, str2);
            Integer num = mapT.get(str3);
            if (num != null && 1 == num.intValue()) {
                adSlot30A.e(1);
            }
            list.add(adSlot30A);
        }
    }

    private void a(Device device) {
        com.huawei.openalliance.ad.ppskit.utils.ap.a aVarA;
        if (com.huawei.openalliance.ad.ppskit.utils.ap.b(this.f16050k) && this.f16051l.c() && (aVarA = com.huawei.openalliance.ad.ppskit.utils.ap.a(this.f16050k)) != null) {
            device.v(aVarA.a());
            device.w(aVarA.b() ? "0" : "1");
        }
    }

    private void a(Device device, String str, AdSlotParam adSlotParam) {
        String str2;
        int iA = a(device, str);
        if (iA == 0) {
            Pair<String, Integer> pairA = xj.a(this.f16050k).a(this.f16050k);
            str2 = (String) pairA.first;
            iA = ((Integer) pairA.second).intValue();
            if (!TextUtils.isEmpty(str2)) {
                device.k(null);
                device.v(null);
                if (!this.f16051l.bV(str)) {
                    device.f((String) null);
                    device.x(null);
                    device.j((String) null);
                    device.E(null);
                    device.K(null);
                }
            }
        } else {
            str2 = "";
        }
        device.L(str2);
        adSlotParam.g(iA);
    }

    private void a(Device device, List<String> list, Integer num, String str) {
        device.b(list);
        device.e(num);
        lw.a(f16043c, str);
    }

    private void a(AdSlotParam adSlotParam, String str, String str2, AdContentReq adContentReq) {
        App appJ = adSlotParam.j();
        if (appJ != null) {
            adContentReq.a(appJ);
        }
        App appH = adContentReq.h();
        if (appH == null) {
            lw.c(f16043c, "req.getApp__() is null and can't set lang or country");
            return;
        }
        if (!TextUtils.isEmpty(str)) {
            appH.f(str);
        }
        if (!TextUtils.isEmpty(str2)) {
            appH.g(str2);
        }
        if (adSlotParam.H() != null) {
            appH.a(adSlotParam.H());
        }
        String strM = adSlotParam.M();
        if (de.a(appH.d())) {
            appH.d(strM);
        }
        appH.b(adSlotParam.G());
        RequestOptions requestOptionsQ = adSlotParam.q();
        AppExt appExt = new AppExt();
        appExt.a(b(requestOptionsQ));
        appH.a(appExt);
    }

    private void a(RequestOptions requestOptions, AdContentReq adContentReq) {
        String strA;
        String strB;
        if (requestOptions != null) {
            strA = requestOptions.a();
            strB = requestOptions.b();
        } else {
            strA = null;
            strB = null;
        }
        adContentReq.g(strA);
        adContentReq.h(strB);
    }

    private void a(AdContentReq adContentReq) {
        App appH;
        if (adContentReq == null || (appH = adContentReq.h()) == null || !de.a(appH.d())) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        arrayList.add(new ImpEX("contentAuto", aw.ky));
        HashMap map = new HashMap();
        map.put("contentBundle", arrayList);
        appH.d(bq.b(map));
    }

    private void a(AdContentReq adContentReq, String str, boolean z10, boolean z11) {
        boolean zB = ay.b(this.f16050k);
        if (z11) {
            List<String> listB = zB ? com.huawei.openalliance.ad.ppskit.utils.z.b(str) : g.a(this.f16050k).b();
            if (br.a(listB)) {
                lw.a(f16043c, "audid is null or empty");
            } else {
                lw.a(f16043c, "audid: %s", listB);
                adContentReq.h(listB);
            }
        }
        if (z10) {
            Map<String, String> mapF = adContentReq.F();
            new HashMap();
            Map<String, String> mapA = zB ? com.huawei.openalliance.ad.ppskit.utils.z.a(str) : an.a(this.f16050k).b();
            lw.a(f16043c, "userTag: %s", mapA);
            if (bv.a(mapA)) {
                return;
            }
            if (!bv.a(mapF)) {
                mapA.putAll(mapF);
            }
            adContentReq.a(mapA);
            a(adContentReq);
        }
    }

    private void a(AppConfigReq appConfigReq) {
        com.huawei.openalliance.ad.ppskit.utils.ap.a aVarA;
        if (com.huawei.openalliance.ad.ppskit.utils.ap.b(this.f16050k) && this.f16051l.c() && (aVarA = com.huawei.openalliance.ad.ppskit.utils.ap.a(this.f16050k)) != null) {
            appConfigReq.k(aVarA.a());
        }
    }

    private void a(EventReportRsp eventReportRsp, EventReportRsp eventReportRsp2) {
        if (eventReportRsp != null) {
            if (eventReportRsp.responseCode == 0) {
                eventReportRsp2.responseCode = 0;
            }
            List<AdEventResultV2> listC = eventReportRsp2.c();
            if (listC == null) {
                listC = new ArrayList<>();
            }
            List<AdEventResult> listA = eventReportRsp2.a();
            if (listA == null) {
                listA = new ArrayList<>();
            }
            List<AdEventResult> listA2 = eventReportRsp.a();
            if (listA2 != null) {
                listA.addAll(listA2);
            }
            List<AdEventResultV2> listC2 = eventReportRsp.c();
            if (listC2 != null) {
                listC.addAll(listC2);
            }
            eventReportRsp2.a(listA);
            eventReportRsp2.b(listC);
        }
    }

    private void a(Integer num, Device device, String str, Boolean bool, String str2) {
        if (bool != null) {
            device.l(bool.booleanValue() ? "0" : "1");
        }
        lw.a(f16043c, "configOaid npa: %s", num);
        if (this.f16051l.bF(str2) == 1 || num == null || 1 != num.intValue()) {
            device.k(str);
        } else {
            device.k(null);
        }
    }

    private void a(Integer num, Device device, String str, Boolean bool, boolean z10, String str2) {
        int iBa = af.a(this.f16050k).ba(str2);
        if (!this.f16051l.h(str2, 0)) {
            a(device, (List<String>) null, (Integer) null, "mediaColInsAppSwitch is off");
            return;
        }
        if (iBa == 0) {
            a(device, (List<String>) null, (Integer) null, "INSAPPS CLOSE");
            return;
        }
        if (iBa == 2) {
            a(device, com.huawei.openalliance.ad.ppskit.utils.f.s(this.f16050k), Integer.valueOf(com.huawei.openalliance.ad.ppskit.utils.f.t(this.f16050k)), "INSAPPS OPEN");
            return;
        }
        if (iBa == 1) {
            if (TextUtils.isEmpty(str) || ((bool != null && bool.booleanValue()) || "1".equals(af.a(this.f16050k).aX(str2)) || ((num != null && 1 == num.intValue()) || z10 || com.huawei.openalliance.ad.ppskit.utils.f.b(this.f16050k, false) == 1 || "0".equals(device.C())))) {
                a(device, com.huawei.openalliance.ad.ppskit.utils.f.s(this.f16050k), Integer.valueOf(com.huawei.openalliance.ad.ppskit.utils.f.t(this.f16050k)), "INSAPPS NON PERSONALIZED");
            } else {
                a(device, (List<String>) null, (Integer) null, "INSAPPS PERSONALIZED");
            }
        }
    }

    private void a(String str, AdSlotParam adSlotParam, AdSlot30 adSlot30, int i10) {
        if (bp.b(i10) && adSlotParam.S().booleanValue()) {
            adSlot30.c(ak.a(this.f16050k).b(str, adSlotParam.R()));
        }
    }

    private void a(String str, AdSlotParam adSlotParam, AdSlot30 adSlot30, int i10, String str2, Integer num) {
        String strQ = adSlotParam.Q();
        if (i10 == 1) {
            adSlot30.c(ak.a(this.f16050k).a(str, adSlotParam.R()));
            adSlot30.d(n.b(this.f16050k).e(str2, str));
        } else {
            Map<Integer, Integer> map = f16041a;
            if (!map.containsKey(Integer.valueOf(i10))) {
                return;
            }
            Map<Integer, Integer> map2 = f16042b;
            if (!map2.containsKey(Integer.valueOf(i10)) || Integer.parseInt(strQ) < map.get(Integer.valueOf(i10)).intValue() || num == null || num.intValue() < map2.get(Integer.valueOf(i10)).intValue()) {
                return;
            }
            Boolean boolS = adSlotParam.S();
            if ((3 == i10 || 9 == i10) && a(boolS)) {
                return;
            } else {
                adSlot30.c(ak.a(this.f16050k).a(str, adSlotParam.R()));
            }
        }
        adSlot30.b(strQ);
    }

    private void a(String str, AdSlotParam adSlotParam, AdContentReq adContentReq) {
        Location locationP = adSlotParam.p();
        if (this.f16051l.h(str, 2) && locationP != null && locationP.h()) {
            locationP.a(System.currentTimeMillis());
            adContentReq.a(locationP);
        }
    }

    private void a(String str, AdSlotParam adSlotParam, Integer num, boolean z10, AdContentReq adContentReq) {
        Pair<String, Boolean> pairA;
        Device deviceI = adContentReq.i();
        String strH = adSlotParam.h();
        Boolean boolI = adSlotParam.i();
        if ((TextUtils.isEmpty(strH) || boolI == null) && (pairA = xt.a(this.f16050k, str)) != null) {
            strH = (String) pairA.first;
            boolI = (Boolean) pairA.second;
        }
        String str2 = strH;
        Boolean bool = boolI;
        a(num, deviceI, str2, bool, str);
        a(deviceI);
        a(num, deviceI, str2, bool, z10, str);
        deviceI.r(adSlotParam.s());
        deviceI.C(com.huawei.openalliance.ad.ppskit.utils.f.g(this.f16050k));
        deviceI.A(com.huawei.openalliance.ad.ppskit.utils.ah.a(this.f16050k, str));
        deviceI.i(adSlotParam.P());
        deviceI.j((Integer) 1);
        Integer numE = adSlotParam.E();
        Integer numF = adSlotParam.F();
        if (numE == null && numF == null) {
            deviceI.b(Integer.valueOf(com.huawei.openalliance.ad.ppskit.utils.ah.h(this.f16050k) ? 1 : 0));
            deviceI.a(Integer.valueOf(com.huawei.openalliance.ad.ppskit.utils.ah.x(this.f16050k) ? 1 : 0));
        } else {
            deviceI.a(numF);
            deviceI.b(numE);
        }
        if (s.a(this.f16050k).c()) {
            deviceI.K(adSlotParam.N());
        }
        a(deviceI, str, adSlotParam);
    }

    private void a(String str, AdContentReq adContentReq) {
        if (com.huawei.openalliance.ad.ppskit.utils.ah.z(this.f16050k)) {
            return;
        }
        int iCg = this.f16051l.cg(str);
        boolean zCe = this.f16051l.ce(str);
        boolean zCf = this.f16051l.cf(str);
        lw.b(f16043c, "report allowed: %s, tag allowed: %s, audId allowed: %s", Integer.valueOf(iCg), Boolean.valueOf(zCe), Boolean.valueOf(zCf));
        if (2 == iCg) {
            return;
        }
        if (1 == iCg) {
            a(adContentReq, str, zCe, zCf);
            return;
        }
        String strQ = adContentReq.i().q();
        if (de.a(strQ) || aw.ex.equals(strQ)) {
            a(adContentReq, str, zCe, zCf);
        }
    }

    private void a(final String str, final String str2, final int i10, final String str3, final int i11, final int i12, final String str4, final long j10, final boolean z10, final Response response, final AdTimeStatistics adTimeStatistics, final boolean z11) {
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.handlers.z.3
            @Override // java.lang.Runnable
            public void run() {
                av avVar = new av(z.this.f16050k);
                avVar.b(str2);
                String strB = bq.b(adTimeStatistics);
                if (z.this.a(i11)) {
                    avVar.a(str, str3, i10, i11, j10, z10, response, strB, z11);
                } else {
                    avVar.a(str, str3, i10, i12, str4, i11, j10, z10, response);
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean a(int i10) {
        return i10 >= 200 && i10 < 300 && i10 != 204;
    }

    private boolean a(Boolean bool) {
        return bool == null || !bool.booleanValue();
    }

    private AdContentReq b(String str, int i10, AdSlotParam adSlotParam) {
        return a(str, i10, adSlotParam, (List<String>) null, (List<String>) null, (List<String>) null, (String) null, 1);
    }

    private AppConfigReq b(String str, String str2, fe feVar) {
        if (feVar == null) {
            lw.b(f16043c, "SDK parameter is null");
            return null;
        }
        AppConfigReq appConfigReq = new AppConfigReq(feVar.a());
        appConfigReq.d(this.f16051l.g(str));
        appConfigReq.f(com.huawei.openalliance.ad.ppskit.utils.ah.b(this.f16050k));
        appConfigReq.g(str2);
        String strO = de.o(str2);
        appConfigReq.j(strO);
        appConfigReq.h(com.huawei.openalliance.ad.ppskit.utils.ah.a(this.f16050k, str));
        Pair<String, Boolean> pairA = xt.a(this.f16050k, str);
        if (pairA != null) {
            appConfigReq.e((String) pairA.first);
        }
        a(appConfigReq);
        appConfigReq.i(String.valueOf(aq.f14161b));
        App app = new App();
        app.c(str);
        app.h(com.huawei.openalliance.ad.ppskit.utils.ah.b(this.f16050k, str));
        appConfigReq.a(app);
        Device device = new Device();
        device.a(this.f16050k);
        device.i(feVar.d());
        device.j((Integer) 1);
        appConfigReq.a(device);
        appConfigReq.l((Long.parseLong(strO) < aw.f14321kb || TextUtils.isEmpty(this.f16051l.bI(str))) ? this.f16051l.bI(str) : feVar.c());
        if (!de.a(feVar.b())) {
            appConfigReq.a(ak.a(this.f16050k).d(str));
            appConfigReq.m(feVar.b());
        }
        appConfigReq.b(ak.a(this.f16050k).e(str));
        return appConfigReq;
    }

    private static kg b(Context context) {
        kg kgVar;
        synchronized (f16045e) {
            try {
                if (f16044d == null) {
                    f16044d = new z(context);
                }
                kgVar = f16044d;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return kgVar;
    }

    private of b(String str) {
        of ofVar;
        synchronized (this.f16059t) {
            try {
                if (this.f16054o == null || this.f16056q != this.f16051l.o(str)) {
                    this.f16056q = this.f16051l.o(str);
                    b();
                }
                ofVar = this.f16054o;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return ofVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v3 */
    /* JADX WARN: Type inference failed for: r1v4, types: [int] */
    /* JADX WARN: Type inference failed for: r1v8 */
    private Integer b(RequestOptions requestOptions) {
        Boolean boolR = requestOptions != null ? requestOptions.r() : null;
        return Integer.valueOf((int) (boolR != null ? boolR.booleanValue() : 0));
    }

    private Map<String, String> b(final String str, final AdSlotParam adSlotParam, final AdContentReq adContentReq) {
        if (com.huawei.openalliance.ad.ppskit.utils.ah.z(this.f16050k)) {
            return null;
        }
        final cp cpVarA = cp.a(this.f16050k);
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.handlers.z.2
            @Override // java.lang.Runnable
            public void run() {
                Long lE;
                Long lF;
                long jAx = z.this.f16051l.ax(str);
                Device deviceI = adContentReq.i();
                HashMap map = new HashMap();
                try {
                    Integer numK = com.huawei.openalliance.ad.ppskit.utils.ah.k(z.this.f16050k, jAx);
                    if (numK != null) {
                        map.put(fj.f14971e, Integer.toString(numK.intValue()));
                    }
                    Integer numL = com.huawei.openalliance.ad.ppskit.utils.ah.l(z.this.f16050k, jAx);
                    if (numL != null) {
                        map.put(fj.f14972f, Integer.toString(numL.intValue()));
                    }
                    map.put(fj.f14973g, com.huawei.openalliance.ad.ppskit.utils.ah.h(z.this.f16050k, jAx));
                    map.put(fj.f14976k, com.huawei.openalliance.ad.ppskit.utils.ah.x(z.this.f16050k) ? "1" : "0");
                    map.put(fj.f14967a, com.huawei.openalliance.ad.ppskit.utils.f.x(z.this.f16050k));
                    map.put(fj.f14968b, com.huawei.openalliance.ad.ppskit.utils.f.w(z.this.f16050k));
                    if (deviceI != null) {
                        lE = deviceI.J();
                        lF = deviceI.M();
                    } else {
                        lE = com.huawei.openalliance.ad.ppskit.utils.ah.e(z.this.f16050k, jAx);
                        lF = com.huawei.openalliance.ad.ppskit.utils.ah.f(z.this.f16050k, jAx);
                    }
                    if (lE != null) {
                        map.put(fj.f14969c, Long.toString(lE.longValue()));
                    }
                    if (lF != null) {
                        map.put(fj.f14970d, Long.toString(lF.longValue()));
                    }
                    map.put(fj.j, cp.a(z.this.f16050k).ad());
                    if (ay.b(z.this.f16050k.getApplicationContext()) && bs.b(z.this.f16050k, str).c() && z.this.f16051l.aq(str)) {
                        String strA = com.huawei.openalliance.ad.ppskit.utils.ah.a(z.this.f16050k, jAx);
                        if (!de.a(strA)) {
                            map.put(fj.f14974h, t.a(strA.getBytes("UTF-8")));
                        }
                        map.put(fj.f14975i, com.huawei.openalliance.ad.ppskit.utils.ah.b(z.this.f16050k, jAx));
                    }
                    Integer numG = adSlotParam.G();
                    if (numG != null) {
                        map.put(fj.f14978m, Integer.toString(numG.intValue()));
                    }
                    Map<String, String> mapB = xd.a().b();
                    if (!bv.a(mapB)) {
                        map.putAll(mapB);
                    }
                } catch (Throwable th2) {
                    lw.c(z.f16043c, "config tag error:%s", th2.getClass().getSimpleName());
                }
                cpVarA.a(map);
            }
        });
        return cpVarA.am();
    }

    private Map<String, List<String>> b(List<CachedContentTplate> list) {
        HashMap map = new HashMap();
        if (!br.a(list)) {
            for (CachedContentTplate cachedContentTplate : list) {
                if (cachedContentTplate != null) {
                    map.put(cachedContentTplate.a(), cachedContentTplate.b());
                }
            }
        }
        return map;
    }

    private void b() {
        lw.b(f16043c, "createThirdRequester lib switch: %d", Integer.valueOf(this.f16056q));
        this.f16054o = (of) new com.huawei.openalliance.ad.ppskit.net.http.d.a(this.f16050k).c(this.f16056q).b(new oc()).a(true).b(false).h().a(of.class);
    }

    private boolean b(Device device) {
        if (!TextUtils.equals("1", device.r()) || TextUtils.isEmpty(device.q())) {
            return !TextUtils.equals("1", device.C()) || TextUtils.isEmpty(device.B());
        }
        return false;
    }

    private int c(String str) {
        String str2;
        String str3;
        if (!ay.b(this.f16050k) && ay.h()) {
            Integer npaAccordingToServerConsent = Consent.getInstance(this.f16050k).getNpaAccordingToServerConsent();
            if (npaAccordingToServerConsent != null) {
                lw.b(f16043c, "fat sdk, got npa according to server consent: %s", npaAccordingToServerConsent);
                return npaAccordingToServerConsent.intValue();
            }
            str2 = f16043c;
            str3 = "fat sdk, no cached consent status.";
        } else {
            if (this.f16051l.bG(str)) {
                Integer numAn = this.f16051l.an(str);
                int iIntValue = numAn.intValue();
                if (2 == iIntValue) {
                    return -1;
                }
                lw.b(f16043c, "got npa according to consent result status: %s", numAn);
                return iIntValue;
            }
            str2 = f16043c;
            str3 = "need consent: false";
        }
        lw.b(str2, str3);
        return -1;
    }

    private EventReportRsp c(String str, List<AdEvent> list) {
        if (list == null || list.isEmpty()) {
            lw.c(f16043c, "fail to upload cache events, events is empty");
            return null;
        }
        AnalysisReportReq analysisReportReq = new AnalysisReportReq(list);
        try {
            Map<String, String> mapA = a(analysisReportReq, aq.f14160a, str, (String) null);
            oh.a(mapA);
            Response<EventReportRsp> responseA = a(str).a(analysisReportReq, mapA, com.huawei.openalliance.ad.ppskit.utils.g.a(str));
            if (responseA != null) {
                EventReportRsp eventReportRspB = responseA.b();
                if (eventReportRspB == null) {
                    return eventReportRspB;
                }
                eventReportRspB.responseCode = responseA.a() == 200 ? 0 : 1;
                return eventReportRspB;
            }
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("uploadEvents:", f16043c, th2);
        }
        return null;
    }

    private List<AdEvent> c(List<AdEvent> list) {
        ArrayList arrayList = new ArrayList();
        Iterator<AdEvent> it = list.iterator();
        while (it.hasNext()) {
            AdEvent next = it.next();
            if (bj.N.equals(next.i())) {
                it.remove();
                arrayList.add(next);
            }
        }
        return arrayList;
    }

    private void c() {
        og ogVarA = og.a(this.f16050k);
        boolean zA = ogVarA.a();
        boolean zB = ogVarA.b();
        int i10 = zA ? 2 : this.f16055p;
        this.f16057r = zA;
        lw.b(f16043c, "isNetworkKitEnable: %s, isQuicEnable: %s, lib switch: %s", Boolean.valueOf(zA), Boolean.valueOf(zB), Integer.valueOf(this.f16055p));
        this.f16053n = (od) new com.huawei.openalliance.ad.ppskit.net.http.d.a(this.f16050k).c(i10).a(new ob()).b(new oc()).c(zB).h().a(od.class);
    }

    private void d(String str) {
        if (this.f16052m == null) {
            this.f16052m = ad.a(this.f16050k);
        }
        kj kjVar = this.f16052m;
        if (kjVar != null) {
            kjVar.b(str);
        }
    }

    private boolean d() {
        int i10 = Build.VERSION.SDK_INT;
        if (i10 >= 26) {
            return (!s.b(this.f16050k) && i10 < 28 && s.a(this.f16050k).a(this.f16050k)) || s.a();
        }
        return true;
    }

    private Response e(String str) {
        Throwable th2;
        BufferedInputStream bufferedInputStream;
        Response response = new Response();
        ByteArrayInputStream byteArrayInputStream = null;
        try {
            pj pjVarA = pj.a.a(AdContentRsp.class);
            ByteArrayInputStream byteArrayInputStream2 = new ByteArrayInputStream((str == null ? "" : str).getBytes(Charset.defaultCharset()));
            try {
                bufferedInputStream = new BufferedInputStream(byteArrayInputStream2);
                int i10 = str == null ? -1 : 200;
                try {
                    int iAvailable = bufferedInputStream.available();
                    response.a(i10);
                    response.a(pjVarA.a(i10, bufferedInputStream, iAvailable, new oc()));
                    dd.a((Closeable) byteArrayInputStream2);
                    dd.a((Closeable) bufferedInputStream);
                    lw.b(f16043c, "end request");
                    return response;
                } catch (Throwable th3) {
                    th2 = th3;
                    byteArrayInputStream = byteArrayInputStream2;
                    try {
                        lw.c(f16043c, "fillResponseData error");
                        response.a(th2);
                        dd.a((Closeable) byteArrayInputStream);
                        dd.a((Closeable) bufferedInputStream);
                        return response;
                    } finally {
                        dd.a((Closeable) byteArrayInputStream);
                        dd.a((Closeable) bufferedInputStream);
                        lw.b(f16043c, "end request");
                    }
                }
            } catch (Throwable th4) {
                th2 = th4;
                bufferedInputStream = null;
            }
        } catch (Throwable th5) {
            th2 = th5;
            bufferedInputStream = null;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kg
    public Pair<AppConfigRsp, String> a(String str, String str2, fe feVar) {
        try {
            AppConfigReq appConfigReqB = b(str, str2, feVar);
            Response<AppConfigRsp> responseA = a(str).a(this.f16051l.bK(str), appConfigReqB, a(appConfigReqB, aq.f14160a, str, (String) null), com.huawei.openalliance.ad.ppskit.utils.g.a(str));
            if (responseA != null && responseA.b() != null) {
                AppConfigRsp appConfigRspB = responseA.b();
                d(appConfigRspB.W());
                this.f16051l.a(str, appConfigRspB.l());
                appConfigRspB.responseCode = responseA.a() == 200 ? 0 : 1;
                return new Pair<>(appConfigRspB, responseA.r());
            }
        } catch (Throwable unused) {
            lw.c(f16043c, "requestAppConfig Exception");
        }
        return null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kg
    public AdContentReq a(String str, int i10, AdSlotParam adSlotParam) {
        AdContentReq adContentReqB = b(str, i10, adSlotParam);
        Device deviceI = adContentReqB.i();
        deviceI.a();
        adContentReqB.a(deviceI);
        adContentReqB.a((Location) null);
        return adContentReqB;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kg
    public EventReportRsp a(String str, List<AdEvent> list) {
        EventReportRsp eventReportRsp = null;
        if (list == null || list.isEmpty()) {
            lw.c(f16043c, "fail to upload cache events, events is empty");
            return null;
        }
        List<AdEvent> listC = c(list);
        EventReportRsp eventReportRspC = !listC.isEmpty() ? c(str, listC) : null;
        if (list.isEmpty()) {
            return eventReportRspC;
        }
        EventReportReq eventReportReq = new EventReportReq(list);
        try {
            Response<EventReportRsp> responseA = a(str).a(eventReportReq, a(eventReportReq, aq.f14160a, str, (String) null), com.huawei.openalliance.ad.ppskit.utils.g.a(str));
            if (responseA == null) {
                return null;
            }
            EventReportRsp eventReportRspB = responseA.b();
            try {
                String strD = responseA.d();
                if (strD == null) {
                    strD = String.valueOf(responseA.a());
                }
                if (eventReportRspB != null) {
                    eventReportRspB.responseCode = responseA.a() == 200 ? 0 : 1;
                    eventReportRspB.errorReason = strD;
                    eventReportRsp = eventReportRspB;
                } else {
                    EventReportRsp eventReportRsp2 = new EventReportRsp();
                    try {
                        eventReportRsp2.responseCode = 1;
                        eventReportRsp2.errorReason = strD;
                        eventReportRsp = eventReportRsp2;
                    } catch (IllegalArgumentException e10) {
                        eventReportRsp = eventReportRsp2;
                        e = e10;
                    } catch (Exception e11) {
                        eventReportRsp = eventReportRsp2;
                        e = e11;
                        lw.c(f16043c, "uploadEvents Exception");
                        if (eventReportRsp == null) {
                            eventReportRsp = new EventReportRsp();
                            eventReportRsp.errorReason = e.getClass().getSimpleName();
                            eventReportRsp.responseCode = 1;
                            a(eventReportRspC, eventReportRsp);
                        }
                        return eventReportRsp;
                    }
                }
                a(eventReportRspC, eventReportRsp);
                return eventReportRsp;
            } catch (IllegalArgumentException e12) {
                e = e12;
                eventReportRsp = eventReportRspB;
            } catch (Exception e13) {
                e = e13;
                eventReportRsp = eventReportRspB;
            }
        } catch (IllegalArgumentException e14) {
            e = e14;
        } catch (Exception e15) {
            e = e15;
        }
        lw.c(f16043c, "uploadEvents IllegalArgumentException");
        if (eventReportRsp == null) {
            eventReportRsp = new EventReportRsp();
            eventReportRsp.responseCode = 1;
            eventReportRsp.errorReason = e.getClass().getSimpleName();
            a(eventReportRspC, eventReportRsp);
        }
        return eventReportRsp;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kg
    public InstallAuthRsp a(InstallAuthReq installAuthReq) {
        if (installAuthReq == null || TextUtils.isEmpty(installAuthReq.g()) || TextUtils.isEmpty(installAuthReq.h()) || TextUtils.isEmpty(installAuthReq.k()) || TextUtils.isEmpty(installAuthReq.o())) {
            lw.c(f16043c, "fail to auth, parameter is null");
            return null;
        }
        try {
            Response<InstallAuthRsp> responseA = a(installAuthReq.g()).a(installAuthReq, a(installAuthReq, aq.f14160a, this.f16050k.getPackageName(), (String) null), com.huawei.openalliance.ad.ppskit.utils.g.a(installAuthReq.g()));
            if (responseA != null) {
                return responseA.b();
            }
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("installAuth:", f16043c, th2);
        }
        return null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kg
    public PermissionRsp a(String str, String str2, String str3, String str4, String str5, int i10, int i11) {
        String str6;
        String str7;
        try {
            PermissionReq permissionReq = new PermissionReq(str3, str4, str5, i10, i11);
            Response<PermissionRsp> responseA = a(str).a(permissionReq, a(permissionReq, aq.f14160a, str, str2), com.huawei.openalliance.ad.ppskit.utils.g.a(str));
            if (responseA != null) {
                return responseA.b();
            }
            return null;
        } catch (IllegalArgumentException unused) {
            str6 = f16043c;
            str7 = "requestPermission IllegalArgumentException";
            lw.c(str6, str7);
            return null;
        } catch (Exception unused2) {
            str6 = f16043c;
            str7 = "requestPermission Exception";
            lw.c(str6, str7);
            return null;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kg
    public ThirdReportRsp a(String str, String str2) {
        String str3;
        String str4;
        if (de.a(str2)) {
            lw.d(f16043c, "fail to report to thirdParty event, thirdParty url is empty");
            return null;
        }
        try {
            Response<String> responseA = b(str).a(str2, this.f16051l.p(str));
            ThirdReportRsp thirdReportRsp = new ThirdReportRsp();
            int iA = responseA.a();
            thirdReportRsp.a(iA);
            thirdReportRsp.responseCode = ((iA < 200 || iA >= 300) && iA != 302) ? 1 : 0;
            thirdReportRsp.errorReason = responseA.d();
            return thirdReportRsp;
        } catch (IllegalArgumentException unused) {
            str3 = f16043c;
            str4 = "reportThirdPartyEvent IllegalArgumentException";
            lw.c(str3, str4);
            return null;
        } catch (Exception unused2) {
            str3 = f16043c;
            str4 = "reportThirdPartyEvent exception";
            lw.c(str3, str4);
            return null;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kg
    public Response<AdContentRsp> a(String str, String str2, int i10, AdSlotParam adSlotParam, List<String> list, List<String> list2, List<String> list3, String str3, long j10, List<Long> list4, AdTimeStatistics adTimeStatistics, boolean z10, int i11) {
        adTimeStatistics.d(j10);
        AdContentReq adContentReqA = a(str, i10, adSlotParam, list, list2, list3, de.o(str2), i11);
        adTimeStatistics.c(System.currentTimeMillis());
        lw.b(f16043c, "do ad req");
        adContentReqA.d(str3);
        if (ay.b(this.f16050k)) {
            adContentReqA.e(str2);
        }
        if (!br.a(list4)) {
            adContentReqA.f(list4);
        }
        if (!adSlotParam.k()) {
            new tc(this.f16050k).a(adContentReqA);
        }
        return a(str, str2, adContentReqA, i10, str3, j10, adTimeStatistics, z10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kg
    public Response<String> a(String str, String str2, AdContentReq adContentReq) {
        return a(str).b(this.f16051l.aG(str), adContentReq, a(adContentReq, aq.f14160a, str, str2), com.huawei.openalliance.ad.ppskit.utils.g.a(str));
    }

    @Override // com.huawei.openalliance.ad.ppskit.kg
    public Response<String> a(String str, String str2, AdContentReq adContentReq, List<String> list, int i10) {
        if (adContentReq == null) {
            return null;
        }
        if (!b.a(this.f16050k, str)) {
            return a(str, str2, adContentReq);
        }
        lw.b(f16043c, "request from ad rec engine for fat");
        return b.a(this.f16050k, str, str2, adContentReq, list, i10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kg
    public Response<String> a(String str, String str2, AdContentRsp adContentRsp, List<String> list, int i10, List<String> list2) {
        if (b.a(this.f16050k, str)) {
            lw.b(f16043c, "api request from ad rec engine for fat");
            return b.a(this.f16050k, str, adContentRsp, list, i10, list2);
        }
        Response<String> response = new Response<>();
        response.a(200);
        response.a(bq.b(adContentRsp));
        return response;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kg
    public com.huawei.openalliance.ad.ppskit.sourcefetch.d a(SourceParam sourceParam) {
        return new com.huawei.openalliance.ad.ppskit.sourcefetch.b(this.f16050k, sourceParam).a();
    }

    @Override // com.huawei.openalliance.ad.ppskit.kg
    public Map<Integer, AdContentRsp> a(String str, String str2, String str3, long j10, List<String> list) {
        HashMap map = new HashMap(4);
        Response responseE = e(str3);
        responseE.c(1);
        AdContentRsp adContentRsp = (AdContentRsp) responseE.b();
        long jD = ay.d() - j10;
        if (adContentRsp == null) {
            a(str, str2, -1, "", -1, responseE.a(), responseE.d(), jD, false, responseE, null, false);
            return map;
        }
        adContentRsp.responseCode = responseE.a() == 200 ? 0 : 1;
        String strN = adContentRsp.n();
        this.f16051l.b(str, adContentRsp.i());
        return a(str, str2, map, adContentRsp, list, strN, responseE, jD);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kg
    public void a(String str, String str2, AdPreReq adPreReq) {
        try {
            lw.b(f16043c, "pre request response: %s", Integer.valueOf(a(str).a(this.f16051l.aG(str), adPreReq, a(adPreReq, aq.f14160a, str, str2), com.huawei.openalliance.ad.ppskit.utils.g.a(str)).a()));
        } catch (Throwable unused) {
            lw.b(f16043c, "preReq error.");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kg
    public AppDataCollectionRsp b(String str, List<AppCollection> list) {
        String str2;
        String str3;
        if (list != null && list.size() != 0) {
            AppDataCollectionReq appDataCollectionReq = new AppDataCollectionReq();
            appDataCollectionReq.a(list);
            try {
                Response<AppDataCollectionRsp> responseA = a(str).a(this.f16051l.aG(str), appDataCollectionReq, a(str, appDataCollectionReq), com.huawei.openalliance.ad.ppskit.utils.g.a(str));
                if (responseA != null) {
                    return responseA.b();
                }
            } catch (IllegalArgumentException unused) {
                str2 = f16043c;
                str3 = "reportAppDataCollection IllegalArgumentException";
                lw.c(str2, str3);
            } catch (Exception unused2) {
                str2 = f16043c;
                str3 = "reportAppDataCollection Exception";
                lw.c(str2, str3);
            }
        }
        return null;
    }
}
