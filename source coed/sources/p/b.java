package p;

import com.huawei.hms.framework.common.ContainerUtils;
import java.util.Iterator;
import java.util.Map;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public class b<K, V> implements Iterable<Map.Entry<K, V>> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public c<K, V> f30743a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public c<K, V> f30744b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final WeakHashMap<f<K, V>, Boolean> f30745c = new WeakHashMap<>();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f30746d = 0;

    public static class a<K, V> extends e<K, V> {
        @Override // p.b.e
        public final c<K, V> b(c<K, V> cVar) {
            return cVar.f30750d;
        }

        @Override // p.b.e
        public final c<K, V> c(c<K, V> cVar) {
            return cVar.f30749c;
        }
    }

    /* JADX INFO: renamed from: p.b$b, reason: collision with other inner class name */
    public static class C0300b<K, V> extends e<K, V> {
        @Override // p.b.e
        public final c<K, V> b(c<K, V> cVar) {
            return cVar.f30749c;
        }

        @Override // p.b.e
        public final c<K, V> c(c<K, V> cVar) {
            return cVar.f30750d;
        }
    }

    public static class c<K, V> implements Map.Entry<K, V> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final K f30747a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final V f30748b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public c<K, V> f30749c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public c<K, V> f30750d;

        public c(K k10, V v3) {
            this.f30747a = k10;
            this.f30748b = v3;
        }

        @Override // java.util.Map.Entry
        public final boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            if (!(obj instanceof c)) {
                return false;
            }
            c cVar = (c) obj;
            return this.f30747a.equals(cVar.f30747a) && this.f30748b.equals(cVar.f30748b);
        }

        @Override // java.util.Map.Entry
        public final K getKey() {
            return this.f30747a;
        }

        @Override // java.util.Map.Entry
        public final V getValue() {
            return this.f30748b;
        }

        @Override // java.util.Map.Entry
        public final int hashCode() {
            return this.f30747a.hashCode() ^ this.f30748b.hashCode();
        }

        @Override // java.util.Map.Entry
        public final V setValue(V v3) {
            throw new UnsupportedOperationException("An entry modification is not supported");
        }

        public final String toString() {
            return this.f30747a + ContainerUtils.KEY_VALUE_DELIMITER + this.f30748b;
        }
    }

    public class d extends f<K, V> implements Iterator<Map.Entry<K, V>> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public c<K, V> f30751a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f30752b = true;

        public d() {
        }

        @Override // p.b.f
        public final void a(c<K, V> cVar) {
            c<K, V> cVar2 = this.f30751a;
            if (cVar == cVar2) {
                c<K, V> cVar3 = cVar2.f30750d;
                this.f30751a = cVar3;
                this.f30752b = cVar3 == null;
            }
        }

        @Override // java.util.Iterator
        public final boolean hasNext() {
            if (this.f30752b) {
                return b.this.f30743a != null;
            }
            c<K, V> cVar = this.f30751a;
            return (cVar == null || cVar.f30749c == null) ? false : true;
        }

        @Override // java.util.Iterator
        public final Object next() {
            if (this.f30752b) {
                this.f30752b = false;
                this.f30751a = b.this.f30743a;
            } else {
                c<K, V> cVar = this.f30751a;
                this.f30751a = cVar != null ? cVar.f30749c : null;
            }
            return this.f30751a;
        }
    }

    public static abstract class e<K, V> extends f<K, V> implements Iterator<Map.Entry<K, V>> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public c<K, V> f30754a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public c<K, V> f30755b;

        public e(c<K, V> cVar, c<K, V> cVar2) {
            this.f30754a = cVar2;
            this.f30755b = cVar;
        }

        @Override // p.b.f
        public final void a(c<K, V> cVar) {
            c<K, V> cVarC = null;
            if (this.f30754a == cVar && cVar == this.f30755b) {
                this.f30755b = null;
                this.f30754a = null;
            }
            c<K, V> cVar2 = this.f30754a;
            if (cVar2 == cVar) {
                this.f30754a = b(cVar2);
            }
            c<K, V> cVar3 = this.f30755b;
            if (cVar3 == cVar) {
                c<K, V> cVar4 = this.f30754a;
                if (cVar3 != cVar4 && cVar4 != null) {
                    cVarC = c(cVar3);
                }
                this.f30755b = cVarC;
            }
        }

        public abstract c<K, V> b(c<K, V> cVar);

        public abstract c<K, V> c(c<K, V> cVar);

        @Override // java.util.Iterator
        public final boolean hasNext() {
            return this.f30755b != null;
        }

        @Override // java.util.Iterator
        public final Object next() {
            c<K, V> cVar = this.f30755b;
            c<K, V> cVar2 = this.f30754a;
            this.f30755b = (cVar == cVar2 || cVar2 == null) ? null : c(cVar);
            return cVar;
        }
    }

    public static abstract class f<K, V> {
        public abstract void a(c<K, V> cVar);
    }

    public c<K, V> a(K k10) {
        c<K, V> cVar = this.f30743a;
        while (cVar != null && !cVar.f30747a.equals(k10)) {
            cVar = cVar.f30749c;
        }
        return cVar;
    }

    public V b(K k10) {
        c<K, V> cVarA = a(k10);
        if (cVarA == null) {
            return null;
        }
        this.f30746d--;
        WeakHashMap<f<K, V>, Boolean> weakHashMap = this.f30745c;
        if (!weakHashMap.isEmpty()) {
            Iterator<f<K, V>> it = weakHashMap.keySet().iterator();
            while (it.hasNext()) {
                it.next().a(cVarA);
            }
        }
        c<K, V> cVar = cVarA.f30750d;
        if (cVar != null) {
            cVar.f30749c = cVarA.f30749c;
        } else {
            this.f30743a = cVarA.f30749c;
        }
        c<K, V> cVar2 = cVarA.f30749c;
        if (cVar2 != null) {
            cVar2.f30750d = cVar;
        } else {
            this.f30744b = cVar;
        }
        cVarA.f30749c = null;
        cVarA.f30750d = null;
        return cVarA.f30748b;
    }

    public final boolean equals(Object obj) {
        e eVar;
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof b)) {
            return false;
        }
        b bVar = (b) obj;
        if (this.f30746d != bVar.f30746d) {
            return false;
        }
        Iterator<Map.Entry<K, V>> it = iterator();
        Iterator<Map.Entry<K, V>> it2 = bVar.iterator();
        while (true) {
            eVar = (e) it;
            if (!eVar.hasNext()) {
                break;
            }
            e eVar2 = (e) it2;
            if (!eVar2.hasNext()) {
                break;
            }
            Map.Entry entry = (Map.Entry) eVar.next();
            Object next = eVar2.next();
            if ((entry == null && next != null) || (entry != null && !entry.equals(next))) {
                return false;
            }
        }
        return (eVar.hasNext() || ((e) it2).hasNext()) ? false : true;
    }

    public final int hashCode() {
        Iterator<Map.Entry<K, V>> it = iterator();
        int iHashCode = 0;
        while (true) {
            e eVar = (e) it;
            if (!eVar.hasNext()) {
                return iHashCode;
            }
            iHashCode += ((Map.Entry) eVar.next()).hashCode();
        }
    }

    @Override // java.lang.Iterable
    public final Iterator<Map.Entry<K, V>> iterator() {
        a aVar = new a(this.f30743a, this.f30744b);
        this.f30745c.put(aVar, Boolean.FALSE);
        return aVar;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("[");
        Iterator<Map.Entry<K, V>> it = iterator();
        while (true) {
            e eVar = (e) it;
            if (!eVar.hasNext()) {
                sb2.append("]");
                return sb2.toString();
            }
            sb2.append(((Map.Entry) eVar.next()).toString());
            if (eVar.hasNext()) {
                sb2.append(", ");
            }
        }
    }
}
