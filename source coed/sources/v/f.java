package v;

import androidx.lifecycle.s;
import cc.r;
import coil.memory.MemoryCache;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f34875a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final w.b<K, V> f34876b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final s f34877c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f34878d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f34879e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f34880f;

    public f(int i10) {
        this.f34875a = i10;
        if (i10 <= 0) {
            jd.a.h("maxSize <= 0");
            throw null;
        }
        this.f34876b = new w.b();
        this.f34877c = new s();
    }

    public void a(Object obj, Object obj2, Object obj3) {
    }

    /* JADX WARN: Type inference failed for: r3v2, types: [V, java.lang.Object] */
    public final V b(K k10) {
        synchronized (this.f34877c) {
            ?? r10 = this.f34876b.f36038a.get(k10);
            if (r10 != 0) {
                this.f34879e++;
                return r10;
            }
            this.f34880f++;
            return null;
        }
    }

    /* JADX WARN: Type inference incomplete: some casts might be missing */
    public final V c(K k10, V v3) {
        V vPut;
        synchronized (this.f34877c) {
            try {
                this.f34878d += e(k10, v3);
                vPut = this.f34876b.f36038a.put(k10, v3);
                if (vPut != 0) {
                    this.f34878d -= e(k10, vPut);
                }
                r rVar = r.f5602a;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        if (vPut != 0) {
            a(k10, vPut, v3);
        }
        g(this.f34875a);
        return vPut;
    }

    public final void d(MemoryCache.Key key) {
        Object objRemove;
        synchronized (this.f34877c) {
            try {
                objRemove = this.f34876b.f36038a.remove(key);
                if (objRemove != null) {
                    this.f34878d -= e(key, objRemove);
                }
                r rVar = r.f5602a;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        if (objRemove != null) {
            a(key, objRemove, null);
        }
    }

    public final int e(K k10, V v3) {
        int iF = f(k10, v3);
        if (iF >= 0) {
            return iF;
        }
        throw new IllegalStateException("Negative size: " + k10 + '=' + v3);
    }

    public int f(K k10, V v3) {
        return 1;
    }

    public final void g(int i10) {
        Object key;
        Object value;
        while (true) {
            synchronized (this.f34877c) {
                try {
                    if (this.f34878d < 0 || (this.f34876b.f36038a.isEmpty() && this.f34878d != 0)) {
                        break;
                    }
                    if (this.f34878d > i10 && !this.f34876b.f36038a.isEmpty()) {
                        Map.Entry entry = (Map.Entry) dc.s.d0(this.f34876b.f36038a.entrySet());
                        if (entry == null) {
                            return;
                        }
                        key = entry.getKey();
                        value = entry.getValue();
                        this.f34876b.f36038a.remove(key);
                        this.f34878d -= e(key, value);
                    }
                    return;
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            a(key, value, null);
        }
        throw new IllegalStateException("LruCache.sizeOf() is reporting inconsistent results!");
    }

    public final String toString() {
        String str;
        synchronized (this.f34877c) {
            try {
                int i10 = this.f34879e;
                int i11 = this.f34880f + i10;
                str = "LruCache[maxSize=" + this.f34875a + ",hits=" + this.f34879e + ",misses=" + this.f34880f + ",hitRate=" + (i11 != 0 ? (i10 * 100) / i11 : 0) + "%]";
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return str;
    }
}
