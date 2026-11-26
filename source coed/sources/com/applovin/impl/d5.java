package com.applovin.impl;

import android.os.SystemClock;
import com.applovin.mediation.MaxAdFormat;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class d5 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f6453a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Map f6454b = new HashMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Object f6455c = new Object();

    public static /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f6456a;

        static {
            int[] iArr = new int[b.values().length];
            f6456a = iArr;
            try {
                iArr[b.AD_FORMAT.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f6456a[b.AD_UNIT_ID.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f6456a[b.ALL.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    public enum b {
        AD_FORMAT,
        AD_UNIT_ID,
        ALL
    }

    public static class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final e5 f6461a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final long f6462b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final long f6463c;

        private c(e5 e5Var, long j) {
            this.f6461a = e5Var;
            this.f6462b = j;
            this.f6463c = SystemClock.elapsedRealtime();
        }

        public /* synthetic */ c(e5 e5Var, long j, a aVar) {
            this(e5Var, j);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public boolean d() {
            return SystemClock.elapsedRealtime() - this.f6463c > this.f6462b;
        }

        public long a() {
            return this.f6463c;
        }

        public boolean a(Object obj) {
            return obj instanceof c;
        }

        public long b() {
            return this.f6462b;
        }

        public e5 c() {
            return this.f6461a;
        }

        public boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            if (!(obj instanceof c)) {
                return false;
            }
            c cVar = (c) obj;
            if (!cVar.a((Object) this) || b() != cVar.b() || a() != cVar.a()) {
                return false;
            }
            e5 e5VarC = c();
            e5 e5VarC2 = cVar.c();
            return e5VarC != null ? e5VarC.equals(e5VarC2) : e5VarC2 == null;
        }

        public int hashCode() {
            long jB = b();
            long jA = a();
            int i10 = ((((int) (jB ^ (jB >>> 32))) + 59) * 59) + ((int) (jA ^ (jA >>> 32)));
            e5 e5VarC = c();
            return (i10 * 59) + (e5VarC == null ? 43 : e5VarC.hashCode());
        }

        public String toString() {
            StringBuilder sb2 = new StringBuilder("SignalCacheManager.SignalWrapper(signal=");
            sb2.append(c());
            sb2.append(", expirationTimeMillis=");
            sb2.append(b());
            sb2.append(", cacheTimestampMillis=");
            return a0.g.d(sb2, a(), ")");
        }
    }

    public d5(com.applovin.impl.sdk.l lVar) {
        this.f6453a = lVar;
    }

    private String a(f5 f5Var, String str, MaxAdFormat maxAdFormat) {
        String strC = f5Var.c();
        int i10 = a.f6456a[f5Var.t().ordinal()];
        if (i10 != 1) {
            return i10 != 2 ? strC : a9.b.c(strC, "_", str);
        }
        StringBuilder sbF = androidx.appcompat.app.t.f(strC, "_");
        sbF.append(maxAdFormat.getLabel());
        return sbF.toString();
    }

    public void a(e5 e5Var, f5 f5Var, String str, MaxAdFormat maxAdFormat) {
        if (e5Var == null) {
            return;
        }
        long jV = f5Var.v();
        if (jV <= 0) {
            return;
        }
        this.f6453a.Q();
        if (com.applovin.impl.sdk.p.a()) {
            this.f6453a.Q().a("SignalCacheManager", "Caching signal for: " + f5Var);
        }
        String strA = a(f5Var, str, maxAdFormat);
        c cVar = new c(e5Var, jV, null);
        synchronized (this.f6455c) {
            this.f6454b.put(strA, cVar);
        }
    }

    public e5 b(f5 f5Var, String str, MaxAdFormat maxAdFormat) {
        String strA = a(f5Var, str, maxAdFormat);
        synchronized (this.f6455c) {
            try {
                c cVar = (c) this.f6454b.get(strA);
                if (cVar == null) {
                    return null;
                }
                if (cVar.d()) {
                    this.f6454b.remove(strA);
                    return null;
                }
                this.f6453a.Q();
                if (com.applovin.impl.sdk.p.a()) {
                    this.f6453a.Q().a("SignalCacheManager", "Returning cached signal for: " + f5Var);
                }
                return cVar.f6461a;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
