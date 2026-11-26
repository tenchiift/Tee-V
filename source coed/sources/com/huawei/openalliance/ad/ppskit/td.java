package com.huawei.openalliance.ad.ppskit;

import android.content.ContentValues;
import android.content.Context;
import android.net.Uri;
import android.text.TextUtils;
import android.util.Pair;
import com.huawei.openalliance.ad.ppskit.beans.client.ApiStatisticsReq;
import com.huawei.openalliance.ad.ppskit.beans.client.ConfirmResultReq;
import com.huawei.openalliance.ad.ppskit.beans.client.ConfirmResultRsp;
import com.huawei.openalliance.ad.ppskit.constant.cy;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.dh;

/* JADX INFO: loaded from: classes3.dex */
public class td implements vc {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17773a = "ConsentConfirmProcessor";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f17774b = 25;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Context f17775c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final ha.o f17776d;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private String f17779a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private String f17780b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private String f17781c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private String f17782d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private String f17783e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private String f17784f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private String f17785g;

        private a() {
        }

        public String a() {
            return this.f17779a;
        }

        public void a(String str) {
            this.f17779a = str;
        }

        public String b() {
            return this.f17780b;
        }

        public void b(String str) {
            this.f17780b = str;
        }

        public String c() {
            return this.f17781c;
        }

        public void c(String str) {
            this.f17781c = str;
        }

        public String d() {
            return this.f17782d;
        }

        public void d(String str) {
            this.f17782d = str;
        }

        public String e() {
            return this.f17783e;
        }

        public void e(String str) {
            this.f17783e = str;
        }

        public String f() {
            return this.f17784f;
        }

        public void f(String str) {
            this.f17784f = str;
        }

        public String g() {
            return this.f17785g;
        }

        public void g(String str) {
            this.f17785g = str;
        }

