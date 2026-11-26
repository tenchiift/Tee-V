package com.applovin.impl;

import android.app.Activity;
import android.content.Context;
import android.os.SystemClock;
import com.applovin.impl.mediation.MaxAdWaterfallInfoImpl;
import com.applovin.impl.mediation.MaxErrorImpl;
import com.applovin.impl.mediation.MaxNetworkResponseInfoImpl;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.mediation.MaxAd;
import com.applovin.mediation.MaxAdFormat;
import com.applovin.mediation.MaxError;
import com.applovin.mediation.MaxErrorCode;
import com.applovin.mediation.MaxNetworkResponseInfo;
import com.applovin.sdk.AppLovinSdkUtils;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class h6 extends k5 {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private static final AtomicBoolean f6806o = new AtomicBoolean();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final c3 f6807g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final JSONObject f6808h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final List f6809i;
    private final com.applovin.impl.mediation.ads.a.InterfaceC0070a j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private final WeakReference f6810k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private final String f6811l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private long f6812m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private final List f6813n;

    public class b extends k5 {

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private final long f6814g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        private final int f6815h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        private final a3 f6816i;
        private final List j;

        public class a extends k3 {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ MaxAdFormat f6818b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            final /* synthetic */ String f6819c;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public a(com.applovin.impl.mediation.ads.a.InterfaceC0070a interfaceC0070a, MaxAdFormat maxAdFormat, String str) {
                super(interfaceC0070a);
                this.f6818b = maxAdFormat;
                this.f6819c = str;
            }

            @Override // com.applovin.mediation.MaxAdListener
            public void onAdLoadFailed(String str, MaxError maxError) {
                long jElapsedRealtime = SystemClock.elapsedRealtime() - b.this.f6814g;
                com.applovin.impl.sdk.p unused = b.this.f7031c;
                if (com.applovin.impl.sdk.p.a()) {
                    com.applovin.impl.sdk.p pVar = b.this.f7031c;
                    String str2 = b.this.f7030b;
                    StringBuilder sbD = com.applovin.impl.mediation.ads.d.d("Ad failed to load in ", jElapsedRealtime, " ms for ");
                    sbD.append(this.f6818b.getLabel());
                    sbD.append(" ad unit ");
                    sbD.append(str);
                    sbD.append(" with error: ");
                    sbD.append(maxError);
                    pVar.a(str2, sbD.toString());
                }
                b.this.b("failed to load ad: " + maxError.getCode());
                b bVar = b.this;
                bVar.a(bVar.f6816i, MaxNetworkResponseInfo.AdLoadState.FAILED_TO_LOAD, jElapsedRealtime, maxError);
                if (b.this.f6815h >= b.this.j.size() - 1) {
                    h6.this.b(new MaxErrorImpl(-5001, "MAX returned eligible ads from mediated networks, but all ads failed to load. Inspect getWaterfall() for more info."));
                } else {
                    b bVar2 = b.this;
                    b.this.f7029a.s0().a((k5) new b(bVar2.f6815h + 1, b.this.j), f6.b.MEDIATION);
                }
            }

            @Override // com.applovin.mediation.MaxAdListener
            public void onAdLoaded(MaxAd maxAd) {
                b.this.b("loaded ad");
                long jElapsedRealtime = SystemClock.elapsedRealtime() - b.this.f6814g;
                com.applovin.impl.sdk.p unused = b.this.f7031c;
                if (com.applovin.impl.sdk.p.a()) {
                    com.applovin.impl.sdk.p pVar = b.this.f7031c;
                    String str = b.this.f7030b;
                    StringBuilder sbD = com.applovin.impl.mediation.ads.d.d("Ad loaded in ", jElapsedRealtime, "ms for ");
                    sbD.append(this.f6818b.getLabel());
                    sbD.append(" ad unit ");
                    androidx.appcompat.app.q.f(sbD, this.f6819c, pVar, str);
                }
                a3 a3Var = (a3) maxAd;
                b.this.a(a3Var, MaxNetworkResponseInfo.AdLoadState.AD_LOADED, jElapsedRealtime, null);
                int i10 = b.this.f6815h;
                while (true) {
                    i10++;
                    if (i10 >= b.this.j.size()) {
                        h6.this.b(a3Var);
                        return;
                    } else {
                        b bVar = b.this;
                        bVar.a((a3) bVar.j.get(i10), MaxNetworkResponseInfo.AdLoadState.AD_LOAD_NOT_ATTEMPTED, -1L, null);
                    }
                }
            }
        }

        private b(int i10, List list) {
            super(h6.this.f7030b, h6.this.f7029a, h6.this.f6807g.b());
            this.f6814g = SystemClock.elapsedRealtime();
            this.f6815h = i10;
            this.f6816i = (a3) list.get(i10);
            this.j = list;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void a(a3 a3Var, MaxNetworkResponseInfo.AdLoadState adLoadState, long j, MaxError maxError) {
            h6.this.f6813n.add(new MaxNetworkResponseInfoImpl(adLoadState, y3.a(a3Var.b()), a3Var.F(), a3Var.Z(), j, a3Var.C(), maxError));
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void b(String str) {
        }

        @Override // java.lang.Runnable
        public void run() {
            String strB = h6.this.f6807g.b();
            MaxAdFormat maxAdFormatA = h6.this.f6807g.a();
            if (com.applovin.impl.sdk.p.a()) {
                com.applovin.impl.sdk.p pVar = this.f7031c;
                String str = this.f7030b;
                StringBuilder sb2 = new StringBuilder("Loading ad ");
                sb2.append(this.f6815h + 1);
                sb2.append(" of ");
                sb2.append(this.j.size());
                sb2.append(" from ");
                sb2.append(this.f6816i.c());
                sb2.append(" for ");
                sb2.append(maxAdFormatA.getLabel());
                sb2.append(" ad unit ");
                androidx.appcompat.app.q.f(sb2, strB, pVar, str);
            }
            b("started to load ad");
            Context context = (Context) h6.this.f6810k.get();
            if (context instanceof Activity) {
            } else {
                this.f7029a.w0();
            }
            this.f7029a.c0().b(this.f6816i);
            this.f7029a.Z();
            a3 a3Var = this.f6816i;
            new a(h6.this.j, maxAdFormatA, strB);
        }
    }

    public h6(c3 c3Var, JSONObject jSONObject, Context context, com.applovin.impl.sdk.l lVar, com.applovin.impl.mediation.ads.a.InterfaceC0070a interfaceC0070a) {
        super("TaskProcessMediationWaterfall", lVar, c3Var.b());
        this.f6807g = c3Var;
        this.f6808h = jSONObject;
        this.j = interfaceC0070a;
        this.f6810k = new WeakReference(context);
        this.f6811l = JsonUtils.getString(jSONObject, "mcode", "");
        JSONArray jSONArrayG = androidx.appcompat.widget.y.g(jSONObject, "ads");
        this.f6809i = new ArrayList(jSONArrayG.length());
        for (int i10 = 0; i10 < jSONArrayG.length(); i10++) {
            this.f6809i.add(a3.a(c3Var, JsonUtils.getJSONObject(jSONArrayG, i10, (JSONObject) null), jSONObject, lVar));
        }
        this.f6813n = new ArrayList(this.f6809i.size());
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public void b(MaxError maxError) {
        ArrayList arrayList = new ArrayList(this.f6813n.size());
        for (MaxNetworkResponseInfo maxNetworkResponseInfo : this.f6813n) {
            if (maxNetworkResponseInfo.getAdLoadState() == MaxNetworkResponseInfo.AdLoadState.FAILED_TO_LOAD) {
                arrayList.add(maxNetworkResponseInfo);
            }
        }
        if (arrayList.size() > 0) {
            StringBuilder sb2 = new StringBuilder("======FAILED AD LOADS======\n");
            int i10 = 0;
            while (i10 < arrayList.size()) {
                MaxNetworkResponseInfo maxNetworkResponseInfo2 = (MaxNetworkResponseInfo) arrayList.get(i10);
                i10++;
                sb2.append(i10);
                sb2.append(") ");
                sb2.append(maxNetworkResponseInfo2.getMediatedNetwork().getName());
                sb2.append("\n..code: ");
                sb2.append(maxNetworkResponseInfo2.getError().getCode());
                sb2.append("\n..message: ");
                sb2.append(maxNetworkResponseInfo2.getError().getMessage());
                sb2.append("\n");
            }
            ((MaxErrorImpl) maxError).setAdLoadFailureInfo(sb2.toString());
        }
        String strB = this.f6807g.b();
        long jElapsedRealtime = SystemClock.elapsedRealtime() - this.f6812m;
        if (com.applovin.impl.sdk.p.a()) {
            com.applovin.impl.sdk.p pVar = this.f7031c;
            String str = this.f7030b;
            StringBuilder sbD = com.applovin.impl.mediation.ads.d.d("Waterfall failed in ", jElapsedRealtime, "ms for ");
            sbD.append(this.f6807g.a().getLabel());
            sbD.append(" ad unit ");
            sbD.append(strB);
            sbD.append(" with error: ");
            sbD.append(maxError);
            pVar.d(str, sbD.toString());
        }
        ((MaxErrorImpl) maxError).setWaterfall(new MaxAdWaterfallInfoImpl(null, JsonUtils.getString(this.f6808h, "waterfall_name", ""), JsonUtils.getString(this.f6808h, "waterfall_test_name", ""), jElapsedRealtime, this.f6813n, this.f6807g, JsonUtils.optList(JsonUtils.getJSONArray(this.f6808h, "mwf_info_urls", null), Collections.EMPTY_LIST), this.f6811l, JsonUtils.getString(this.f6808h, "event_id", "")));
        v2.a(this.j, strB, maxError);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(a3 a3Var) {
        this.f7029a.c0().c(a3Var);
        long jElapsedRealtime = SystemClock.elapsedRealtime() - this.f6812m;
        if (com.applovin.impl.sdk.p.a()) {
            com.applovin.impl.sdk.p pVar = this.f7031c;
            String str = this.f7030b;
            StringBuilder sbD = com.applovin.impl.mediation.ads.d.d("Waterfall loaded in ", jElapsedRealtime, "ms from ");
            sbD.append(a3Var.c());
            sbD.append(" for ");
            sbD.append(this.f6807g.a().getLabel());
            sbD.append(" ad unit ");
            sbD.append(this.f6807g.b());
            pVar.d(str, sbD.toString());
        }
        a3Var.a(new MaxAdWaterfallInfoImpl(a3Var, jElapsedRealtime, this.f6813n, this.f6811l));
        v2.f(this.j, a3Var);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void e() {
        q7.a("MAX SDK Not Initialized In Test Mode", "Test ads may not load. Please force close and restart the app if you experience issues.", this.f7029a.w0());
    }

    @Override // java.lang.Runnable
    public void run() {
        MaxErrorImpl maxErrorImpl;
        this.f6812m = SystemClock.elapsedRealtime();
        int i10 = 0;
        if (this.f6808h.optBoolean("is_testing", false) && !this.f7029a.u0().c() && f6806o.compareAndSet(false, true)) {
            AppLovinSdkUtils.runOnUiThread(new ah.a5(this, 2));
        }
        String strB = this.f6807g.b();
        MaxAdFormat maxAdFormatA = this.f6807g.a();
        if (this.f6809i.size() > 0) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.a(this.f7030b, "Starting waterfall for " + maxAdFormatA.getLabel() + " ad unit " + strB + " with " + this.f6809i.size() + " ad(s)...");
            }
            this.f7029a.s0().a(new b(i10, this.f6809i));
            return;
        }
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.k(this.f7030b, "No ads were returned from the server for " + maxAdFormatA.getLabel() + " ad unit " + strB);
        }
        q7.a(strB, maxAdFormatA, this.f6808h, this.f7029a);
        JSONObject jSONObject = JsonUtils.getJSONObject(this.f6808h, "settings", new JSONObject());
        long j = JsonUtils.getLong(jSONObject, "alfdcs", 0L);
        if (y3.a(this.f6808h, strB, this.f7029a)) {
            maxErrorImpl = new MaxErrorImpl(MaxErrorCode.INVALID_AD_UNIT_ID, a0.a.b("Ad Unit ID ", strB, " is invalid or disabled.\nMake sure to use an Ad Unit ID from the MAX dashboard that is enabled and configured for the current application.\nFor more information, see https://support.axon.ai/en/max/getting-started#step-2-create-an-ad-unit\nNote: New ad units cannot load ads until 30-60 minutes after they are created"));
            if (q7.c(this.f7029a) && ((Boolean) this.f7029a.a(z4.E6)).booleanValue()) {
                j = 0;
            }
        } else {
            maxErrorImpl = new MaxErrorImpl(204, "MAX returned no eligible ads from any mediated networks for this app/device");
        }
        if (j <= 0) {
            b(maxErrorImpl);
            return;
        }
        long millis = TimeUnit.SECONDS.toMillis(j);
        u9 u9Var = new u9(0, this, maxErrorImpl);
        if (JsonUtils.getBoolean(jSONObject, "alfdcs_iba", Boolean.FALSE).booleanValue()) {
            i0.a(millis, this.f7029a, u9Var);
        } else {
            AppLovinSdkUtils.runOnUiThreadDelayed(u9Var, millis);
        }
    }
}
