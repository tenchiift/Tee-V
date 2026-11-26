package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import android.util.Pair;
import com.huawei.openalliance.ad.ppskit.beans.inner.LocationSwitches;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AdTimeStatistics;
import com.huawei.openalliance.ad.ppskit.beans.metadata.App;
import com.huawei.openalliance.ad.ppskit.beans.metadata.DelayInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Location;
import com.huawei.openalliance.ad.ppskit.beans.metadata.SpareCheckResult;
import com.huawei.openalliance.ad.ppskit.beans.metadata.v3.TemplateData;
import com.huawei.openalliance.ad.ppskit.beans.parameter.AdSlotParam;
import com.huawei.openalliance.ad.ppskit.beans.parameter.RequestOptions;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentReq;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.net.http.Response;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dm;
import com.huawei.openalliance.ad.ppskit.utils.h;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class sx implements uy {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17613a = "sx";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static a f17614b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Context f17615c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private jx f17616d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private kn f17617e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private kg f17618f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private jw f17619g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private String f17620h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private DelayInfo f17621i = new DelayInfo();
    private boolean j;

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.sx$16, reason: invalid class name */
    public class AnonymousClass16 implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ vl f17643a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ String f17644b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ AdContentRsp f17645c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ AdSlotParam f17646d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        final /* synthetic */ long f17647e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        final /* synthetic */ int f17648f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        final /* synthetic */ int f17649g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        final /* synthetic */ vj f17650h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        final /* synthetic */ ux f17651i;

        public AnonymousClass16(vl vlVar, String str, AdContentRsp adContentRsp, AdSlotParam adSlotParam, long j, int i10, int i11, vj vjVar, ux uxVar) {
            this.f17643a = vlVar;
            this.f17644b = str;
            this.f17645c = adContentRsp;
            this.f17646d = adSlotParam;
            this.f17647e = j;
            this.f17648f = i10;
            this.f17649g = i11;
            this.f17650h = vjVar;
            this.f17651i = uxVar;
        }

        @Override // java.lang.Runnable
        public void run() {
            tx txVar = new tx(sx.this.f17615c, this.f17643a.b(this.f17644b, this.f17645c, this.f17646d.n()), true, this.f17646d.n());
            txVar.a(this.f17647e, this.f17648f, this.f17649g);
            txVar.a(this.f17647e, this.f17649g);
            this.f17650h.a(this.f17647e, this.f17649g);
            com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.sx.16.1
                @Override // java.lang.Runnable
                public void run() {
                    com.huawei.openalliance.ad.ppskit.utils.by.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.sx.16.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            try {
                                lw.a(sx.f17613a, "deleteInvalidContents");
                                AnonymousClass16.this.f17650h.a();
                            } catch (Throwable th2) {
                                lw.c(sx.f17613a, "deleteInvalidContents err: %s", th2.getClass().getSimpleName());
                            }
                        }
                    }, com.huawei.openalliance.ad.ppskit.handlers.af.a(sx.this.f17615c).bW(AnonymousClass16.this.f17644b));
                    if (AnonymousClass16.this.f17646d.n() == 16) {
                        AnonymousClass16.this.f17650h.a(0L);
                    } else {
                        AnonymousClass16 anonymousClass16 = AnonymousClass16.this;
                        anonymousClass16.f17650h.a(com.huawei.openalliance.ad.ppskit.handlers.af.a(sx.this.f17615c).k(AnonymousClass16.this.f17644b));
                    }
                    AnonymousClass16 anonymousClass17 = AnonymousClass16.this;
                    if (anonymousClass17.f17651i == null) {
                        anonymousClass17.f17650h.b();
                    }
                }
            }, 10, false);
        }
    }

    public interface a {
        void a(Context context, String str);
    }

    public sx(Context context) {
        this.j = false;
        this.f17615c = context.getApplicationContext();
        this.f17616d = com.huawei.openalliance.ad.ppskit.handlers.m.a(context);
        this.f17617e = com.huawei.openalliance.ad.ppskit.handlers.aj.a(context);
        this.f17618f = com.huawei.openalliance.ad.ppskit.handlers.z.a(context);
        this.f17619g = ConfigSpHandler.a(context);
        this.j = s.a(context).c();
    }

    private App a(String str, AdSlotParam adSlotParam) {
        RequestOptions requestOptionsQ;
        String strD = com.huawei.openalliance.ad.ppskit.utils.n.d(this.f17615c, str);
        if (!adSlotParam.z() || com.huawei.openalliance.ad.ppskit.constant.ga.a(str, strD)) {
            App appJ = adSlotParam.j();
            return (appJ != null || (requestOptionsQ = adSlotParam.q()) == null) ? appJ : requestOptionsQ.o();
        }
        lw.c(f17613a, "can not set app info:" + str);
        return null;
    }

    private AdContentRsp a(String str, int i10, AdSlotParam adSlotParam, List<String> list, List<String> list2, List<String> list3, List<Long> list4, boolean z10) {
        return a(str, i10, adSlotParam, list, list2, list3, list4, z10, 1);
    }

    private AdContentRsp a(String str, int i10, AdSlotParam adSlotParam, List<String> list, List<String> list2, List<String> list3, List<Long> list4, boolean z10, int i11) {
        String str2;
        String str3;
        Response<AdContentRsp> response;
        int i12;
        adSlotParam.e(i10);
        if (!uw.a(this.f17615c, str, adSlotParam)) {
            lw.b(f17613a, "request discard");
            return null;
        }
        String strJ = adSlotParam.J();
        if (de.a(strJ) || adSlotParam.k()) {
            strJ = com.huawei.openalliance.ad.ppskit.utils.ay.a();
        }
        String str4 = strJ;
        a(adSlotParam, str);
        long jD = com.huawei.openalliance.ad.ppskit.utils.ay.d();
        Response<AdContentRsp> responseA = this.f17618f.a(str, this.f17620h, i10, adSlotParam, list, list2, list3, str4, jD, list4, this.f17621i.v(), z10, i11);
        AdContentRsp adContentRspB = responseA != null ? responseA.b() : null;
        long jD2 = com.huawei.openalliance.ad.ppskit.utils.ay.d();
        long j = jD2 - jD;
        a(adContentRspB, str);
        a(adSlotParam, responseA, adContentRspB);
        AdContentRsp adContentRspA = uc.a(str, this.f17620h, this.f17615c, adContentRspB, i10);
        a(j, jD, jD2, adContentRspA);
        if (responseA != null && responseA.s() > 0) {
            a().i(responseA.s());
        }
        String strA = a(adSlotParam.j(), str);
        if (adContentRspA != null) {
            adContentRspA.c(str4);
            adContentRspA.d(strA);
            adContentRspA.a(adSlotParam);
            a(str, adContentRspA, i10);
            response = responseA;
            str3 = str;
            i12 = i10;
            str2 = strA;
        } else {
            str2 = strA;
            str3 = str;
            response = responseA;
            i12 = i10;
            a(this.f17615c, str3, this.f17620h, str4, adSlotParam.a(), i12, response);
        }
        a(str3, str4, i12, adSlotParam);
        a(str3, str4, i12, j, adSlotParam, response, z10);
        a(adSlotParam.k(), adSlotParam.a(), str2);
        c(str);
        d(str);
        d();
        a(adContentRspA);
        return adContentRspA;
    }

    private String a(App app, String str) {
        return (app == null || TextUtils.isEmpty(app.c())) ? str : app.c();
    }

    private void a(long j, long j10, long j11, AdContentRsp adContentRsp) {
        long jA = this.f17621i.v().a();
        this.f17621i.b(j);
        this.f17621i.a(jA, j10);
        this.f17621i.g(j11);
        DelayInfo delayInfo = this.f17621i;
        if (adContentRsp == null) {
            delayInfo.d(-1);
            return;
        }
        delayInfo.c(adContentRsp.w());
        this.f17621i.d(adContentRsp.b());
        this.f17621i.c(adContentRsp.u());
    }

    private void a(final Context context, final String str, final String str2, final String str3, final List<String> list, final int i10, final Response response) {
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.sx.2
            @Override // java.lang.Runnable
            public void run() {
                av avVar = new av(context);
                avVar.b(str2);
                avVar.a(str, str3, list, i10, response);
            }
        });
    }

    private void a(AdSlotParam adSlotParam, Response<AdContentRsp> response, AdContentRsp adContentRsp) {
        Integer numL = adSlotParam.L();
        if (numL != null) {
            if (response != null) {
                response.c(numL.intValue());
            }
            if (adContentRsp != null) {
                adContentRsp.f(numL.intValue());
            }
        }
    }

    private void a(AdSlotParam adSlotParam, String str) {
        final Location locationP = adSlotParam.p();
        if (!com.huawei.openalliance.ad.ppskit.utils.ay.b(this.f17615c)) {
            if (com.huawei.openalliance.ad.ppskit.utils.bs.a(this.f17615c, str, adSlotParam.q())) {
                if (locationP == null || !locationP.h()) {
                    adSlotParam.a(ConfigSpHandler.a(this.f17615c).aB());
                    return;
                } else {
                    com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.sx.11
                        @Override // java.lang.Runnable
                        public void run() {
                            ConfigSpHandler.a(sx.this.f17615c).a(locationP);
                        }
                    });
                    return;
                }
            }
            return;
        }
        Boolean boolI = adSlotParam.i();
        if (locationP == null || (!locationP.h() && ConfigSpHandler.a(this.f17615c).l())) {
            if (boolI == null || !boolI.booleanValue() || this.j) {
                Location locationA = com.huawei.openalliance.ad.ppskit.utils.bs.a(this.f17615c, str);
                adSlotParam.a(locationA);
                LocationSwitches locationSwitchesG = locationA.g();
                adSlotParam.f(Integer.valueOf(locationSwitchesG.a()));
                adSlotParam.h(Integer.valueOf(locationSwitchesG.b()));
            }
        }
    }

    private void a(final AdContentRsp adContentRsp) {
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.sx.12
            @Override // java.lang.Runnable
            public void run() {
                com.huawei.openalliance.ad.ppskit.utils.cr.a(sx.this.f17615c, adContentRsp);
            }
        });
    }

    private void a(AdContentRsp adContentRsp, String str) {
        int iB;
        if (adContentRsp == null || TextUtils.isEmpty(str) || (iB = adContentRsp.b()) < 200 || iB >= 300) {
            return;
        }
        e(str);
    }

    private void a(ContentRecord contentRecord) {
        if (contentRecord == null || contentRecord.d() == null || contentRecord.d().I() == null) {
            return;
        }
        h.a(this.f17615c, contentRecord.d().I());
    }

    public static void a(a aVar) {
        f17614b = aVar;
    }

    private void a(final String str, final AdContentRsp adContentRsp, final int i10) {
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.sx.6
            @Override // java.lang.Runnable
            public void run() {
                List<ContentRecord> listA = ts.a(str, sx.this.f17620h, adContentRsp, i10);
                byte[] bArrC = com.huawei.openalliance.ad.ppskit.utils.cw.c(sx.this.f17615c);
                for (ContentRecord contentRecord : listA) {
                    if (contentRecord != null) {
                        contentRecord.a(bArrC);
                        ti tiVar = new ti(sx.this.f17615c, ws.a(sx.this.f17615c, contentRecord.a()));
                        tiVar.a(contentRecord);
                        tiVar.m();
                    }
                }
            }
        });
    }

    private void a(final String str, final vj vjVar, final long j, final int i10, final String str2, int i11) {
        com.huawei.openalliance.ad.ppskit.utils.r.c(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.sx.18
            @Override // java.lang.Runnable
            public void run() {
                ContentRecord contentRecordA = ic.a(str);
                if (contentRecordA != null) {
                    contentRecordA.x(str);
                    ContentRecord contentRecordA2 = vjVar.a(contentRecordA, i10, j, com.huawei.openalliance.ad.ppskit.utils.cw.c(sx.this.f17615c), 0);
                    if (contentRecordA2 == null) {
                        ic.a(str, null);
                        return;
                    }
                    ContentRecord contentRecordA3 = vjVar.a(str, contentRecordA2, i10, com.huawei.openalliance.ad.ppskit.utils.ay.d());
                    lw.a(sx.f17613a, "normal ad downloaded: %s", Boolean.valueOf(contentRecordA3 != null));
                    if (contentRecordA3 != null) {
                        contentRecordA3.C(str2);
                    }
                    ic.a(str, contentRecordA3);
                }
            }
        });
    }

    private void a(final String str, final vj vjVar, long j, final int i10, final String str2, final String str3, final boolean z10, final int i11) {
        com.huawei.openalliance.ad.ppskit.utils.r.c(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.sx.17
            @Override // java.lang.Runnable
            public void run() {
                ContentRecord contentRecordB = ic.b(str);
                ao aoVar = new ao(sx.this.f17615c);
                if (contentRecordB == null) {
                    ax axVar = new ax(str2, str3, i11);
                    axVar.a(str2);
                    axVar.b(str3);
                    axVar.a(i11);
                    aoVar.a(str, axVar, 101, z10, (String) null, (String) null);
                    return;
                }
                String strG = contentRecordB.g();
                String strH = contentRecordB.h();
                SpareCheckResult spareCheckResultA = vjVar.a(contentRecordB);
                ax axVar2 = new ax(str2, str3, i11);
                axVar2.a(str2);
                axVar2.b(strG);
                axVar2.c(strH);
                axVar2.a(i11);
                if (spareCheckResultA == null || !spareCheckResultA.a()) {
                    ic.b(str, null);
                    aoVar.a(str, axVar2, 104, z10, spareCheckResultA == null ? null : spareCheckResultA.b(), spareCheckResultA != null ? spareCheckResultA.c() : null);
                    return;
                }
                contentRecordB.i(spareCheckResultA.b());
                vjVar.a(contentRecordB, contentRecordB.h());
                ContentRecord contentRecordA = vjVar.a(str, contentRecordB, i10, com.huawei.openalliance.ad.ppskit.utils.ay.d());
                ic.b(str, contentRecordA);
                lw.a(sx.f17613a, "spare ad downloaded: %s", Boolean.valueOf(contentRecordA != null));
                if (contentRecordA != null) {
                    contentRecordA.C(str2);
                    contentRecordA.d(true);
                } else {
                    ic.b(str, null);
                    aoVar.a(str, axVar2, 103, z10, (String) null, (String) null);
                }
            }
        });
    }

    private void a(final String str, final String str2, final int i10, final long j, final AdSlotParam adSlotParam, final Response response) {
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.sx.4
            @Override // java.lang.Runnable
            public void run() {
                av avVar = new av(sx.this.f17615c);
                String strB = bq.b(sx.this.f17621i.v());
                avVar.b(sx.this.f17620h);
                avVar.a(str, str2, i10, j, adSlotParam, response, strB, false);
            }
        });
    }

    private void a(final String str, final String str2, final int i10, final long j, final AdSlotParam adSlotParam, final Response response, final boolean z10) {
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.sx.5
            @Override // java.lang.Runnable
            public void run() {
                av avVar = new av(sx.this.f17615c);
                String strB = bq.b(sx.this.f17621i.v());
                avVar.b(sx.this.f17620h);
                avVar.a(str, str2, i10, j, adSlotParam, response, strB, z10);
            }
        });
    }

    private void a(final String str, final String str2, final int i10, final AdSlotParam adSlotParam) {
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.sx.3
            @Override // java.lang.Runnable
            public void run() {
                av avVar = new av(sx.this.f17615c);
                avVar.b(sx.this.f17620h);
                List<String> listA = adSlotParam.a();
                int size = com.huawei.openalliance.ad.ppskit.utils.br.a(listA) ? 0 : listA.size();
                Integer numValueOf = adSlotParam.r() > 0 ? Integer.valueOf(adSlotParam.r()) : null;
                boolean zK = adSlotParam.k();
                AdTimeStatistics adTimeStatistics = new AdTimeStatistics();
                adTimeStatistics.a(sx.this.f17621i.v().a());
                adTimeStatistics.j(sx.this.f17621i.v().j());
                adTimeStatistics.k(sx.this.f17621i.v().k());
                adTimeStatistics.d(sx.this.f17621i.v().d());
                adTimeStatistics.c(sx.this.f17621i.v().c());
                avVar.a(str, str2, i10, size, numValueOf, zK, adTimeStatistics);
            }
        });
    }

    private void a(final boolean z10, final List<String> list, final String str) {
        com.huawei.openalliance.ad.ppskit.utils.r.f(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.sx.1
            @Override // java.lang.Runnable
            public void run() {
                List list2 = list;
                if (list2 == null || list2.size() == 0) {
                    lw.d(sx.f17613a, "slotIds is empty");
                    return;
                }
                String strValueOf = String.valueOf(z10 ? 2 : 1);
                Iterator it = list.iterator();
                while (it.hasNext()) {
                    com.huawei.openalliance.ad.ppskit.utils.m.a(sx.this.f17615c, str, com.huawei.openalliance.ad.ppskit.constant.m.f15163a, strValueOf, (String) it.next(), "");
                }
            }
        });
    }

    private void c(final String str) {
        kl klVarA = com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f17615c);
        if (com.huawei.openalliance.ad.ppskit.utils.ay.b(this.f17615c) || !klVarA.c()) {
            return;
        }
        long jA = com.huawei.openalliance.ad.ppskit.handlers.e.a(this.f17615c).a();
        long jCurrentTimeMillis = System.currentTimeMillis();
        long jAJ = klVarA.aJ(str);
        if (klVarA.aK(str) && jCurrentTimeMillis - jA > 60000 * jAJ && klVarA.h(str, 1)) {
            com.huawei.openalliance.ad.ppskit.utils.by.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.sx.13
                @Override // java.lang.Runnable
                public void run() {
                    q.a(str, sx.this.f17615c, com.huawei.openalliance.ad.ppskit.constant.aw.gE);
                }
            }, ((long) klVarA.aL(str)) * 1000);
        } else {
            lw.a(f17613a, "is ClctSdkInstAppList Enable: %s , clct SdkApplistIntval: %s min", Boolean.valueOf(klVarA.aK(str)), Long.valueOf(jAJ));
        }
    }

    private void d() {
        com.huawei.openalliance.ad.ppskit.utils.r.f(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.sx.14
            @Override // java.lang.Runnable
            public void run() {
                new ik(sx.this.f17615c).a();
            }
        });
    }

    private void d(final String str) {
        final kl klVarA = com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f17615c);
        if (com.huawei.openalliance.ad.ppskit.utils.ay.b(this.f17615c)) {
            return;
        }
        if (dm.a(Calendar.getInstance().get(11))) {
            lw.a(f17613a, "currently is rest, not reportInsApp");
            return;
        }
        String str2 = f17613a;
        lw.a(str2, "report insApp in sdk");
        long jBe = klVarA.be(str);
        long jCurrentTimeMillis = System.currentTimeMillis();
        long jAZ = klVarA.aZ(str);
        if (jAZ == 0 || jCurrentTimeMillis - jBe <= 3600000 * jAZ || !klVarA.h(str, 0)) {
            lw.a(str2, "clct app install list to adserver: %s H", Long.valueOf(jAZ));
        } else {
            com.huawei.openalliance.ad.ppskit.utils.r.b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.sx.15
                @Override // java.lang.Runnable
                public void run() {
                    q.a(str, sx.this.f17615c, com.huawei.openalliance.ad.ppskit.constant.aw.gF);
                    klVarA.e(str, System.currentTimeMillis());
                }
            });
        }
    }

    private void e(final String str) {
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.sx.7
            @Override // java.lang.Runnable
            public void run() {
                sx.this.f17619g.a(str, true);
            }
        });
    }

    private void f(final String str) {
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.sx.9
            @Override // java.lang.Runnable
            public void run() {
                if ("com.huawei.intelligent".equalsIgnoreCase(sx.this.f17615c.getPackageName()) || !com.huawei.openalliance.ad.ppskit.handlers.af.a(sx.this.f17615c).X(str)) {
                    le.b(sx.this.f17615c).a("reportConsent", null, null, null);
                } else {
                    ld.a(sx.this.f17615c).k();
                }
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.uy
    public Pair<String, Map<Integer, AdContentRsp>> a(String str, String str2, String str3, long j, Set<Integer> set) {
        String str4;
        if (new hs(str3).a()) {
            e(str);
            str4 = str3;
        } else {
            str4 = "";
        }
        ArrayList arrayList = new ArrayList();
        Map<Integer, AdContentRsp> mapA = this.f17618f.a(str, str2, str4, j, arrayList);
        long jD = com.huawei.openalliance.ad.ppskit.utils.ay.d() - j;
        Response response = new Response();
        response.c(1);
        String strN = "";
        if (mapA.isEmpty()) {
            a(str, "", -1, jD, (AdSlotParam) null, response);
            return new Pair<>("", mapA);
        }
        for (Map.Entry<Integer, AdContentRsp> entry : mapA.entrySet()) {
            Integer key = entry.getKey();
            int iIntValue = key.intValue();
            AdContentRsp value = entry.getValue();
            strN = value.n();
            if (!set.contains(key)) {
                lw.b(f17613a, "adContentRsp is discard, adType: %s ", key);
                value = null;
            }
            uc.a(str, str2, this.f17615c, value, iIntValue);
            if (value != null) {
                a(str, value, iIntValue);
            }
            response.a(value);
            a(str, strN, iIntValue, jD, (AdSlotParam) null, response);
        }
        a(false, (List<String>) arrayList, str);
        return new Pair<>(strN, mapA);
    }

    public DelayInfo a() {
        return this.f17621i;
    }

    @Override // com.huawei.openalliance.ad.ppskit.uy
    public AdContentRsp a(String str, AdSlotParam adSlotParam, int i10) {
        return a(str, adSlotParam, i10, 1);
    }

    @Override // com.huawei.openalliance.ad.ppskit.uy
    public AdContentRsp a(String str, AdSlotParam adSlotParam, int i10, int i11) {
        if (adSlotParam == null) {
            return null;
        }
        try {
            b(str);
            List<String> listA = adSlotParam.a();
            List<String> listA2 = this.f17616d.a(str, i10, listA);
            List<Long> listC = 16 == i10 ? this.f17616d.c(str, i10, listA) : null;
            adSlotParam.a(a(str, adSlotParam));
            return a(str, i10, adSlotParam, listA2, null, null, listC, false, i11);
        } catch (Throwable th2) {
            lw.c(f17613a, "request splash ad error: %s", th2.getClass().getSimpleName());
            return null;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.uy
    public AdContentRsp a(String str, AdSlotParam adSlotParam, String str2) {
        b(str);
        List<String> listA = this.f17616d.a(str, 60, adSlotParam != null ? adSlotParam.a() : null);
        App appA = a(str, adSlotParam);
        if (appA == null) {
            appA = new App(this.f17615c, str);
        }
        appA.d(str2);
        adSlotParam.a(appA);
        return a(str, 60, adSlotParam, listA, (List<String>) null, (List<String>) null, (List<Long>) null, false);
    }

    @Override // com.huawei.openalliance.ad.ppskit.uy
    public AdContentRsp a(String str, AdSlotParam adSlotParam, String str2, int i10, List<String> list) {
        b(str);
        List<String> listD = this.f17617e.d();
        App appA = a(str, adSlotParam);
        if (appA == null) {
            appA = new App(this.f17615c, str);
        }
        List<String> listA = adSlotParam != null ? adSlotParam.a() : null;
        if (i10 == 3) {
            list = this.f17616d.b(str, 3, listA);
        }
        appA.d(str2);
        adSlotParam.a(appA);
        return a(str, i10, adSlotParam, list, (List<String>) null, listD, (List<Long>) null, false);
    }

    @Override // com.huawei.openalliance.ad.ppskit.uy
    public AdContentRsp a(String str, AdSlotParam adSlotParam, boolean z10) {
        String str2;
        List<String> list;
        b(str);
        if (adSlotParam == null) {
            return null;
        }
        List<String> listA = adSlotParam.a();
        adSlotParam.a(a(str, adSlotParam));
        if (z10) {
            str2 = str;
            List<String> listA2 = this.f17616d.a(str2, 7, listA, System.currentTimeMillis());
            if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listA2)) {
                list = listA2;
            }
            return a(str2, 7, adSlotParam, list, (List<String>) null, (List<String>) null, (List<Long>) null, z10);
        }
        str2 = str;
        list = null;
        return a(str2, 7, adSlotParam, list, (List<String>) null, (List<String>) null, (List<Long>) null, z10);
    }

    public void a(DelayInfo delayInfo) {
        if (delayInfo != null) {
            this.f17621i = delayInfo;
        } else {
            this.f17621i = new DelayInfo();
        }
    }

    public void a(String str) {
        this.f17620h = str;
    }

    @Override // com.huawei.openalliance.ad.ppskit.uy
    public void a(String str, AdContentRsp adContentRsp, AdSlotParam adSlotParam, vl vlVar, ux uxVar, long j, boolean z10) {
        if (adSlotParam.k()) {
            a(str, adContentRsp, adSlotParam, vlVar, uxVar, j, z10, 1);
        } else {
            a(str, adContentRsp, adSlotParam, vlVar, uxVar, j, z10, 0);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.uy
    public void a(String str, AdContentRsp adContentRsp, AdSlotParam adSlotParam, vl vlVar, ux uxVar, long j, boolean z10, int i10) {
        String str2;
        tx txVar;
        long jD;
        ContentRecord contentRecord;
        String str3;
        String strH;
        if (adContentRsp == null) {
            lw.c(f17613a, "dealResponse adContentRsp is null");
            this.f17621i.b((Integer) (-1));
            if (uxVar != null) {
                uxVar.a(null);
                return;
            }
            return;
        }
        lw.b(f17613a, "dealResponse, preload source: %s", Integer.valueOf(i10));
        this.f17621i.v().h(com.huawei.openalliance.ad.ppskit.utils.ay.d());
        List<ContentRecord> listA = vlVar.a(str, adContentRsp, adSlotParam.n());
        this.f17621i.v().i(com.huawei.openalliance.ad.ppskit.utils.ay.d());
        this.f17621i.g();
        int iB = adSlotParam.b();
        List<String> listA2 = adSlotParam.a();
        String str4 = (listA2 == null || listA2.size() <= 0) ? null : listA2.get(0);
        tx txVar2 = new tx(this.f17615c, listA, false, adSlotParam.n());
        txVar2.a(adContentRsp.e());
        txVar2.b(adContentRsp.g());
        txVar2.a(z10);
        if (uxVar != null && adSlotParam.n() != 16) {
            a(str, txVar2, j, iB, adContentRsp.n(), str4, z10, adSlotParam.n());
            iB = iB;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        ContentRecord contentRecordA = txVar2.a(j, iB, i10);
        this.f17621i.c(jCurrentTimeMillis, System.currentTimeMillis());
        if (uxVar != null && adSlotParam.n() != 16) {
            int i11 = iB;
            a(str, txVar2, j, i11, adContentRsp.n(), i10);
            iB = i11;
        }
        if (contentRecordA != null) {
            jD = com.huawei.openalliance.ad.ppskit.utils.ay.d();
            TemplateData templateDataAX = contentRecordA.aX();
            ContentRecord contentRecordA2 = txVar2.a(str, contentRecordA, iB, jD);
            txVar = txVar2;
            str2 = str;
            if (contentRecordA2 != null) {
                contentRecordA2.C(adContentRsp.n());
                contentRecordA2.F(adContentRsp.q());
                strH = contentRecordA2.h();
                if (contentRecordA2.aV() == -1 || 2 == contentRecordA2.aV()) {
                    contentRecordA2.a(templateDataAX);
                }
            } else {
                strH = null;
            }
            contentRecord = contentRecordA2;
            str3 = strH;
        } else {
            str2 = str;
            txVar = txVar2;
            jD = 0;
            contentRecord = null;
            str3 = null;
        }
        this.f17621i.b(Integer.valueOf(ap.a(adContentRsp, contentRecord, str3, iB, jD, listA)));
        if (uxVar != null) {
            uxVar.a(contentRecord);
        }
        txVar.a(str2);
        a(contentRecord);
        com.huawei.openalliance.ad.ppskit.utils.r.c(new AnonymousClass16(vlVar, str2, adContentRsp, adSlotParam, j, iB, i10, txVar, uxVar));
    }

    @Override // com.huawei.openalliance.ad.ppskit.uy
    public void a(String str, AdContentRsp adContentRsp, tj tjVar, long j) {
        if (adContentRsp == null) {
            lw.c(f17613a, "dealExsplashCacheResponse adContentRsp is null");
            return;
        }
        lw.b(f17613a, "dealExsplashCacheResponse");
        tx txVar = new tx(this.f17615c, tjVar.a(str, adContentRsp, 1), false, 1);
        txVar.a(tjVar.a());
        txVar.b(tjVar.b());
        txVar.a(true);
        txVar.a(j, 1, 1);
        txVar.a();
        txVar.a(com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f17615c).k(str));
        txVar.a(str);
    }

    @Override // com.huawei.openalliance.ad.ppskit.uy
    public void a(final String str, final AdContentRsp adContentRsp, final vl vlVar, final int i10, final long j, final boolean z10) {
        if (adContentRsp == null) {
            lw.b(f17613a, "null == adContentRsp");
        } else {
            lw.b(f17613a, "dealArResponse");
            com.huawei.openalliance.ad.ppskit.utils.r.c(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.sx.10
                @Override // java.lang.Runnable
                public void run() {
                    List<ContentRecord> listA;
                    int i11;
                    if (z10) {
                        listA = vlVar.b(str, adContentRsp, i10);
                        i11 = 1;
                    } else {
                        listA = vlVar.a(str, adContentRsp, i10);
                        i11 = 0;
                    }
                    sw swVar = new sw(sx.this.f17615c, listA, z10, i10);
                    swVar.a(i10);
                    swVar.a(j, i11);
                }
            });
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.uy
    public AdContentReq b(String str, AdSlotParam adSlotParam, int i10) {
        App appA = a(str, adSlotParam);
        if (appA == null) {
            appA = new App(this.f17615c, str);
        }
        adSlotParam.a(appA);
        return this.f17618f.a(str, i10, adSlotParam);
    }

    @Override // com.huawei.openalliance.ad.ppskit.uy
    public AdContentRsp b(String str, AdSlotParam adSlotParam, boolean z10) {
        b(str);
        if (adSlotParam == null) {
            return null;
        }
        List<String> listA = adSlotParam.a();
        adSlotParam.a(a(str, adSlotParam));
        List<String> listB = this.f17616d.b(str, 12, listA);
        if (z10) {
            List<String> listA2 = this.f17616d.a(str, 12, listA, System.currentTimeMillis());
            if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listA2) && !com.huawei.openalliance.ad.ppskit.utils.br.a(listB)) {
                listA2.addAll(listB);
            } else if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listA2)) {
            }
            listB = listA2;
        }
        return a(str, 12, adSlotParam, listB, (List<String>) null, (List<String>) null, (List<Long>) null, z10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.uy
    public void b(final String str) {
        if (s.b(this.f17615c)) {
            if (f17614b != null) {
                com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.sx.8
                    @Override // java.lang.Runnable
                    public void run() {
                        sx.f17614b.a(sx.this.f17615c, str);
                    }
                });
            }
            if (!com.huawei.openalliance.ad.ppskit.utils.ay.b(this.f17615c) && !TextUtils.isEmpty(str)) {
                f(str);
            }
            if (com.huawei.openalliance.ad.ppskit.utils.ah.z(this.f17615c)) {
                return;
            }
            kt ktVarA = ku.a(this.f17615c);
            ktVarA.a(str);
            ktVarA.b(str);
        }
    }
}
