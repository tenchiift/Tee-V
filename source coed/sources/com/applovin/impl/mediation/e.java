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
import java.util.ArrayDeque;
import java.util.HashMap;
import java.util.Map;
import java.util.Queue;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.JSONArray;

/* JADX INFO: loaded from: classes.dex */
public class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f7428a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Map f7429b = new HashMap(4);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Object f7430c = new Object();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Map f7431d = new HashMap(4);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final Object f7432e = new Object();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final Map f7433f = DesugarCollections.synchronizedMap(new HashMap(4));

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final Map f7434g = new HashMap();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final Object f7435h = new Object();

    public class a implements r5.b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ long f7436a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ Map f7437b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ String f7438c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ c3 f7439d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        final /* synthetic */ Context f7440e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        final /* synthetic */ com.applovin.impl.mediation.ads.a.InterfaceC0070a f7441f;

        public a(long j, Map map, String str, c3 c3Var, Context context, com.applovin.impl.mediation.ads.a.InterfaceC0070a interfaceC0070a) {
            this.f7436a = j;
            this.f7437b = map;
            this.f7438c = str;
            this.f7439d = c3Var;
            this.f7440e = context;
            this.f7441f = interfaceC0070a;
        }

        @Override // com.applovin.impl.r5.b
        public void a(JSONArray jSONArray) {
            this.f7437b.put("sct_ms", Long.valueOf(SystemClock.elapsedRealtime() - this.f7436a));
            this.f7437b.put("calfc", Integer.valueOf(e.this.b(this.f7438c)));
            x5 x5Var = new x5(this.f7439d, jSONArray, this.f7440e, e.this.f7428a, this.f7441f);
            if (((Boolean) e.this.f7428a.a(t3.A8)).booleanValue()) {
                e.this.f7428a.s0().a((k5) x5Var, f6.b.MEDIATION);
            } else {
                e.this.f7428a.s0().a(x5Var);
            }
        }
    }

    public static class b implements com.applovin.impl.mediation.ads.a.InterfaceC0070a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final com.applovin.impl.sdk.l f7443a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final WeakReference f7444b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final e f7445c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final c f7446d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private final MaxAdFormat f7447e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private final Map f7448f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private final Map f7449g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        private final Map f7450h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        private final int f7451i;
        private long j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        private long f7452k;

        private b(Map map, Map map2, Map map3, c cVar, MaxAdFormat maxAdFormat, long j, long j10, e eVar, com.applovin.impl.sdk.l lVar, Context context) {
            this.f7443a = lVar;
            this.f7444b = new WeakReference(context);
            this.f7445c = eVar;
            this.f7446d = cVar;
            this.f7447e = maxAdFormat;
            this.f7449g = map2;
            this.f7448f = map;
            this.f7450h = map3;
            this.j = j;
            this.f7452k = j10;
            if (CollectionUtils.getBoolean(map2, "disable_auto_retries")) {
                this.f7451i = -1;
            } else if (0 == 0 || !CollectionUtils.getBoolean(map2, "auto_refresh_stopped")) {
                this.f7451i = ((Integer) lVar.a(t3.f8648t8)).intValue();
            } else {
                this.f7451i = Math.min(2, ((Integer) lVar.a(t3.f8648t8)).intValue());
            }
        }

        public /* synthetic */ b(Map map, Map map2, Map map3, c cVar, MaxAdFormat maxAdFormat, long j, long j10, e eVar, com.applovin.impl.sdk.l lVar, Context context, a aVar) {
            this(map, map2, map3, cVar, maxAdFormat, j, j10, eVar, lVar, context);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void a(int i10, String str) {
            this.f7449g.put("retry_delay_sec", Integer.valueOf(i10));
            this.f7449g.put("retry_attempt", Integer.valueOf(this.f7446d.f7455c));
            Context contextP = (Context) this.f7444b.get();
            if (contextP == null) {
                contextP = com.applovin.impl.sdk.l.p();
            }
            Context context = contextP;
            this.f7450h.put("art", com.applovin.impl.i.EXPONENTIAL_RETRY.b());
            this.f7450h.put("era", Integer.valueOf(this.f7446d.f7455c));
            this.f7452k = System.currentTimeMillis();
            this.f7445c.a(str, this.f7447e, this.f7448f, this.f7449g, this.f7450h, context, this);
        }

        private void a(MaxAd maxAd) {
            Context contextP = (Context) this.f7444b.get();
            if (contextP == null) {
                contextP = com.applovin.impl.sdk.l.p();
            }
            Context context = contextP;
            this.j = SystemClock.elapsedRealtime();
            this.f7452k = System.currentTimeMillis();
            this.f7450h.put("art", com.applovin.impl.i.SEQUENTIAL_OR_PRECACHE.b());
            this.f7445c.a(maxAd.getAdUnitId(), maxAd.getFormat(), this.f7448f, this.f7449g, this.f7450h, context, this);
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
            this.f7445c.d(str);
            long jElapsedRealtime = SystemClock.elapsedRealtime() - this.j;
            MaxAdWaterfallInfoImpl maxAdWaterfallInfoImpl = (MaxAdWaterfallInfoImpl) maxError.getWaterfall();
            if (maxAdWaterfallInfoImpl != null) {
                maxError2 = maxError;
                this.f7443a.Z().processWaterfallInfoPostback(maxAdWaterfallInfoImpl, maxError2, this.f7452k, jElapsedRealtime);
            } else {
                maxError2 = maxError;
            }
            boolean z10 = maxError2.getCode() == -5603 && q7.c(this.f7443a) && ((Boolean) this.f7443a.a(z4.E6)).booleanValue();
            if (this.f7443a.a(t3.f8649u8, this.f7447e) && this.f7446d.f7455c < this.f7451i && !z10) {
                c.e(this.f7446d);
                final int iPow = (int) Math.pow(2.0d, this.f7446d.f7455c);
                AppLovinSdkUtils.runOnUiThreadDelayed(new Runnable() { // from class: com.applovin.impl.mediation.t
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f7604a.a(iPow, str);
                    }
                }, TimeUnit.SECONDS.toMillis(iPow));
                return;
            }
            this.f7446d.f7455c = 0;
            this.f7446d.f7454b.set(false);
            if (this.f7446d.f7456d != null) {
                MaxErrorImpl maxErrorImpl = (MaxErrorImpl) maxError2;
                maxErrorImpl.setLoadTag(this.f7446d.f7453a);
                maxErrorImpl.setRequestLatencyMillis(jElapsedRealtime);
                v2.a(this.f7446d.f7456d, str, maxError2);
                this.f7446d.f7456d = null;
            }
        }

        @Override // com.applovin.mediation.MaxAdListener
        public void onAdLoaded(MaxAd maxAd) {
            int sizeSafely;
            a3 a3Var = (a3) maxAd;
            a3Var.i(this.f7446d.f7453a);
            a3Var.a(SystemClock.elapsedRealtime() - this.j);
            MaxAdWaterfallInfoImpl maxAdWaterfallInfoImpl = (MaxAdWaterfallInfoImpl) a3Var.getWaterfall();
            if (maxAdWaterfallInfoImpl != null) {
                this.f7443a.Z().processWaterfallInfoPostback(maxAdWaterfallInfoImpl, null, this.f7452k, a3Var.getRequestLatencyMillis());
            }
            this.f7445c.a(maxAd.getAdUnitId());
            this.f7446d.f7455c = 0;
            if (this.f7446d.f7456d == null) {
                this.f7445c.a(a3Var);
                this.f7446d.f7454b.set(false);
                int iO = a3Var.O();
                synchronized (this.f7445c.f7432e) {
                    sizeSafely = CollectionUtils.getSizeSafely((Queue) this.f7445c.f7431d.get(maxAd.getAdUnitId()));
                }
                if (sizeSafely < iO) {
                    int i10 = sizeSafely + 1;
                    this.f7443a.Q();
                    if (com.applovin.impl.sdk.p.a()) {
                        this.f7443a.Q().a("MediationAdLoadManagerV2", androidx.appcompat.widget.p.a(i10, "Preloading waterfall ", iO, " of "));
                    }
                    a(maxAd);
                    return;
                }
                return;
            }
            a3Var.B().c().a(this.f7446d.f7456d);
            com.applovin.impl.mediation.ads.a.InterfaceC0070a unused = this.f7446d.f7456d;
            this.f7445c.f7433f.put(maxAd.getAdUnitId(), a3Var);
            if (a3Var.R().endsWith("load")) {
                com.applovin.impl.mediation.ads.a.InterfaceC0070a unused2 = this.f7446d.f7456d;
            }
            this.f7446d.f7456d = null;
            if ((!this.f7443a.c(t3.f8643o8).contains(maxAd.getAdUnitId()) && !this.f7443a.a(t3.f8642n8, maxAd.getFormat())) || this.f7443a.u0().c() || this.f7443a.u0().d()) {
                this.f7446d.f7454b.set(false);
                return;
            }
            int iO2 = a3Var.O();
            this.f7443a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                this.f7443a.Q().a("MediationAdLoadManagerV2", "Preloading waterfall 1 of " + iO2);
            }
            a(maxAd);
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
        private final String f7453a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final AtomicBoolean f7454b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private int f7455c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private volatile com.applovin.impl.mediation.ads.a.InterfaceC0070a f7456d;

        private c(String str) {
            this.f7454b = new AtomicBoolean();
            this.f7453a = str;
        }

        public /* synthetic */ c(String str, a aVar) {
            this(str);
        }

        public static /* synthetic */ int e(c cVar) {
            int i10 = cVar.f7455c;
            cVar.f7455c = i10 + 1;
            return i10;
        }
    }

    public e(com.applovin.impl.sdk.l lVar) {
        this.f7428a = lVar;
    }

    private int a(Map map, u3.a aVar) {
        Long l10;
        if (map == null || (l10 = (Long) map.get(aVar.b())) == null) {
            return -1;
        }
        return l10.intValue();
    }

    private com.applovin.impl.h a(String str, MaxAdFormat maxAdFormat) {
        if (!((Boolean) this.f7428a.a(z4.R4)).booleanValue()) {
            return new com.applovin.impl.h(-1, -1, -1, -1);
        }
        w3 w3VarA0 = this.f7428a.a0();
        u3 u3Var = u3.f8691e;
        Map mapA = w3VarA0.a(u3Var, v3.a(str));
        u3.a aVar = u3.a.SESSION;
        int iA = a(mapA, aVar);
        u3.a aVar2 = u3.a.INSTALL;
        int iA2 = a(mapA, aVar2);
        Map mapA2 = this.f7428a.a0().a(u3Var, v3.a(maxAdFormat));
        return new com.applovin.impl.h(iA, iA2, a(mapA2, aVar), a(mapA2, aVar2));
    }

    private c a(String str, String str2) {
        c cVar;
        synchronized (this.f7430c) {
            try {
                String strB = b(str, str2);
                cVar = (c) this.f7429b.get(strB);
                if (cVar == null) {
                    cVar = new c(str2, null);
                    this.f7429b.put(strB, cVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return cVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(a3 a3Var) {
        synchronized (this.f7432e) {
            try {
                Queue arrayDeque = (Queue) this.f7431d.get(a3Var.getAdUnitId());
                if (arrayDeque == null) {
                    arrayDeque = new ArrayDeque();
                    this.f7431d.put(a3Var.getAdUnitId(), arrayDeque);
                }
                arrayDeque.add(a3Var);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(String str) {
        synchronized (this.f7435h) {
            try {
                this.f7428a.Q();
                if (com.applovin.impl.sdk.p.a()) {
                    this.f7428a.Q().a("MediationAdLoadManagerV2", "Clearing ad load failures count for ad unit ID: " + str);
                }
                this.f7434g.remove(str);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(String str, MaxAdFormat maxAdFormat, Map map, Map map2, Map map3, Context context, com.applovin.impl.mediation.ads.a.InterfaceC0070a interfaceC0070a) {
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        c3 c3Var = new c3(str, maxAdFormat, map, map2, map3, a(str, maxAdFormat));
        this.f7428a.s0().a((k5) new r5(c3Var, context, this.f7428a, new a(jElapsedRealtime, map3, str, c3Var, context, interfaceC0070a)), f6.b.MEDIATION);
    }

    private String b(String str, String str2) {
        StringBuilder sbD = androidx.appcompat.app.q.d(str);
        sbD.append(str2 != null ? aw.ky.concat(str2) : "");
        return sbD.toString();
    }

    private a3 f(String str) {
        synchronized (this.f7432e) {
            try {
                Queue queue = (Queue) this.f7431d.get(str);
                if (CollectionUtils.isEmpty(queue)) {
                    return null;
                }
                return (a3) queue.poll();
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void a(String str, String str2, MaxAdFormat maxAdFormat, com.applovin.impl.i iVar, Map map, Map map2, Context context, com.applovin.impl.mediation.ads.a.InterfaceC0070a interfaceC0070a) {
        a3 a3VarF = (this.f7428a.u0().d() || q7.h(com.applovin.impl.sdk.l.p())) ? null : f(str);
        if (a3VarF != null) {
            a3VarF.i(str2);
            a3VarF.B().c().a(interfaceC0070a);
            this.f7433f.put(str, a3VarF);
            if (a3VarF.R().endsWith("load")) {
            }
        }
        c cVarA = a(str, str2);
        if (cVarA.f7454b.compareAndSet(false, true)) {
            if (a3VarF == null) {
                cVarA.f7456d = interfaceC0070a;
            }
            Map mapSynchronizedMap = DesugarCollections.synchronizedMap(new HashMap());
            mapSynchronizedMap.put("art", iVar.b());
            if (StringUtils.isValidString(str2)) {
                mapSynchronizedMap.put("alt", str2);
            }
            a(str, maxAdFormat, map, map2, mapSynchronizedMap, context, new b(map, map2, mapSynchronizedMap, cVarA, maxAdFormat, SystemClock.elapsedRealtime(), System.currentTimeMillis(), this, this.f7428a, context, null));
            return;
        }
        if (cVarA.f7456d != null && cVarA.f7456d != interfaceC0070a) {
            com.applovin.impl.sdk.p.j("MediationAdLoadManagerV2", "Attempting to load ad for same ad unit id (" + str + ") while another ad load is already in progress!");
        }
        cVarA.f7456d = interfaceC0070a;
    }

    public int b(String str) {
        int iIntValue;
        synchronized (this.f7435h) {
            try {
                Integer num = (Integer) this.f7434g.get(str);
                iIntValue = num != null ? num.intValue() : 0;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return iIntValue;
    }

    public Queue c(String str) {
        ArrayDeque arrayDeque = new ArrayDeque();
        a3 a3Var = (a3) this.f7433f.get(str);
        if (a3Var != null) {
            arrayDeque.add(a3Var);
        }
        synchronized (this.f7430c) {
            try {
                Queue queue = (Queue) this.f7431d.get(str);
                if (queue != null) {
                    arrayDeque.addAll(queue);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return arrayDeque;
    }

    public void c(String str, String str2) {
        synchronized (this.f7430c) {
            this.f7429b.remove(b(str, str2));
        }
    }

    public void d(String str) {
        synchronized (this.f7435h) {
            try {
                this.f7428a.Q();
                if (com.applovin.impl.sdk.p.a()) {
                    this.f7428a.Q().a("MediationAdLoadManagerV2", "Incrementing ad load failures count for ad unit ID: " + str);
                }
                Integer num = (Integer) this.f7434g.get(str);
                if (num == null) {
                    num = 0;
                }
                this.f7434g.put(str, Integer.valueOf(num.intValue() + 1));
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public boolean e(String str) {
        boolean z10;
        synchronized (this.f7432e) {
            z10 = !CollectionUtils.isEmpty((Queue) this.f7431d.get(str));
        }
        return z10;
    }
}
