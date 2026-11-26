package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdEventReport;
import com.huawei.openalliance.ad.ppskit.beans.inner.DownloadBlockInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AdEventResult;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AdEventResultV2;
import com.huawei.openalliance.ad.ppskit.beans.metadata.FeedbackInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.PostBackEvent;
import com.huawei.openalliance.ad.ppskit.beans.server.EventReportRsp;
import com.huawei.openalliance.ad.ppskit.constant.bj;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.EventRecord;
import com.huawei.openalliance.ad.ppskit.handlers.b;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class ti implements ve {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17823a = "EventProcessor";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private wz f17824b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private ContentRecord f17825c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private vd f17826d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private kg f17827e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private kl f17828f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private kj f17829g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private Context f17830h;

    public ti(Context context, wz wzVar) {
        this(context, wzVar, null);
    }

    public ti(Context context, wz wzVar, ContentRecord contentRecord) {
        this.f17830h = context.getApplicationContext();
        this.f17824b = wzVar;
        this.f17827e = com.huawei.openalliance.ad.ppskit.handlers.z.a(context);
        this.f17825c = contentRecord;
        this.f17826d = new te(context);
        this.f17828f = com.huawei.openalliance.ad.ppskit.handlers.af.a(context);
        this.f17829g = com.huawei.openalliance.ad.ppskit.handlers.ad.a(this.f17830h);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public EventRecord a(String str, am amVar) {
        if (!this.f17828f.c()) {
            lw.d(f17823a, "fail to create %s analysis event, not enable userInfo.", str);
            return null;
        }
        try {
            EventRecord eventRecord = new EventRecord();
            eventRecord.d(amVar.v() != null ? amVar.v().intValue() : -1);
            eventRecord.c(str);
            eventRecord.d(System.currentTimeMillis());
            eventRecord.f(amVar.bk());
            eventRecord.q(amVar.m());
            lw.b(f17823a, "pkg: %s, create event, type is : %s, rt : %d", amVar.m(), str + " " + amVar.toString(), Integer.valueOf(amVar.aS()));
            return eventRecord;
        } catch (RuntimeException unused) {
            lw.d(f17823a, "createAnalysisEvent RuntimeException");
            return null;
        } catch (Exception unused2) {
            lw.d(f17823a, "createAnalysisEvent error");
            return null;
        }
    }

    private String a(ContentRecord contentRecord, String str, int i10) {
        StringBuilder sb2 = new StringBuilder();
        if (contentRecord == null) {
            return sb2.toString();
        }
        sb2.append(contentRecord.a());
        sb2.append("_");
        sb2.append(contentRecord.h());
        sb2.append("_");
        String strAk = contentRecord.ak();
        if (!TextUtils.isEmpty(strAk)) {
            sb2.append(strAk);
            sb2.append("_");
        }
        if (i10 == 2 || (i10 == 1 && TextUtils.isEmpty(strAk))) {
            sb2.append(contentRecord.f());
            sb2.append("_");
        }
        sb2.append(str);
        return sb2.toString();
    }

    private void a(int i10, EventRecord eventRecord, ul ulVar) {
        String strA;
        boolean z10 = false;
        if (a(i10)) {
            ContentRecord contentRecord = this.f17825c;
            if (contentRecord == null) {
                return;
            }
            strA = a(contentRecord, eventRecord.i(), i10);
            String strAc = this.f17825c.ac();
            lw.a(f17823a, "onAdClick key: %s", strA);
            if (nt.a(this.f17830h, strAc).a(this.f17825c.a(), strA)) {
                lw.b(f17823a, "onAdClick key: %s repeated event", strA);
                if (this.f17828f.aI(strAc)) {
                    eventRecord.c(bj.ai);
                    a(eventRecord, ulVar);
                }
                z10 = true;
            } else {
                lw.b(f17823a, "onAdClick key: %s report event", strA);
                a(eventRecord, ulVar);
                d(ulVar.g());
            }
        } else {
            a(eventRecord, ulVar);
            d(ulVar.g());
            strA = "";
        }
        a("click", i10, strA, z10);
    }

    private void a(int i10, String str, Long l10, Integer num, Integer num2, String str2, Long l11, Boolean bool, tg tgVar) {
        String str3;
        String strA;
        String str4;
        EventRecord eventRecordE = e(str);
        if (b(eventRecordE, str)) {
            return;
        }
        if (l11 != null) {
            eventRecordE.d(l11.longValue());
        }
        boolean z10 = false;
        if (str.equals("imp") && a(i10)) {
            ContentRecord contentRecord = this.f17825c;
            if (contentRecord == null) {
                return;
            }
            strA = a(contentRecord, str, i10);
            String strAc = this.f17825c.ac();
            lw.a(f17823a, "onAdImp key: %s", strA);
            if (nt.a(this.f17830h, strAc).a(this.f17825c.a(), strA)) {
                str4 = str;
                lw.b(f17823a, "onAdImp key: %s repeated event", strA);
                if (this.f17828f.aI(strAc)) {
                    eventRecordE.c(bj.f14407ah);
                    a(eventRecordE, bj.f14407ah, l10, num, num2, bool, tgVar);
                }
                z10 = true;
            } else {
                lw.b(f17823a, "onAdImp key: %s report event", strA);
                a(eventRecordE, str, l10, num, num2, bool, tgVar);
                str4 = str;
                a(str2);
                b(this.f17825c);
                a(this.f17825c, str4);
            }
            str3 = str4;
        } else {
            if (str.equals("imp")) {
                str3 = str;
                a(eventRecordE, str3, l10, num, num2, bool, tgVar);
                a(str2);
                a(this.f17825c, str3);
            } else {
                str3 = str;
                a(eventRecordE, str3, l10, num, num2, bool, tgVar);
            }
            strA = "";
        }
        if (str3.equals("imp")) {
            a(str3, i10, strA, z10);
        }
    }

    private void a(ContentRecord contentRecord, String str) {
        if (contentRecord != null) {
            if ((contentRecord.a() == 12 || contentRecord.a() == 7) && !TextUtils.isEmpty(contentRecord.h()) && TextUtils.equals("imp", str) && com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f17830h).aH(contentRecord.ac()) && !s.a(this.f17830h).c()) {
                lw.a(f17823a, "use Cached Content is %s ", contentRecord.h());
                this.f17826d.b(contentRecord);
            }
        }
    }

    private void a(EventRecord eventRecord) {
        final PostBackEvent postBackEventB = b(eventRecord);
        if (postBackEventB == null || com.huawei.openalliance.ad.ppskit.utils.ah.z(this.f17830h)) {
            return;
        }
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ti.4
            @Override // java.lang.Runnable
            public void run() {
                if (b.a(ti.this.f17830h, postBackEventB.a())) {
                    b.a(ti.this.f17830h, postBackEventB);
                }
            }
        });
    }

    private void a(EventRecord eventRecord, ul ulVar) {
        eventRecord.e(ulVar.b());
        eventRecord.f(ulVar.c());
        eventRecord.a(ulVar.d());
        if (ulVar.f() != null) {
            eventRecord.l(ulVar.e().toString());
        }
        String strI = eventRecord.i();
        lw.a("onAdClick", "cacheAndReportEvent, clickSource: %s", ulVar.e());
        uq uqVarA = up.a(this.f17830h, this.f17824b, strI);
        if (ulVar.i() == null || ulVar.i().booleanValue()) {
            uqVarA.b(strI, eventRecord, false, this.f17825c);
        } else {
            uqVarA.a(strI, eventRecord, false, this.f17825c);
        }
        if ("click".equals(strI)) {
            new tc(this.f17830h, this.f17825c).a(ulVar.j(), ulVar.k(), ulVar.l(), ulVar.d(), ulVar.e());
        }
        if ("click".equals(strI) || bj.ai.equals(strI)) {
            c(strI);
        }
        a(eventRecord);
    }

    private void a(EventRecord eventRecord, String str, Long l10, Integer num, Integer num2, Boolean bool, tg tgVar) {
        ContentRecord contentRecord;
        if (lw.a()) {
            ContentRecord contentRecord2 = this.f17825c;
            lw.a(f17823a, "onAdImpEvent type: %s duration: %s ratio: %s showId: %s source: %s", str, l10, num, contentRecord2 == null ? "" : contentRecord2.f(), num2);
        }
        ContentRecord contentRecord3 = this.f17825c;
        if (contentRecord3 != null && (contentRecord3.a() == 1 || this.f17825c.a() == 18)) {
            eventRecord.i(this.f17825c.R());
        }
        if (l10 != null) {
            eventRecord.a(l10.longValue());
        }
        if (num != null) {
            eventRecord.c(num.intValue());
        }
        if (num2 != null) {
            eventRecord.o(String.valueOf(num2));
        }
        if ("imp".equals(str) || bj.ap.equals(str)) {
            c(eventRecord);
        }
        if ((str.equals("imp") || bj.ap.equals(str)) && (contentRecord = this.f17825c) != null && contentRecord.P() != null) {
            String packageName = this.f17825c.P().getPackageName();
            if (!TextUtils.isEmpty(packageName)) {
                int i10 = com.huawei.openalliance.ad.ppskit.utils.n.a(this.f17830h, packageName) ? 10 : 11;
                eventRecord.n(String.valueOf(i10));
                lw.a(f17823a, "appStatus: %s", Integer.valueOf(i10));
            }
        }
        if (tgVar != null) {
            lw.b(f17823a, "add eventExtInfo data");
            Integer numE = tgVar.e();
            if (numE != null && numE.intValue() >= 0) {
                eventRecord.k(numE.intValue());
            }
            Integer numD = tgVar.d();
            if (numD != null && numD.intValue() >= 0) {
                eventRecord.J(String.valueOf(numD));
            }
            eventRecord.K(tgVar.f());
        }
        uq uqVarA = up.a(this.f17830h, this.f17824b, str);
        if (bool == null || bool.booleanValue()) {
            uqVarA.b(str, eventRecord, !"imp".equals(str), this.f17825c);
        } else {
            uqVarA.a(str, eventRecord, !"imp".equals(str), this.f17825c);
        }
        if ("imp".equals(str)) {
            this.f17824b.b(eventRecord.G());
            new tc(this.f17830h, this.f17825c).a(l10, num, num2);
        }
        if (str.equals("imp") || str.equals(bj.f14407ah)) {
            c(str);
        }
        a(eventRecord);
    }

    private void a(EventRecord eventRecord, String str, String str2) {
        eventRecord.y(str);
        eventRecord.z(str2);
        up.a(this.f17830h, this.f17824b, eventRecord.i()).b(eventRecord.i(), eventRecord, false, this.f17825c);
    }

    private void a(final String str) {
        com.huawei.openalliance.ad.ppskit.utils.r.f(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ti.3
            @Override // java.lang.Runnable
            public void run() {
                if (ti.this.f17825c == null) {
                    lw.d(ti.f17823a, "contentRecord is null, can't report HA show event");
                } else {
                    com.huawei.openalliance.ad.ppskit.utils.m.a(ti.this.f17830h, ti.this.x(), com.huawei.openalliance.ad.ppskit.constant.m.f15164b, ti.this.f17825c.g(), str);
                }
            }
        });
    }

    private void a(String str, int i10, String str2, boolean z10) {
        new ao(this.f17830h).a(str, Integer.valueOf(i10), str2, this.f17825c, z10);
    }

    private void a(String str, long j, long j10, int i10, int i11, String str2) {
        lw.a(f17823a, "reportVideoPlayState eventType: %s startTime: %d, endtime: %d startProgress: %d endProgress: %d", str, Long.valueOf(j), Long.valueOf(j10), Integer.valueOf(i10), Integer.valueOf(i11));
        EventRecord eventRecordE = e(str);
        if (b(eventRecordE, str)) {
            return;
        }
        eventRecordE.b(j);
        eventRecordE.c(j10);
        eventRecordE.a(i10);
        eventRecordE.b(i11);
        eventRecordE.y(str2);
        c(eventRecordE);
        up.a(this.f17830h, this.f17824b, eventRecordE.i()).b(eventRecordE.i(), eventRecordE, false, this.f17825c);
        new tc(this.f17830h, this.f17825c).a(str, j, j10, i10, i11);
    }

    private void a(String str, AdEventReport adEventReport) {
        tg tgVar;
        if (adEventReport == null) {
            return;
        }
        Long lD = adEventReport.d();
        Integer numE = adEventReport.e();
        Integer numF = adEventReport.f();
        String strZ = adEventReport.z();
        Long lF = adEventReport.F();
        Boolean boolB = adEventReport.B();
        String strW = adEventReport.W();
        if (de.a(strW)) {
            tgVar = null;
        } else {
            tgVar = new tg();
            tgVar.b(strW);
        }
        a(str, lD, numE, numF, strZ, lF, boolB, tgVar);
    }

    private void a(String str, Integer num, Integer num2, boolean z10, boolean z11, String str2, String str3, String str4) {
        a(str, num, num2, z10, z11, str2, str3, str4, (tg) null);
    }

    private void a(String str, Integer num, Integer num2, boolean z10, boolean z11, String str2, String str3, String str4, tg tgVar) {
        if (str == null) {
            return;
        }
        EventRecord eventRecordE = e(str);
        if (b(eventRecordE, str)) {
            return;
        }
        lw.b(f17823a, " install source=" + num);
        lw.a(f17823a, "reportInstallEvent type: %s source: %s agVerifyCode: %s installType: %s", str, num, str2, str3);
        if (num != null) {
            eventRecordE.m(num.toString());
        }
        if (num2 != null) {
            eventRecordE.l(num2.toString());
        }
        if (str2 != null) {
            eventRecordE.F(str2);
        }
        if (str3 != null) {
            eventRecordE.G(str3);
        }
        if (tgVar != null) {
            eventRecordE.y(tgVar.c());
        }
        eventRecordE.I(de.m(str4));
        uq uqVarA = up.a(this.f17830h, this.f17824b, str);
        ContentRecord contentRecord = this.f17825c;
        if (z10) {
            uqVarA.b(str, eventRecordE, z11, contentRecord);
        } else {
            uqVarA.a(str, eventRecordE, z11, contentRecord);
        }
    }

    private void a(String str, Integer num, String str2, boolean z10, boolean z11, Integer num2, DownloadBlockInfo downloadBlockInfo, String str3, String str4, String str5) {
        ContentRecord contentRecord;
        if (str == null) {
            return;
        }
        EventRecord eventRecordE = e(str);
        if (b(eventRecordE, str)) {
            return;
        }
        if ("download".equalsIgnoreCase(str) && (contentRecord = this.f17825c) != null) {
            eventRecordE.y(contentRecord.aG());
            eventRecordE.z(this.f17825c.aH());
        }
        lw.a(f17823a, "reportDownloadOrOpenEvent type: %s source: %s reason: %s blockInfo: %s installActionSource: %s agVerifyCode: %s installType: %s", str, num, num2, downloadBlockInfo, str2, str3, str4);
        lw.b(f17823a, "source=" + num);
        if (num != null) {
            eventRecordE.l(num.toString());
        }
        eventRecordE.m(str2);
        if (num2 != null) {
            eventRecordE.r(String.valueOf(num2));
        }
        if (str3 != null) {
            eventRecordE.F(str3);
        }
        if (str4 != null) {
            eventRecordE.G(str4);
        }
        eventRecordE.I(de.m(str5));
        if (downloadBlockInfo != null) {
            eventRecordE.s(String.valueOf(downloadBlockInfo.c()));
            eventRecordE.t(String.valueOf(downloadBlockInfo.d()));
            eventRecordE.u(String.valueOf(downloadBlockInfo.e() ? 1 : 0));
        }
        uq uqVarA = up.a(this.f17830h, this.f17824b, eventRecordE.i());
        String strI = eventRecordE.i();
        ContentRecord contentRecord2 = this.f17825c;
        if (z10) {
            uqVarA.b(strI, eventRecordE, z11, contentRecord2);
        } else {
            uqVarA.a(strI, eventRecordE, z11, contentRecord2);
        }
    }

    private void a(String str, Long l10, Integer num, Integer num2, String str2, Long l11, Boolean bool, tg tgVar) {
        ContentRecord contentRecord;
        if (str == null || (contentRecord = this.f17825c) == null) {
            return;
        }
        a(tf.h(contentRecord.T()), str, l10, num, num2, str2, l11, bool, tgVar);
    }

    private boolean a(int i10) {
        return i10 == 2 || i10 == 1;
    }

    private boolean a(Integer num, boolean z10) {
        lw.a(f17823a, "isSupplementImp(), impSource= %s", num);
        return v() && z10 && !com.huawei.openalliance.ad.ppskit.utils.e.a(num) && !com.huawei.openalliance.ad.ppskit.utils.e.b(num);
    }

    private PostBackEvent b(EventRecord eventRecord) {
        if (eventRecord == null || this.f17825c == null) {
            return null;
        }
        PostBackEvent postBackEvent = new PostBackEvent();
        postBackEvent.a(eventRecord.G());
        postBackEvent.b(eventRecord.l());
        postBackEvent.b(this.f17825c.g());
        postBackEvent.e(eventRecord.i());
        postBackEvent.c(eventRecord.U());
        postBackEvent.d(eventRecord.k());
        postBackEvent.a(eventRecord.g());
        postBackEvent.a(eventRecord.a());
        postBackEvent.b(eventRecord.j());
        return postBackEvent;
    }

    private void b(final ContentRecord contentRecord) {
        if (contentRecord != null) {
            if ((contentRecord.a() == 1 || contentRecord.a() == 18) && !TextUtils.isEmpty(contentRecord.h())) {
                com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ti.1
                    @Override // java.lang.Runnable
                    public void run() {
                        com.huawei.openalliance.ad.ppskit.handlers.o.a(ti.this.f17830h).d(contentRecord.h());
                    }
                });
            }
        }
    }

    private void b(final String str) {
        com.huawei.openalliance.ad.ppskit.utils.r.f(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ti.6
            @Override // java.lang.Runnable
            public void run() {
                if (ti.this.f17825c == null) {
                    lw.d(ti.f17823a, "contentRecord is null, can't report HA show event");
                } else {
                    com.huawei.openalliance.ad.ppskit.utils.m.a(ti.this.f17830h, ti.this.x(), com.huawei.openalliance.ad.ppskit.constant.m.f15166d, ti.this.f17825c.g(), str);
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean b(EventReportRsp eventReportRsp) {
        if (eventReportRsp.b() != null && eventReportRsp.b().intValue() == 0) {
            return true;
        }
        List<AdEventResult> listA = eventReportRsp.a();
        List<AdEventResultV2> listC = eventReportRsp.c();
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listA) && com.huawei.openalliance.ad.ppskit.utils.br.a(listC)) {
            lw.d(f17823a, "real time report failed");
            return false;
        }
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listC)) {
            return false;
        }
        for (AdEventResult adEventResult : listA) {
            if (adEventResult != null && 200 != adEventResult.b()) {
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean b(EventRecord eventRecord, String str) {
        if (eventRecord != null) {
            return false;
        }
        lw.d(f17823a, "fail to create %s event record", str);
        return true;
    }

    private boolean b(ul ulVar) {
        if (v() && ulVar != null && ulVar.a()) {
            Integer numE = ulVar.e();
            if (numE == null) {
                return true;
            }
            if (numE.intValue() != 12 && numE.intValue() != 13) {
                lw.a(f17823a, "is need delay");
                return true;
            }
        }
        return false;
    }

    private void c(EventRecord eventRecord) {
        ContentRecord contentRecord = this.f17825c;
        if (contentRecord != null) {
            eventRecord.s(contentRecord.aD());
        }
    }

    private void c(final ul ulVar) {
        com.huawei.openalliance.ad.ppskit.utils.by.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ti.5
            @Override // java.lang.Runnable
            public void run() {
                ulVar.a(Long.valueOf(com.huawei.openalliance.ad.ppskit.utils.ay.d()));
                ti.this.d(ulVar);
            }
        }, w());
    }

    private void c(String str) {
        ContentRecord contentRecord = this.f17825c;
        if (contentRecord != null) {
            int iBg = contentRecord.bg();
            lw.a(f17823a, "onAdRecallReport, eventType:%s, recallSource:%s", str, Integer.valueOf(iBg));
            if (iBg == 1) {
                new ao(this.f17830h).b(this.f17825c, str);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean c(EventReportRsp eventReportRsp) {
        return eventReportRsp != null && eventReportRsp.responseCode == 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void d(ul ulVar) {
        EventRecord eventRecordE = e("click");
        if (b(eventRecordE, "click")) {
            return;
        }
        if (ulVar.h() != null) {
            eventRecordE.d(ulVar.h().longValue());
        }
        if (ulVar.f() != null) {
            if (ulVar.f().e() != null) {
                eventRecordE.a(ulVar.f().e());
            }
            if (ulVar.f().f() != null) {
                eventRecordE.b(ulVar.f().f());
            }
            if (ulVar.f().g() != null) {
                eventRecordE.H(ulVar.f().g());
            }
            if (ulVar.f().d() != null) {
                eventRecordE.a(ulVar.f().d().floatValue());
            }
            if (ulVar.f().a() != null) {
                eventRecordE.l(ulVar.f().a().intValue());
            }
            if (ulVar.f().b() != null) {
                eventRecordE.m(ulVar.f().b().intValue());
            }
            if (ulVar.f().c() != null) {
                eventRecordE.n(ulVar.f().c().intValue());
            }
        }
        ContentRecord contentRecord = this.f17825c;
        if (contentRecord != null) {
            a(tf.h(contentRecord.T()), eventRecordE, ulVar);
        }
    }

    private void d(final String str) {
        com.huawei.openalliance.ad.ppskit.utils.r.f(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ti.7
            @Override // java.lang.Runnable
            public void run() {
                if (ti.this.f17825c == null) {
                    lw.d(ti.f17823a, "contentRecord is null, can't report HA show event");
                } else {
                    com.huawei.openalliance.ad.ppskit.utils.m.a(ti.this.f17830h, ti.this.x(), com.huawei.openalliance.ad.ppskit.constant.m.f15165c, ti.this.f17825c.g(), str);
                }
            }
        });
    }

    private EventRecord e(String str) {
        if (TextUtils.isEmpty(str)) {
            lw.d(f17823a, "event is null");
            return null;
        }
        if (this.f17825c == null) {
            lw.d(f17823a, "fail to create %s event record", str);
            return null;
        }
        if (!this.f17828f.c()) {
            lw.d(f17823a, "fail to create %s event record, not enable userInfo.", str);
            return null;
        }
        EventRecord eventRecord = new EventRecord();
        eventRecord.c(str);
        eventRecord.q(this.f17825c.ac());
        eventRecord.d(this.f17824b.a());
        eventRecord.a(this.f17825c.B());
        eventRecord.d(com.huawei.openalliance.ad.ppskit.utils.ay.d());
        eventRecord.d(this.f17825c.f());
        eventRecord.a(this.f17825c.bm());
        eventRecord.v(this.f17825c.aj());
        eventRecord.w(com.huawei.openalliance.ad.ppskit.utils.f.e(this.f17830h));
        eventRecord.h(this.f17825c.aq());
        eventRecord.E(this.f17825c.ak());
        eventRecord.D(this.f17825c.h());
        eventRecord.f(this.f17825c.aR());
        if (!TextUtils.isEmpty(this.f17825c.aa()) && de.p(this.f17825c.aa())) {
            eventRecord.i(Integer.parseInt(this.f17825c.aa()));
        }
        if (str.equals("imp") || str.equals(bj.ap)) {
            eventRecord.C(this.f17825c.au());
        }
        if (lw.a()) {
            lw.a(f17823a, "create event, type is : %s, rt : %d", str, Integer.valueOf(this.f17825c.aq()));
        }
        return eventRecord;
    }

    private void f(String str) {
        ContentRecord contentRecord = this.f17825c;
        if (contentRecord == null || !contentRecord.aT()) {
            return;
        }
        String strAc = this.f17825c.ac();
        String strA = a(this.f17825c, str, tf.h(this.f17825c.T()));
        lw.b(f17823a, "vastMonitor, key: %s", strA);
        if (nt.a(this.f17830h, strAc).a(this.f17825c.a(), strA)) {
            if (lw.a()) {
                lw.a(f17823a, "event %s has reported", str);
            }
        } else {
            EventRecord eventRecordE = e(str);
            if (eventRecordE == null) {
                return;
            }
            up.a(this.f17830h, this.f17824b, str).a(eventRecordE, this.f17825c);
        }
    }

    private boolean v() {
        ContentRecord contentRecord = this.f17825c;
        return com.huawei.openalliance.ad.ppskit.utils.e.a(contentRecord == null ? null : contentRecord.bi());
    }

    private int w() {
        int iA = this.f17829g.a();
        int iB = this.f17829g.b();
        if (iA < 0 || iB <= 0 || iA >= iB) {
            iB = 2000;
            iA = 0;
        }
        int iA2 = com.huawei.openalliance.ad.ppskit.utils.cq.a(iB, iA);
        lw.b(f17823a, "clk millis: %s", Integer.valueOf(iA2));
        return iA2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String x() {
        return !TextUtils.isEmpty(this.f17825c.as()) ? this.f17825c.as() : this.f17825c.ac();
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public ContentRecord a() {
        return this.f17825c;
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(int i10, int i11) {
        a(i10, i11, (List<String>) null);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(int i10, int i11, List<String> list) {
        EventRecord eventRecordE = e(bj.f14415i);
        if (b(eventRecordE, bj.f14415i)) {
            return;
        }
        List<String> arrayList = new ArrayList<>();
        List<String> arrayList2 = new ArrayList<>();
        HashMap map = new HashMap();
        ArrayList arrayList3 = new ArrayList();
        ContentRecord contentRecord = this.f17825c;
        if (contentRecord != null) {
            arrayList = contentRecord.E();
            if (!com.huawei.openalliance.ad.ppskit.utils.br.a(arrayList)) {
                lw.a("onAdClose", "fullDoseKeyWords: %s", arrayList.toString());
            }
            arrayList2 = this.f17825c.F();
            if (!com.huawei.openalliance.ad.ppskit.utils.br.a(arrayList2)) {
                lw.a("onAdClose", "fullDoseKeyWordsType: %s", arrayList2.toString());
            }
        }
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(arrayList) && !com.huawei.openalliance.ad.ppskit.utils.br.a(arrayList2) && arrayList.size() == arrayList2.size()) {
            for (int i12 = 0; i12 < arrayList.size(); i12++) {
                map.put(arrayList.get(i12), arrayList2.get(i12));
            }
        }
        if (!map.isEmpty() && !com.huawei.openalliance.ad.ppskit.utils.br.a(list)) {
            Iterator<String> it = list.iterator();
            while (it.hasNext()) {
                arrayList3.add(map.get(it.next()));
            }
        }
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(list)) {
            lw.a("onAdClose", "selectedKeyWords: %s", list.toString());
        }
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(arrayList3)) {
            lw.a("onAdClose", "selectedKeyWordsType: %s", arrayList3.toString());
        }
        eventRecordE.e(i10);
        eventRecordE.f(i11);
        eventRecordE.a(list);
        eventRecordE.b(arrayList3);
        up.a(this.f17830h, this.f17824b, eventRecordE.i()).b(eventRecordE.i(), eventRecordE, false, this.f17825c);
        this.f17824b.c(eventRecordE.G());
        new tc(this.f17830h, this.f17825c).a(i10, i11, list);
        a(eventRecordE);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(int i10, int i11, List<String> list, Boolean bool) {
        if (bool == null || !bool.booleanValue()) {
            a(i10, i11, list);
        } else {
            new tc(this.f17830h, this.f17825c).a(i10, i11, list);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(int i10, long j) {
        EventRecord eventRecordE = e(bj.f14418m);
        if (b(eventRecordE, bj.f14418m)) {
            return;
        }
        eventRecordE.g(i10);
        eventRecordE.a(j);
        up.a(this.f17830h, this.f17824b, eventRecordE.i()).b(eventRecordE.i(), eventRecordE, this.f17825c);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(int i10, String str) {
        EventRecord eventRecordE = e(bj.S);
        if (b(eventRecordE, bj.S)) {
            return;
        }
        if (lw.a()) {
            lw.a(f17823a, "onPreCheckResult result: %d contentid: %s", Integer.valueOf(i10), this.f17825c.h());
        }
        if (!TextUtils.isEmpty(str)) {
            eventRecordE.p(str);
        }
        eventRecordE.n(String.valueOf(i10));
        up.a(this.f17830h, this.f17824b, eventRecordE.i()).b(eventRecordE.i(), eventRecordE, this.f17825c);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(long j, int i10, tg tgVar) {
        a("phyImp", Long.valueOf(j), Integer.valueOf(i10), (Integer) null, (String) null, (Long) null, (Boolean) null, tgVar);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(long j, long j10, int i10, int i11) {
        a(bj.f14427w, j, j10, i10, i11, (String) null);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(long j, long j10, int i10, int i11, String str) {
        a("interactEnd", j, j10, i10, i11, str);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(AdEventReport adEventReport) {
        a((adEventReport == null || !a(adEventReport.f(), adEventReport.Z())) ? "imp" : bj.ap, adEventReport);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(ContentRecord contentRecord) {
        this.f17825c = contentRecord;
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(ul ulVar) {
        if (ulVar == null) {
            return;
        }
        if (b(ulVar)) {
            c(ulVar);
        } else {
            d(ulVar);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(Integer num) {
        a("appOpen", num, null, true, true, null, null, null, null, null);
        tc.a(this.f17830h, this.f17825c).b();
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(Integer num, Integer num2, String str) {
        a("install", num, num2, true, false, (String) null, (String) null, str);
        tc.a(this.f17830h, this.f17825c).a();
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(Integer num, Integer num2, String str, tg tgVar) {
        a(bj.H, num, num2, true, true, (String) null, (String) null, str, tgVar);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(Integer num, Integer num2, String str, String str2, String str3) {
        a("install", num, num2, true, false, str, str2, str3);
        tc.a(this.f17830h, this.f17825c).a();
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(Integer num, String str, int i10, DownloadBlockInfo downloadBlockInfo, String str2, String str3, String str4) {
        a(bj.K, num, str, false, true, Integer.valueOf(i10), downloadBlockInfo, str2, str3, str4);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(Integer num, String str, DownloadBlockInfo downloadBlockInfo, String str2, String str3, String str4) {
        a(bj.J, num, str, false, true, null, downloadBlockInfo, str2, str3, str4);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(Integer num, String str, String str2, String str3, String str4) {
        a(bj.I, num, str, true, true, null, null, str2, str3, str4);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(Long l10, Boolean bool) {
        EventRecord eventRecordE = e("showstart");
        if (b(eventRecordE, "showstart")) {
            return;
        }
        if (l10 != null) {
            eventRecordE.d(l10.longValue());
        }
        uq uqVarA = up.a(this.f17830h, this.f17824b, eventRecordE.i());
        if (bool == null || bool.booleanValue()) {
            uqVarA.b(eventRecordE.i(), eventRecordE, false, this.f17825c);
        } else {
            uqVarA.a(eventRecordE.i(), eventRecordE, false, this.f17825c);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(Long l10, Integer num) {
        a("phyImp", l10, num, (Integer) null, (String) null, (Long) null, (Boolean) null, (tg) null);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(Long l10, Integer num, Integer num2, String str, Long l11, Boolean bool, String str2) {
        tg tgVar;
        if (de.a(str2)) {
            tgVar = null;
        } else {
            tgVar = new tg();
            tgVar.b(str2);
        }
        a(a(num2, true) ? bj.ap : "imp", l10, num, num2, str, l11, bool, tgVar);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(String str, am amVar, boolean z10, boolean z11) {
        a(str, amVar, true, z10, z11);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(final String str, final am amVar, final boolean z10, final boolean z11, final boolean z12) {
        final ContentRecord contentRecord = this.f17825c;
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ti.10
            @Override // java.lang.Runnable
            public void run() {
                try {
                    EventRecord eventRecordA = ti.this.a(bj.N, amVar);
                    if (ti.b(eventRecordA, bj.N)) {
                        return;
                    }
                    ContentRecord contentRecord2 = contentRecord;
                    if (contentRecord2 != null) {
                        eventRecordA.h(contentRecord2.aq());
                    }
                    eventRecordA.q(str);
                    uq uqVarA = up.a(ti.this.f17830h, ti.this.f17824b, bj.N);
                    String str2 = eventRecordA.i() + "_" + amVar.a();
                    if (z10) {
                        uqVarA.c(str2, eventRecordA, z12, contentRecord);
                    } else {
                        lw.b(ti.f17823a, "do not report this event");
                    }
                    if (z11) {
                        uqVarA.a(str, true);
                    }
                } catch (Throwable th2) {
                    lw.d(ti.f17823a, "onAnalysis.addEventToCache exception");
                    lw.a(5, th2);
                }
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(String str, Integer num, Integer num2) {
        if (str == null) {
            return;
        }
        EventRecord eventRecordE = e(str);
        if (b(eventRecordE, str)) {
            return;
        }
        if (num != null) {
            eventRecordE.j(num.toString());
        }
        if (num2 != null) {
            eventRecordE.k(num2.toString());
        }
        uq uqVarA = up.a(this.f17830h, this.f17824b, str);
        if (!"intentSuccess".equals(str)) {
            uqVarA.a(str, eventRecordE, this.f17825c);
        } else {
            uqVarA.b(str, eventRecordE, false, this.f17825c);
            tc.a(this.f17830h, this.f17825c).a("intentSuccess");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(String str, String str2, String str3) {
        EventRecord eventRecordE = e(bj.f14404ae);
        if (b(eventRecordE, bj.f14404ae)) {
            return;
        }
        a(eventRecordE, str, str2);
        b(str3);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(String str, String str2, boolean z10) {
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            lw.c(f17823a, "param is null");
            return;
        }
        EventRecord eventRecordE = e(str);
        if (eventRecordE == null) {
            return;
        }
        eventRecordE.f(str2);
        uq uqVarA = up.a(this.f17830h, this.f17824b, eventRecordE.i());
        if (z10) {
            uqVarA.b(eventRecordE.i(), eventRecordE, this.f17825c);
        } else {
            uqVarA.a(eventRecordE.i(), eventRecordE, this.f17825c);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(final String str, final List<am> list, final vn vnVar) {
        com.huawei.openalliance.ad.ppskit.utils.r.b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ti.8
            @Override // java.lang.Runnable
            public void run() {
                try {
                    ArrayList arrayList = new ArrayList();
                    Iterator it = list.iterator();
                    while (it.hasNext()) {
                        EventRecord eventRecordA = ti.this.a(bj.N, (am) it.next());
                        if (ti.b(eventRecordA, bj.N)) {
                            return;
                        }
                        eventRecordA.q(str);
                        arrayList.add(eventRecordA);
                    }
                    EventReportRsp eventReportRspA = ti.this.f17827e.a(str, tr.a(arrayList, ti.this.f17830h));
                    if (ti.c(eventReportRspA) && ti.this.b(eventReportRspA)) {
                        vnVar.a();
                    }
                } catch (Throwable th2) {
                    lw.d(ti.f17823a, "onRealTimeAnalysis exception");
                    lw.a(5, th2);
                }
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(List<FeedbackInfo> list) {
        EventRecord eventRecordE = e(bj.f14415i);
        if (b(eventRecordE, bj.f14415i)) {
            return;
        }
        try {
            ArrayList arrayList = new ArrayList();
            ArrayList arrayList2 = new ArrayList();
            if (!com.huawei.openalliance.ad.ppskit.utils.br.a(list)) {
                for (FeedbackInfo feedbackInfo : list) {
                    if (feedbackInfo != null && (1 == feedbackInfo.b() || 3 == feedbackInfo.b())) {
                        arrayList.add(feedbackInfo.a());
                        arrayList2.add(String.valueOf(feedbackInfo.c()));
                    }
                }
            }
            if (!com.huawei.openalliance.ad.ppskit.utils.br.a(arrayList)) {
                lw.a(f17823a, "onAdClose, selectedKeyWords: %s", arrayList.toString());
            }
            if (!com.huawei.openalliance.ad.ppskit.utils.br.a(arrayList2)) {
                lw.a(f17823a, "onAdClose, selectedKeyWordsType: %s", arrayList2.toString());
            }
            eventRecordE.e(0);
            eventRecordE.f(0);
            eventRecordE.a(arrayList);
            eventRecordE.b(arrayList2);
            up.a(this.f17830h, this.f17824b, eventRecordE.i()).b(eventRecordE.i(), eventRecordE, false, this.f17825c);
            this.f17824b.c(eventRecordE.G());
            new tc(this.f17830h, this.f17825c).a(0, 0, arrayList);
            a(eventRecordE);
        } catch (Throwable th2) {
            lw.c(f17823a, "onAdClose error, %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void a(boolean z10) {
        String str = z10 ? bj.U : bj.T;
        EventRecord eventRecordE = e(str);
        if (b(eventRecordE, str)) {
            return;
        }
        uq uqVarA = up.a(this.f17830h, this.f17824b, eventRecordE.i());
        uqVarA.a(eventRecordE.i(), eventRecordE, this.f17825c);
        uqVarA.a(eventRecordE, this.f17825c);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void b() {
        a((Long) null, Boolean.TRUE);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void b(int i10, int i11) {
        EventRecord eventRecordE = e("easterEggClose");
        if (b(eventRecordE, "easterEggClose")) {
            return;
        }
        eventRecordE.e(i10);
        eventRecordE.f(i11);
        up.a(this.f17830h, this.f17824b, eventRecordE.i()).b(eventRecordE.i(), eventRecordE, false, this.f17825c);
        this.f17824b.c(eventRecordE.G());
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void b(long j, long j10, int i10, int i11) {
        a("playPause", j, j10, i10, i11, (String) null);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void b(AdEventReport adEventReport) {
        a("easterEggImp", adEventReport);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void b(Integer num, Integer num2, String str) {
        a(bj.G, num, num2, false, true, (String) null, (String) null, str);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void b(Integer num, Integer num2, String str, String str2, String str3) {
        a(bj.G, num, num2, false, true, str, str2, str3);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void b(Integer num, String str, int i10, DownloadBlockInfo downloadBlockInfo, String str2, String str3, String str4) {
        a(bj.M, num, str, false, true, Integer.valueOf(i10), downloadBlockInfo, str2, str3, str4);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void b(Integer num, String str, DownloadBlockInfo downloadBlockInfo, String str2, String str3, String str4) {
        a("download", num, str, true, false, null, downloadBlockInfo, str2, str3, str4);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void b(Integer num, String str, String str2, String str3, String str4) {
        a(bj.L, num, str, false, true, null, null, str2, str3, str4);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void b(final String str, final am amVar, final boolean z10, final boolean z11) {
        final ContentRecord contentRecord = this.f17825c;
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ti.9
            @Override // java.lang.Runnable
            public void run() {
                try {
                    EventRecord eventRecordA = ti.this.a(bj.N, amVar);
                    if (ti.b(eventRecordA, bj.N)) {
                        return;
                    }
                    String str2 = eventRecordA.i() + "_" + amVar.a();
                    final uq uqVarA = up.a(ti.this.f17830h, ti.this.f17824b, bj.N);
                    uqVarA.c(str2, eventRecordA, z11, contentRecord);
                    if (z10) {
                        com.huawei.openalliance.ad.ppskit.utils.r.f(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ti.9.1
                            @Override // java.lang.Runnable
                            public void run() {
                                uqVarA.a(str, false);
                            }
                        });
                    }
                } catch (Throwable th2) {
                    lw.d(ti.f17823a, "onThirdPartException onAnalysis.addEventToCache exception");
                    lw.a(5, th2);
                }
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void b(List<FeedbackInfo> list) {
        EventRecord eventRecordE = e(bj.f14416k);
        if (b(eventRecordE, bj.f14416k)) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(list)) {
            for (FeedbackInfo feedbackInfo : list) {
                if (feedbackInfo != null && feedbackInfo.b() == 2) {
                    arrayList.add(feedbackInfo.a());
                    arrayList2.add(String.valueOf(feedbackInfo.c()));
                }
            }
        }
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(arrayList)) {
            lw.a(f17823a, "onAdPositiveFeedback, selectedKeyWords: %s", arrayList.toString());
        }
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(arrayList2)) {
            lw.a(f17823a, "onAdPositiveFeedback, selectedKeyWordsType: %s", arrayList2.toString());
        }
        eventRecordE.e(0);
        eventRecordE.f(0);
        eventRecordE.a(arrayList);
        eventRecordE.b(arrayList2);
        up.a(this.f17830h, this.f17824b, eventRecordE.i()).b(eventRecordE.i(), eventRecordE, false, this.f17825c);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void c() {
        EventRecord eventRecordE = e("imp");
        if (b(eventRecordE, "imp")) {
            return;
        }
        up.a(this.f17830h, this.f17824b, eventRecordE.i()).b(eventRecordE.i(), eventRecordE, false, this.f17825c);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void c(long j, long j10, int i10, int i11) {
        a("playEnd", j, j10, i10, i11, (String) null);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void c(AdEventReport adEventReport) {
        a("interactImp", adEventReport);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void c(Integer num, Integer num2, String str) {
        a(bj.H, num, num2, true, true, (String) null, (String) null, str);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void c(Integer num, Integer num2, String str, String str2, String str3) {
        a(bj.H, num, num2, true, true, str, str2, str3);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void d() {
        a("playStart", -111111L, -111111L, -111111, -111111, (String) null);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void e() {
        a(bj.f14426v, -111111L, -111111L, -111111, -111111, (String) null);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void f() {
        a(bj.f14428x, -111111L, -111111L, -111111, -111111, (String) null);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void g() {
        a("easterEggEnd", -111111L, -111111L, -111111, -111111, (String) null);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void h() {
        a("playResume", -111111L, -111111L, -111111, -111111, (String) null);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void i() {
        a(bj.f14424s, -111111L, -111111L, -111111, -111111, (String) null);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void j() {
        up.a(this.f17830h, this.f17824b, bj.f14417l).a(bj.f14417l, e(bj.f14417l), this.f17825c);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void k() {
        up.a(this.f17830h, this.f17824b, bj.f14419n).a(bj.f14419n, e(bj.f14419n), this.f17825c);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void l() {
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ti.2
            @Override // java.lang.Runnable
            public void run() {
                try {
                    ws.a(ti.this.f17830h.getPackageName(), ti.this.f17830h);
                    up.a(ti.this.f17830h, ti.this.f17824b, bj.N).a(ti.this.f17830h.getPackageName(), true);
                } catch (Throwable th2) {
                    lw.d(ti.f17823a, "onAnalysis.onCacheEventReport exception");
                    lw.a(5, th2);
                }
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void m() {
        EventRecord eventRecordE = e(bj.f14399a);
        if (b(eventRecordE, bj.f14399a)) {
            return;
        }
        eventRecordE.d((String) null);
        c(eventRecordE);
        up.a(this.f17830h, this.f17824b, eventRecordE.i()).a(eventRecordE.i(), eventRecordE, this.f17825c);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void n() {
        EventRecord eventRecordE = e(bj.f14406ag);
        if (b(eventRecordE, bj.f14406ag)) {
            return;
        }
        eventRecordE.d((String) null);
        up.a(this.f17830h, this.f17824b, eventRecordE.i()).a(eventRecordE.i(), eventRecordE, this.f17825c);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void o() {
        EventRecord eventRecordE = e(bj.f14405af);
        if (b(eventRecordE, bj.f14405af)) {
            return;
        }
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(uu.a(eventRecordE.i(), this.f17825c, this.f17830h))) {
            lw.a(f17823a, "serve monitor is empty, cancel report ad serve event.");
            return;
        }
        String strA = a(this.f17825c, eventRecordE.i(), tf.h(this.f17825c.T()));
        String strAc = this.f17825c.ac();
        lw.a(f17823a, "onAdServe key: %s", strA);
        if (nt.a(this.f17830h, strAc).a(this.f17825c.a(), strA)) {
            lw.b(f17823a, "onAdServe key: %s don't report event", strA);
        } else {
            lw.b(f17823a, "onAdServe key: %s report  event", strA);
            up.a(this.f17830h, this.f17824b, eventRecordE.i()).b(eventRecordE.i(), eventRecordE, true, this.f17825c);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void p() {
        EventRecord eventRecordE = e(bj.f14414h);
        if (b(eventRecordE, bj.f14414h)) {
            return;
        }
        up.a(this.f17830h, this.f17824b, eventRecordE.i()).a(eventRecordE.i(), eventRecordE, this.f17825c);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void q() {
        f(bj.ak);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void r() {
        f(bj.al);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void s() {
        f(bj.am);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void t() {
        f(bj.an);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ve
    public void u() {
        f(bj.ao);
    }
}