        public boolean h() {
            return (TextUtils.isEmpty(this.f17779a) && TextUtils.isEmpty(this.f17780b) && TextUtils.isEmpty(this.f17781c) && TextUtils.isEmpty(this.f17782d) && TextUtils.isEmpty(this.f17783e) && TextUtils.isEmpty(this.f17784f) && TextUtils.isEmpty(this.f17785g)) ? false : true;
        }
    }

    public static class b implements lf<ConfirmResultRsp> {
        private b() {
        }

        @Override // com.huawei.openalliance.ad.ppskit.lf
        public void a(String str, lb<ConfirmResultRsp> lbVar) {
            lw.c(td.f17773a, lbVar.b() == 200 ? "send report setting consent cache in oobe processor success" : "send report setting consent cache in oobe processor failed");
        }
    }

    public td(Context context) {
        this.f17775c = context.getApplicationContext();
        this.f17776d = ha.o.a(context);
    }

    private ConfirmResultReq a(ApiStatisticsReq apiStatisticsReq, String str) {
        ConfirmResultReq confirmResultReq = !TextUtils.isEmpty(str) ? (ConfirmResultReq) bq.b(str, ConfirmResultReq.class, new Class[0]) : null;
        if (confirmResultReq == null || confirmResultReq.a() == null) {
            confirmResultReq = new ConfirmResultReq();
        }
        if (confirmResultReq.a().size() >= 25) {
            confirmResultReq.a().remove(0);
        }
        confirmResultReq.a().add(apiStatisticsReq);
        return confirmResultReq;
    }

    private void a(ApiStatisticsReq apiStatisticsReq) {
        this.f17776d.l(bq.b(a(apiStatisticsReq, this.f17776d.o())));
    }

    private void a(ConfirmResultReq confirmResultReq, ConfirmResultReq confirmResultReq2) {
        if (confirmResultReq2 == null || confirmResultReq2.a() == null) {
            return;
        }
        confirmResultReq.a().addAll(confirmResultReq2.a());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(a aVar) {
        String strG = this.f17776d.g();
        String strI = this.f17776d.i();
        String strC = this.f17776d.c();
        String strE = this.f17776d.e();
        String strM = this.f17776d.m();
        String strO = this.f17776d.o();
        String strP = this.f17776d.p();
        if (a(strG, aVar.a())) {
            this.f17776d.h("");
            lw.b(f17773a, "clear switch consent confirm result");
        }
        if (a(strI, aVar.b())) {
            this.f17776d.j("");
            lw.b(f17773a, "clear reset consent confirm result");
        }
        if (a(strC, aVar.c())) {
            this.f17776d.d("");
            lw.b(f17773a, "clear location consent confirm result");
        }
        if (a(strE, aVar.d())) {
            this.f17776d.f("");
            lw.b(f17773a, "clear legal interest consent confirm result");
        }
        if (a(strM, aVar.e())) {
            this.f17776d.k("");
            lw.b(f17773a, "clear recommendation consent confirm result");
        }
        if (a(strO, aVar.f())) {
            this.f17776d.l("");
            lw.b(f17773a, "clear mainAppTrack consent confirm result");
        }
        if (a(strP, aVar.g())) {
            this.f17776d.n("");
            lw.b(f17773a, "clear subAppTrack consent confirm result");
        }
    }

    private boolean a(String str, String str2) {
        return !TextUtils.isEmpty(str) && str.equals(str2);
    }

    private void b(int i10, ApiStatisticsReq apiStatisticsReq) {
        lw.b(f17773a, "consent type is: " + i10);
        switch (i10) {
            case 1:
                h(apiStatisticsReq);
                break;
            case 2:
                i(apiStatisticsReq);
                break;
            case 3:
                f(apiStatisticsReq);
                break;
            case 4:
                d(apiStatisticsReq);
                break;
            case 5:
                c(apiStatisticsReq);
                break;
            case 6:
                c();
                break;
            case 7:
                j(apiStatisticsReq);
                break;
            case 8:
                a(apiStatisticsReq);
                break;
            case 9:
                b(apiStatisticsReq);
                break;
        }
    }

    private void b(ApiStatisticsReq apiStatisticsReq) {
        this.f17776d.n(bq.b(a(apiStatisticsReq, this.f17776d.p())));
    }

    private void c() {
        ha.o oVar = this.f17776d;
        oVar.getClass();
        synchronized (ha.o.f23908d) {
            oVar.q().edit().putInt("legal_interest_more_info_kit_ver", com.huawei.openalliance.ad.ppskit.constant.aq.f14161b).commit();
        }
    }

    private void c(ApiStatisticsReq apiStatisticsReq) {
        ha.o oVar = this.f17776d;
        String string = Boolean.TRUE.toString();
        oVar.getClass();
        if (string != null) {
            synchronized (ha.o.f23908d) {
                oVar.q().edit().putString("legal_interest_open_oaid", string).commit();
            }
        }
        e(apiStatisticsReq);
        g(apiStatisticsReq);
    }

    private a d() {
        a aVar = new a();
        aVar.a(this.f17776d.g());
        aVar.b(this.f17776d.i());
        aVar.c(this.f17776d.c());
        aVar.d(this.f17776d.e());
        aVar.e(this.f17776d.m());
        aVar.f(this.f17776d.o());
        aVar.g(this.f17776d.p());
        return aVar;
    }

    private void d(ApiStatisticsReq apiStatisticsReq) {
        ha.o oVar = this.f17776d;
        String string = Boolean.TRUE.toString();
        oVar.getClass();
        if (string != null) {
            synchronized (ha.o.f23908d) {
                oVar.q().edit().putString("legal_interest_click_next", string).commit();
            }
        }
        e(apiStatisticsReq);
        g(apiStatisticsReq);
    }

    private void e(ApiStatisticsReq apiStatisticsReq) {
        try {
            Context context = this.f17775c;
            int i10 = ha.q.f23912a;
            Pair<String, Boolean> pairB = ha.q.b(context, context.getPackageName());
            if (pairB == null) {
                return;
            }
            apiStatisticsReq.e((String) pairB.first);
            apiStatisticsReq.f(((Boolean) pairB.second).booleanValue() ? "0" : "1");
        } catch (ha.r unused) {
            lw.c(f17773a, "cache legal interest result failed");
        }
    }

    private void f(ApiStatisticsReq apiStatisticsReq) {
        this.f17776d.d(bq.b(a(apiStatisticsReq, this.f17776d.c())));
    }

    private void g(ApiStatisticsReq apiStatisticsReq) {
        this.f17776d.f(bq.b(a(apiStatisticsReq, this.f17776d.e())));
    }

    private void h(ApiStatisticsReq apiStatisticsReq) {
        this.f17776d.h(bq.b(a(apiStatisticsReq, this.f17776d.g())));
    }

    private void i(ApiStatisticsReq apiStatisticsReq) {
        this.f17776d.j(bq.b(a(apiStatisticsReq, this.f17776d.i())));
    }

    private void j(ApiStatisticsReq apiStatisticsReq) {
        this.f17776d.k(bq.b(a(apiStatisticsReq, this.f17776d.m())));
    }

    @Override // com.huawei.openalliance.ad.ppskit.vc
    public void a() {
        lw.b(f17773a, "report oaid consent cache in oobe processor");
        if (dh.l(this.f17775c)) {
            lw.d(f17773a, "cache consent result must in persistent processor");
        } else {
            le.b(this.f17775c).a(fc.f15682c, null, new b(), ConfirmResultRsp.class);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.vc
    public void a(int i10, String str) {
        if (TextUtils.isEmpty(str)) {
            lw.d(f17773a, "consent result is empty: " + str);
        } else {
            if (!dh.l(this.f17775c) && !dh.m(this.f17775c)) {
                lw.d(f17773a, "cache consent result must in persistent/oobe processor");
                return;
            }
            ApiStatisticsReq apiStatisticsReq = (ApiStatisticsReq) bq.b(str, ApiStatisticsReq.class, new Class[0]);
            if (apiStatisticsReq == null) {
                lw.d(f17773a, "consent result parse failed");
            } else {
                apiStatisticsReq.f(ha.q.e(this.f17775c) ? "0" : "1");
                b(i10, apiStatisticsReq);
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.vc
    public boolean a(int i10, ApiStatisticsReq apiStatisticsReq) {
        if (apiStatisticsReq == null) {
            lw.d(f17773a, "consent result is null");
            return false;
        }
        ContentValues contentValues = new ContentValues();
        contentValues.put("consent_result_type", Integer.valueOf(i10));
        contentValues.put("consent_result", bq.b(apiStatisticsReq));
        Uri uriF = dh.f(this.f17775c, cy.f14655f);
        if (com.huawei.openalliance.ad.ppskit.utils.ay.a(this.f17775c, uriF)) {
            return this.f17775c.getContentResolver().update(uriF, contentValues, null, null) > 0;
        }
        lw.c(f17773a, "provider uri invalid.");
        return false;
    }

    @Override // com.huawei.openalliance.ad.ppskit.vc
    public void b() {
        boolean zO = dh.o(this.f17775c);
        lw.b(f17773a, "oobe: " + zO);
        if (zO) {
            lw.b(f17773a, "not report consent result in oobe");
            return;
        }
        if (!dh.l(this.f17775c)) {
            lw.d(f17773a, "report consent result must in persistent processor");
            return;
        }
        final a aVarD = d();
        if (aVarD.h()) {
            ConfirmResultReq confirmResultReq = new ConfirmResultReq();
            ConfirmResultReq confirmResultReq2 = (ConfirmResultReq) bq.b(aVarD.a(), ConfirmResultReq.class, new Class[0]);
            ConfirmResultReq confirmResultReq3 = (ConfirmResultReq) bq.b(aVarD.b(), ConfirmResultReq.class, new Class[0]);
            ConfirmResultReq confirmResultReq4 = (ConfirmResultReq) bq.b(aVarD.c(), ConfirmResultReq.class, new Class[0]);
            ConfirmResultReq confirmResultReq5 = (ConfirmResultReq) bq.b(aVarD.d(), ConfirmResultReq.class, new Class[0]);
            ConfirmResultReq confirmResultReq6 = (ConfirmResultReq) bq.b(aVarD.e(), ConfirmResultReq.class, new Class[0]);
            ConfirmResultReq confirmResultReq7 = (ConfirmResultReq) bq.b(aVarD.f(), ConfirmResultReq.class, new Class[0]);
            ConfirmResultReq confirmResultReq8 = (ConfirmResultReq) bq.b(aVarD.g(), ConfirmResultReq.class, new Class[0]);
            a(confirmResultReq, confirmResultReq2);
            a(confirmResultReq, confirmResultReq3);
            a(confirmResultReq, confirmResultReq4);
            a(confirmResultReq, confirmResultReq5);
            a(confirmResultReq, confirmResultReq6);
            a(confirmResultReq, confirmResultReq7);
            a(confirmResultReq, confirmResultReq8);
            if (confirmResultReq.a() == null || confirmResultReq.a().size() == 0) {
                lw.b(f17773a, "oaid and location switch consent has no cache");
            } else {
                lw.b(f17773a, "report oaid and location switch consent cache in persistent");
                new aw(this.f17775c).a(this.f17775c.getPackageName(), com.huawei.openalliance.ad.ppskit.constant.aq.f14160a, confirmResultReq, new vn() { // from class: com.huawei.openalliance.ad.ppskit.td.1
                    @Override // com.huawei.openalliance.ad.ppskit.vn
                    public void a() {
                        td.this.a(aVarD);
                        lw.c(td.f17773a, "report oaid and location switch consent cache in persistent success");
                    }
                });
            }
        }
    }
}
