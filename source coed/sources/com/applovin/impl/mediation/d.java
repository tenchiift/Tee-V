package com.applovin.impl.mediation;

import android.content.Context;
import android.os.SystemClock;
import com.applovin.impl.a3;
import com.applovin.impl.c3;
import com.applovin.impl.f6;
import com.applovin.impl.k5;
import com.applovin.impl.q7;
import com.applovin.impl.r5;
import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.impl.t3;
import com.applovin.impl.u3;
import com.applovin.impl.v2;
import com.applovin.impl.v3;
import com.applovin.impl.w3;
import com.applovin.impl.x5;
import com.applovin.impl.z4;
import com.applovin.mediation.MaxAd;
import com.applovin.mediation.MaxAdFormat;
import com.applovin.mediation.MaxError;
import com.applovin.sdk.AppLovinSdkUtils;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import j$.util.DesugarCollections;
import java.lang.ref.WeakReference;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.JSONArray;

/* JADX INFO: loaded from: classes.dex */
public class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f7355a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Map f7356b = new HashMap(4);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Object f7357c = new Object();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Map f7358d = new HashMap(4);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final Object f7359e = new Object();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final Map f7360f = new HashMap();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final Object f7361g = new Object();

    public class a implements r5.b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ long f7362a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ Map f7363b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ String f7364c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ c3 f7365d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        final /* synthetic */ Context f7366e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        final /* synthetic */ com.applovin.impl.mediation.ads.a.InterfaceC0070a f7367f;

        public a(long j, Map map, String str, c3 c3Var, Context context, com.applovin.impl.mediation.ads.a.InterfaceC0070a interfaceC0070a) {
            this.f7362a = j;
            this.f7363b = map;
            this.f7364c = str;
            this.f7365d = c3Var;
            this.f7366e = context;
            this.f7367f = interfaceC0070a;
        }

        @Override // com.applovin.impl.r5.b
        public void a(JSONArray jSONArray) {
            this.f7363b.put("sct_ms", Long.valueOf(SystemClock.elapsedRealtime() - this.f7362a));
            this.f7363b.put("calfc", Integer.valueOf(d.this.b(this.f7364c)));
            x5 x5Var = new x5(this.f7365d, jSONArray, this.f7366e, d.this.f7355a, this.f7367f);
            if (((Boolean) d.this.f7355a.a(t3.A8)).booleanValue()) {
                d.this.f7355a.s0().a((k5) x5Var, f6.b.MEDIATION);
            } else {
                d.this.f7355a.s0().a(x5Var);
            }
        }
    }

    public static class b implements com.applovin.impl.mediation.ads.a.InterfaceC0070a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final com.applovin.impl.sdk.l f7369a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final WeakReference f7370b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final d f7371c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final c f7372d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private final MaxAdFormat f7373e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private final Map f7374f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private final Map f7375g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        private final Map f7376h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        private final int f7377i;
        private long j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        private long f7378k;

        private b(Map map, Map map2, Map map3, c cVar, MaxAdFormat maxAdFormat, long j, long j10, d dVar, com.applovin.impl.sdk.l lVar, Context context) {
            this.f7369a = lVar;
            this.f7370b = new WeakReference(context);
            this.f7371c = dVar;
            this.f7372d = cVar;
            this.f7373e = maxAdFormat;
            this.f7375g = map2;
            this.f7374f = map;
            this.f7376h = map3;
            this.j = j;
            this.f7378k = j10;
            if (CollectionUtils.getBoolean(map2, "disable_auto_retries")) {
                this.f7377i = -1;
            } else if (0 == 0 || !CollectionUtils.getBoolean(map2, "auto_refresh_stopped")) {
                this.f7377i = ((Integer) lVar.a(t3.f8648t8)).intValue();
            } else {
                this.f7377i = Math.min(2, ((Integer) lVar.a(t3.f8648t8)).intValue());
            }
        }

        public /* synthetic */ b(Map map, Map map2, Map map3, c cVar, MaxAdFormat maxAdFormat, long j, long j10, d dVar, com.applovin.impl.sdk.l lVar, Context context, a aVar) {
            this(map, map2, map3, cVar, maxAdFormat, j, j10, dVar, lVar, context);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void a(int i10, String str) {
            this.f7375g.put("retry_delay_sec", Integer.valueOf(i10));
            this.f7375g.put("retry_attempt", Integer.valueOf(this.f7372d.f7381c));
            Context contextP = (Context) this.f7370b.get();
            if (contextP == null) {
                contextP = com.applovin.impl.sdk.l.p();
            }
            Context context = contextP;
            this.f7376h.put("art", com.applovin.impl.i.EXPONENTIAL_RETRY.b());
            this.f7376h.put("era", Integer.valueOf(this.f7372d.f7381c));
            this.f7378k = System.currentTimeMillis();
            this.f7371c.a(str, this.f7373e, this.f7374f, this.f7375g, this.f7376h, context, this);
        }

        @Override // com.applovin.mediation.MaxAdListener
        public void onAdClicked(MaxAd maxAd) {
        }

        @Override // com.applovin.mediation.MaxAdListener
        public void onAdDisplayFailed(MaxAd maxAd, MaxError maxError) {
        }

        @Override // com.applovin.mediation.MaxAdListener
        public void onAdDisplayed(MaxAd maxAd) {
        }

        @Override // com.applovin.mediation.MaxAdListener
        public void onAdHidden(MaxAd maxAd) {
            throw new IllegalStateException("Wrong callback invoked for ad: " + maxAd);
        }

        @Override // com.applovin.mediation.MaxAdListener
        public void onAdLoadFailed(final String str, MaxError maxError) {
            MaxError maxError2;
            this.f7371c.c(str);
            long jElapsedRealtime = SystemClock.elapsedRealtime() - this.j;
            MaxAdWaterfallInfoImpl maxAdWaterfallInfoImpl = (MaxAdWaterfallInfoImpl) maxError.getWaterfall();
            if (maxAdWaterfallInfoImpl != null) {
                maxError2 = maxError;
                this.f7369a.Z().processWaterfallInfoPostback(maxAdWaterfallInfoImpl, maxError2, this.f7378k, jElapsedRealtime);
            } else {
                maxError2 = maxError;
            }
            boolean z10 = maxError2.getCode() == -5603 && q7.c(this.f7369a) && ((Boolean) this.f7369a.a(z4.E6)).booleanValue();
            if (this.f7369a.a(t3.f8649u8, this.f7373e) && this.f7372d.f7381c < this.f7377i && !z10) {
                c.e(this.f7372d);
                final int iPow = (int) Math.pow(2.0d, this.f7372d.f7381c);
                AppLovinSdkUtils.runOnUiThreadDelayed(new Runnable() { // from class: com.applovin.impl.mediation.s
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f7601a.a(iPow, str);
                    }
                }, TimeUnit.SECONDS.toMillis(iPow));
                return;
            }
            this.f7372d.f7381c = 0;
            this.f7372d.f7380b.set(false);
            if (this.f7372d.f7382d != null) {
                MaxErrorImpl maxErrorImpl = (MaxErrorImpl) maxError2;
                maxErrorImpl.setLoadTag(this.f7372d.f7379a);
                maxErrorImpl.setRequestLatencyMillis(jElapsedRealtime);
                v2.a(this.f7372d.f7382d, str, maxError2);
                this.f7372d.f7382d = null;
            }
        }

        @Override // com.applovin.mediation.MaxAdListener
        public void onAdLoaded(MaxAd maxAd) {
            a3 a3Var = (a3) maxAd;
            a3Var.i(this.f7372d.f7379a);
            a3Var.a(SystemClock.elapsedRealtime() - this.j);
            MaxAdWaterfallInfoImpl maxAdWaterfallInfoImpl = (MaxAdWaterfallInfoImpl) a3Var.getWaterfall();
            if (maxAdWaterfallInfoImpl != null) {
                this.f7369a.Z().processWaterfallInfoPostback(maxAdWaterfallInfoImpl, null, this.f7378k, a3Var.getRequestLatencyMillis());
            }
            this.f7371c.a(maxAd.getAdUnitId());
            this.f7372d.f7381c = 0;
            if (this.f7372d.f7382d == null) {
                this.f7371c.a(a3Var);
                this.f7372d.f7380b.set(false);
                return;
            }
            a3Var.B().c().a(this.f7372d.f7382d);
            com.applovin.impl.mediation.ads.a.InterfaceC0070a unused = this.f7372d.f7382d;
            if (a3Var.R().endsWith("load")) {
                com.applovin.impl.mediation.ads.a.InterfaceC0070a unused2 = this.f7372d.f7382d;
            }
            this.f7372d.f7382d = null;
            if (((Boolean) this.f7369a.a(t3.f8645q8)).booleanValue() || !this.f7371c.a(maxAd)) {
                this.f7372d.f7380b.set(false);
                return;
            }
            Context contextP = (Context) this.f7370b.get();
            if (contextP == null) {
                contextP = com.applovin.impl.sdk.l.p();
            }
            Context context = contextP;
            this.j = SystemClock.elapsedRealtime();
            this.f7378k = System.currentTimeMillis();
            this.f7376h.put("art", com.applovin.impl.i.SEQUENTIAL_OR_PRECACHE.b());
            this.f7371c.a(maxAd.getAdUnitId(), maxAd.getFormat(), this.f7374f, this.f7375g, this.f7376h, context, this);
        }

        @Override // com.applovin.mediation.MaxAdRequestListener
        public void onAdRequestStarted(String str) {
        }

        @Override // com.applovin.mediation.MaxAdRevenueListener
        public void onAdRevenuePaid(MaxAd maxAd) {
        }
    }

    public static class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final String f7379a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final AtomicBoolean f7380b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private int f7381c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private volatile com.applovin.impl.mediation.ads.a.InterfaceC0070a f7382d;

        private c(String str) {
            this.f7380b = new AtomicBoolean();
            this.f7379a = str;
        }

        public /* synthetic */ c(String str, a aVar) {
            this(str);
        }

        public static /* synthetic */ int e(c cVar) {
            int i10 = cVar.f7381c;
            cVar.f7381c = i10 + 1;
            return i10;
        }
    }

    public d(com.applovin.impl.sdk.l lVar) {
        this.f7355a = lVar;
    }

    private int a(Map map, u3.a aVar) {
        Long l10;
        if (map == null || (l10 = (Long) map.get(aVar.b())) == null) {
            return -1;
        }
        return l10.intValue();
    }

    private com.applovin.impl.h a(String str, MaxAdFormat maxAdFormat) {
        if (!((Boolean) this.f7355a.a(z4.R4)).booleanValue()) {
            return new com.applovin.impl.h(-1, -1, -1, -1);
        }
        w3 w3VarA0 = this.f7355a.a0();
        u3 u3Var = u3.f8691e;
        Map mapA = w3VarA0.a(u3Var, v3.a(str));
        u3.a aVar = u3.a.SESSION;
        int iA = a(mapA, aVar);
        u3.a aVar2 = u3.a.INSTALL;
        int iA2 = a(mapA, aVar2);
        Map mapA2 = this.f7355a.a0().a(u3Var, v3.a(maxAdFormat));
        return new com.applovin.impl.h(iA, iA2, a(mapA2, aVar), a(mapA2, aVar2));
    }

    private c a(String str, String str2) {
        c cVar;
        synchronized (this.f7357c) {
            try {
                String strB = b(str, str2);
                cVar = (c) this.f7356b.get(strB);
                if (cVar == null) {
                    cVar = new c(str2, null);
                    this.f7356b.put(strB, cVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return cVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(a3 a3Var) {
        synchronized (this.f7359e) {
            try {
                if (this.f7358d.containsKey(a3Var.getAdUnitId())) {
                    com.applovin.impl.sdk.p.h("AppLovinSdk", "Ad in cache already: " + a3Var.getAdUnitId());
                }
                this.f7358d.put(a3Var.getAdUnitId(), a3Var);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(String str) {
        synchronized (this.f7361g) {
            try {
                this.f7355a.Q();
                if (com.applovin.impl.sdk.p.a()) {
                    this.f7355a.Q().a("MediationAdLoadManager", "Clearing ad load failures count for ad unit ID: " + str);
                }
                this.f7360f.remove(str);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(String str, MaxAdFormat maxAdFormat, Map map, Map map2, Map map3, Context context, com.applovin.impl.mediation.ads.a.InterfaceC0070a interfaceC0070a) {
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        c3 c3Var = new c3(str, maxAdFormat, map, map2, map3, a(str, maxAdFormat));
        this.f7355a.s0().a((k5) new r5(c3Var, context, this.f7355a, new a(jElapsedRealtime, map3, str, c3Var, context, interfaceC0070a)), f6.b.MEDIATION);
    }

    private String b(String str, String str2) {
        StringBuilder sbD = androidx.appcompat.app.q.d(str);
        sbD.append(str2 != null ? aw.ky.concat(str2) : "");
        return sbD.toString();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c(String str) {
        synchronized (this.f7361g) {
            try {
                this.f7355a.Q();
                if (com.applovin.impl.sdk.p.a()) {
                    this.f7355a.Q().a("MediationAdLoadManager", "Incrementing ad load failures count for ad unit ID: " + str);
                }
                Integer num = (Integer) this.f7360f.get(str);
                if (num == null) {
                    num = 0;
                }
                this.f7360f.put(str, Integer.valueOf(num.intValue() + 1));
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private a3 e(String str) {
        a3 a3Var;
        synchronized (this.f7359e) {
            a3Var = (a3) this.f7358d.get(str);
            this.f7358d.remove(str);
        }
        return a3Var;
    }

    public void a(String str, String str2, MaxAdFormat maxAdFormat, com.applovin.impl.i iVar, Map map, Map map2, Context context, com.applovin.impl.mediation.ads.a.InterfaceC0070a interfaceC0070a) {
        a3 a3VarE;
        if (this.f7355a.u0().d() || q7.h(com.applovin.impl.sdk.l.p())) {
            a3VarE = null;
        } else if (interfaceC0070a == null && d(str)) {
            return;
        } else {
            a3VarE = e(str);
        }
        if (a3VarE != null) {
            a3VarE.i(str2);
            a3VarE.B().c().a(interfaceC0070a);
            if (a3VarE.R().endsWith("load")) {
            }
            if (((Boolean) this.f7355a.a(t3.f8645q8)).booleanValue() && a((MaxAd) a3VarE)) {
                return;
            }
        }
        c cVarA = a(str, str2);
        if (cVarA.f7380b.compareAndSet(false, true)) {
            if (a3VarE == null) {
                cVarA.f7382d = interfaceC0070a;
            }
            Map mapSynchronizedMap = DesugarCollections.synchronizedMap(new HashMap());
            mapSynchronizedMap.put("art", iVar.b());
            if (StringUtils.isValidString(str2)) {
                mapSynchronizedMap.put("alt", str2);
            }
            a(str, maxAdFormat, map, map2, mapSynchronizedMap, context, new b(map, map2, mapSynchronizedMap, cVarA, maxAdFormat, SystemClock.elapsedRealtime(), System.currentTimeMillis(), this, this.f7355a, context, null));
            return;
        }
        if (cVarA.f7382d != null && cVarA.f7382d != interfaceC0070a) {
            com.applovin.impl.sdk.p.j("MediationAdLoadManager", "Attempting to load ad for same ad unit id (" + str + ") while another ad load is already in progress!");
        }
        cVarA.f7382d = interfaceC0070a;
    }

    public boolean a(MaxAd maxAd) {
        return ((!this.f7355a.c(t3.f8643o8).contains(maxAd.getAdUnitId()) && !this.f7355a.a(t3.f8642n8, maxAd.getFormat())) || this.f7355a.u0().c() || this.f7355a.u0().d()) ? false : true;
    }

    public int b(String str) {
        int iIntValue;
        synchronized (this.f7361g) {
            try {
                Integer num = (Integer) this.f7360f.get(str);
                iIntValue = num != null ? num.intValue() : 0;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return iIntValue;
    }

    public void c(String str, String str2) {
        synchronized (this.f7357c) {
            this.f7356b.remove(b(str, str2));
        }
    }

    public boolean d(String str) {
        boolean z10;
        synchronized (this.f7359e) {
            z10 = this.f7358d.get(str) != null;
        }
        return z10;
    }
}
