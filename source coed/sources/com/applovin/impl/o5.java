package com.applovin.impl;

import android.net.Uri;
import android.os.SystemClock;
import com.applovin.impl.sdk.ad.AppLovinAdImpl;
import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.sdk.AppLovinAdLoadListener;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class o5 extends n5 {

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private final com.applovin.impl.sdk.ad.a f7728r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private final long f7729s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private boolean f7730t;
    private boolean u;

    public class a implements e0.a {
        public a() {
        }

        @Override // com.applovin.impl.e0.a
        public void a(Uri uri) {
            if (uri != null) {
                o5.this.f7728r.n1();
                o5.this.f7728r.a(uri);
            }
        }
    }

    public class b implements n5.c {
        public b() {
        }

        @Override // com.applovin.impl.n5.c
        public void a(String str) {
            o5.this.f7728r.d(o5.this.c(str));
            o5.this.f7728r.b(true);
            com.applovin.impl.sdk.p pVar = o5.this.f7031c;
            if (com.applovin.impl.sdk.p.a()) {
                o5 o5Var = o5.this;
                o5Var.f7031c.a(o5Var.f7030b, "Finish caching non-video resources for ad #" + o5.this.f7728r.getAdIdNumber());
            }
            o5 o5Var2 = o5.this;
            o5Var2.f7031c.f(o5Var2.f7030b, "Ad updated with cachedHTML = " + o5.this.f7728r.h1());
        }
    }

    public o5(com.applovin.impl.sdk.ad.a aVar, long j, com.applovin.impl.sdk.l lVar, AppLovinAdLoadListener appLovinAdLoadListener) {
        super("TaskCacheAppLovinAd", aVar, lVar, appLovinAdLoadListener);
        this.f7728r = aVar;
        this.f7729s = j;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String c(String str) {
        if (q7.j(com.applovin.impl.sdk.l.p())) {
            str = q7.c(str);
        }
        if (!this.f7728r.isOpenMeasurementEnabled()) {
            return str;
        }
        return this.f7029a.g0().a(str, h2.a((AppLovinAdImpl) this.f7666g));
    }

    private void j() {
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.a(this.f7030b, "Caching non-optional HTML resources...");
        }
        this.f7728r.d(c(a(this.f7728r.h1(), this.f7728r.V(), this.f7728r)));
        this.f7728r.b(true);
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.a(this.f7030b, "Finish caching non-optional HTML resources for ad #" + this.f7728r.getAdIdNumber());
        }
        this.f7031c.f(this.f7030b, "Ad HTML updated to reference locally cached non-optional resources = " + this.f7728r.h1());
    }

    private void k() {
        Uri uriB;
        if (i() || (uriB = b(this.f7728r.l1())) == null) {
            return;
        }
        this.f7728r.n1();
        this.f7728r.a(uriB);
    }

    private d0 l() {
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.a(this.f7030b, "Caching HTML resources...");
        }
        return a(this.f7728r.h1(), this.f7728r.V(), new b());
    }

    private e0 m() {
        return a(this.f7728r.l1(), new a());
    }

    private void n() {
        ArrayList arrayList = new ArrayList(this.f7728r.J());
        arrayList.addAll(this.f7728r.c0());
        if (CollectionUtils.isEmpty(arrayList)) {
            return;
        }
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.a(this.f7030b, "Caching optional HTML resources...");
        }
        String strH1 = this.f7728r.h1();
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            String str = (String) obj;
            if (com.applovin.impl.sdk.p.a()) {
                a0.g.g("Caching optional resource: ", str, this.f7031c, this.f7030b);
            }
            int iA = this.f7029a.I().a(str, this.f7666g);
            Map mapA = h2.a((AppLovinAdImpl) this.f7666g);
            String strA = this.f7029a.I().a(com.applovin.impl.sdk.l.p(), str, this.f7728r.getCachePrefix(), this.f7728r.V(), true, true, iA, this.f7668i, mapA);
            if (StringUtils.isValidString(strA)) {
                if (com.applovin.impl.sdk.p.a()) {
                    a0.g.g("Updating HTML with cached optional resource: ", strA, this.f7031c, this.f7030b);
                }
                this.f7728r.a(strA, str);
                strH1 = strH1.replace(str, strA);
                this.f7728r.d(strH1);
            } else {
                if (com.applovin.impl.sdk.p.a()) {
                    this.f7031c.b(this.f7030b, "Failed to cache optional resource: " + str);
                }
                a(str, "cacheOptionalHtmlResource", mapA);
            }
        }
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.a(this.f7030b, "Finish caching optional HTML resources for ad #" + this.f7728r.getAdIdNumber());
        }
    }

    private void o() {
        Long l10 = (Long) this.f7029a.a(z4.f8987a1);
        if (l10.longValue() <= 0) {
            e();
            return;
        }
        long jE1 = (this.f7728r.e1() - l10.longValue()) - (SystemClock.elapsedRealtime() - this.f7729s);
        if (jE1 > 0) {
            this.f7029a.s0().a(new u6(this.f7029a, "delayAdLoadSuccessCallback", new ab.d(this, 3)), f6.b.CACHING, jE1);
        } else {
            e();
        }
    }

    public void b(boolean z10) {
        this.u = z10;
    }

    public void c(boolean z10) {
        this.f7730t = z10;
    }

    @Override // com.applovin.impl.n5, java.lang.Runnable
    public void run() {
        super.run();
        boolean zD0 = this.f7728r.D0();
        boolean z10 = this.u;
        if (zD0 || z10) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.a(this.f7030b, "Begin caching for streaming ad #" + this.f7728r.getAdIdNumber() + "...");
            }
            if (((Boolean) this.f7029a.a(z4.J0)).booleanValue()) {
                ArrayList arrayList = new ArrayList();
                if (!zD0) {
                    e();
                    d0 d0VarL = l();
                    if (d0VarL != null) {
                        arrayList.add(d0VarL);
                    }
                } else if (this.f7730t) {
                    e();
                    d0 d0VarL2 = l();
                    if (d0VarL2 != null) {
                        arrayList.add(d0VarL2);
                    }
                    e0 e0VarM = m();
                    if (e0VarM != null) {
                        arrayList.add(e0VarM);
                    }
                } else {
                    d0 d0VarL3 = l();
                    if (d0VarL3 != null) {
                        a(Arrays.asList(d0VarL3));
                    }
                    e();
                    e0 e0VarM2 = m();
                    if (e0VarM2 != null) {
                        arrayList.add(e0VarM2);
                    }
                }
                a(arrayList);
                e();
            } else if (zD0) {
                if (this.f7730t) {
                    e();
                }
                j();
                if (!this.f7730t) {
                    e();
                }
                k();
            } else {
                e();
                j();
            }
        } else {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.a(this.f7030b, "Begin processing for non-streaming ad #" + this.f7728r.getAdIdNumber() + "...");
            }
            if (((Boolean) this.f7029a.a(z4.J0)).booleanValue()) {
                ArrayList arrayList2 = new ArrayList();
                d0 d0VarL4 = l();
                if (d0VarL4 != null) {
                    arrayList2.add(d0VarL4);
                }
                e0 e0VarM3 = m();
                if (e0VarM3 != null) {
                    arrayList2.add(e0VarM3);
                }
                a(arrayList2);
                o();
                n();
                e();
            } else {
                j();
                k();
                o();
                n();
                e();
            }
        }
        h();
    }
}
