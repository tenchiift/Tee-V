package ec;

import ag.h0;
import java.io.Serializable;
import java.util.Arrays;
import java.util.Collection;
import java.util.ConcurrentModificationException;
import java.util.Iterator;
import java.util.Map;
import java.util.NoSuchElementException;
import java.util.Set;
import kotlin.jvm.internal.l;

/* JADX INFO: loaded from: classes3.dex */
public final class c<K, V> implements Map<K, V>, Serializable, qc.d {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final c f22496n;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public K[] f22497a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public V[] f22498b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int[] f22499c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int[] f22500d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22501e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f22502f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f22503g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f22504h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f22505i;
    public ec.e<K> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public ec.f<V> f22506k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public ec.d<K, V> f22507l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f22508m;

    public static final class a {
    }

    public static final class b<K, V> extends d<K, V> implements Iterator<Map.Entry<K, V>>, qc.a {
        @Override // java.util.Iterator
        public final Object next() {
            a();
            int i10 = this.f22513b;
            c<K, V> cVar = this.f22512a;
            if (i10 >= cVar.f22502f) {
                throw new NoSuchElementException();
            }
            this.f22513b = i10 + 1;
            this.f22514c = i10;
            C0220c c0220c = new C0220c(cVar, i10);
            b();
            return c0220c;
        }
    }

    /* JADX INFO: renamed from: ec.c$c, reason: collision with other inner class name */
    public static final class C0220c<K, V> implements Map.Entry<K, V>, qc.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final c<K, V> f22509a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f22510b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f22511c;

        public C0220c(c<K, V> cVar, int i10) {
            this.f22509a = cVar;
            this.f22510b = i10;
            this.f22511c = cVar.f22504h;
        }

        public final void a() {
            if (this.f22509a.f22504h != this.f22511c) {
                throw new ConcurrentModificationException("The backing map has been modified after this entry was obtained.");
            }
        }

        @Override // java.util.Map.Entry
        public final boolean equals(Object obj) {
            if (!(obj instanceof Map.Entry)) {
                return false;
            }
            Map.Entry entry = (Map.Entry) obj;
            return l.a(entry.getKey(), getKey()) && l.a(entry.getValue(), getValue());
        }

        @Override // java.util.Map.Entry
        public final K getKey() {
            a();
            return this.f22509a.f22497a[this.f22510b];
        }

        @Override // java.util.Map.Entry
        public final V getValue() {
            a();
            return this.f22509a.f22498b[this.f22510b];
        }

        @Override // java.util.Map.Entry
        public final int hashCode() {
            K key = getKey();
            int iHashCode = key != null ? key.hashCode() : 0;
            V value = getValue();
            return iHashCode ^ (value != null ? value.hashCode() : 0);
        }

        @Override // java.util.Map.Entry
        public final V setValue(V v3) {
            a();
            c<K, V> cVar = this.f22509a;
            cVar.p();
            V[] vArr = cVar.f22498b;
            if (vArr == null) {
                int length = cVar.f22497a.length;
                if (length < 0) {
                    throw new IllegalArgumentException("capacity must be non-negative.");
                }
                vArr = (V[]) new Object[length];
                cVar.f22498b = vArr;
            }
            int i10 = this.f22510b;
            V v8 = vArr[i10];
            vArr[i10] = v3;
            return v8;
        }

        public final String toString() {
            StringBuilder sb2 = new StringBuilder();
            sb2.append(getKey());
            sb2.append('=');
            sb2.append(getValue());
            return sb2.toString();
        }
    }

    public static class d<K, V> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final c<K, V> f22512a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f22513b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f22514c = -1;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f22515d;

        public d(c<K, V> cVar) {
            this.f22512a = cVar;
            this.f22515d = cVar.f22504h;
            b();
        }

        public final void a() {
            if (this.f22512a.f22504h != this.f22515d) {
                throw new ConcurrentModificationException();
            }
        }

        public final void b() {
            while (true) {
                int i10 = this.f22513b;
                c<K, V> cVar = this.f22512a;
                if (i10 >= cVar.f22502f || cVar.f22499c[i10] >= 0) {
                    return;
                } else {
                    this.f22513b = i10 + 1;
                }
            }
        }

        public final boolean hasNext() {
            return this.f22513b < this.f22512a.f22502f;
        }

        public final void remove() {
            a();
            if (this.f22514c == -1) {
                throw new IllegalStateException("Call next() before removing element from the iterator.");
            }
            c<K, V> cVar = this.f22512a;
            cVar.p();
            cVar.w(this.f22514c);
            this.f22514c = -1;
            this.f22515d = cVar.f22504h;
        }
    }

    public static final class e<K, V> extends d<K, V> implements Iterator<K>, qc.a {
        @Override // java.util.Iterator
        public final K next() {
            a();
            int i10 = this.f22513b;
            c<K, V> cVar = this.f22512a;
            if (i10 >= cVar.f22502f) {
                throw new NoSuchElementException();
            }
            this.f22513b = i10 + 1;
            this.f22514c = i10;
            K k10 = cVar.f22497a[i10];
            b();
            return k10;
        }
    }

    public static final class f<K, V> extends d<K, V> implements Iterator<V>, qc.a {
        @Override // java.util.Iterator
        public final V next() {
            a();
            int i10 = this.f22513b;
            c<K, V> cVar = this.f22512a;
            if (i10 >= cVar.f22502f) {
                throw new NoSuchElementException();
            }
            this.f22513b = i10 + 1;
            this.f22514c = i10;
            V v3 = cVar.f22498b[i10];
            b();
            return v3;
        }
    }

    static {
        c cVar = new c(0);
        cVar.f22508m = true;
        f22496n = cVar;
    }

    public c() {
        this(8);
    }

    public c(int i10) {
        if (i10 < 0) {
            throw new IllegalArgumentException("capacity must be non-negative.");
        }
        K[] kArr = (K[]) new Object[i10];
        int[] iArr = new int[i10];
        int iHighestOneBit = Integer.highestOneBit((i10 < 1 ? 1 : i10) * 3);
        this.f22497a = kArr;
        this.f22498b = null;
        this.f22499c = iArr;
        this.f22500d = new int[iHighestOneBit];
        this.f22501e = 2;
        this.f22502f = 0;
        this.f22503g = Integer.numberOfLeadingZeros(iHighestOneBit) + 1;
    }

    public final int a(K k10) {
        p();
        while (true) {
            int iT = t(k10);
            int i10 = this.f22501e * 2;
            int length = this.f22500d.length / 2;
            if (i10 > length) {
                i10 = length;
            }
            int i11 = 0;
            while (true) {
                int[] iArr = this.f22500d;
                int i12 = iArr[iT];
                if (i12 <= 0) {
                    int i13 = this.f22502f;
                    K[] kArr = this.f22497a;
                    if (i13 >= kArr.length) {
                        r(1);
                        break;
                    }
                    int i14 = i13 + 1;
                    this.f22502f = i14;
                    kArr[i13] = k10;
                    this.f22499c[i13] = iT;
                    iArr[iT] = i14;
                    this.f22505i++;
                    this.f22504h++;
                    if (i11 > this.f22501e) {
                        this.f22501e = i11;
                    }
                    return i13;
                }
                if (l.a(this.f22497a[i12 - 1], k10)) {
                    return -i12;
                }
                i11++;
                if (i11 > i10) {
                    v(this.f22500d.length * 2);
                    break;
                }
                iT = iT == 0 ? this.f22500d.length - 1 : iT - 1;
            }
        }
    }

    @Override // java.util.Map
    public final void clear() {
        p();
        int i10 = this.f22502f - 1;
        if (i10 >= 0) {
            int i11 = 0;
            while (true) {
                int[] iArr = this.f22499c;
                int i12 = iArr[i11];
                if (i12 >= 0) {
                    this.f22500d[i12] = 0;
                    iArr[i11] = -1;
                }
                if (i11 == i10) {
                    break;
                } else {
                    i11++;
                }
            }
        }
        h0.y(this.f22497a, 0, this.f22502f);
        V[] vArr = this.f22498b;
        if (vArr != null) {
            h0.y(vArr, 0, this.f22502f);
        }
        this.f22505i = 0;
        this.f22502f = 0;
        this.f22504h++;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.util.Map
    public final boolean containsKey(Object obj) {
        return s(obj) >= 0;
    }

    @Override // java.util.Map
    public final boolean containsValue(Object obj) {
        int i10;
        int i11 = this.f22502f;
        while (true) {
            i10 = -1;
            i11--;
            if (i11 >= 0) {
                if (this.f22499c[i11] >= 0 && l.a(this.f22498b[i11], obj)) {
                    i10 = i11;
                    break;
                }
            } else {
                break;
            }
        }
        return i10 >= 0;
    }

    @Override // java.util.Map
    public final Set<Map.Entry<K, V>> entrySet() {
        ec.d<K, V> dVar = this.f22507l;
        if (dVar != null) {
            return dVar;
        }
        ec.d<K, V> dVar2 = new ec.d(this);
        this.f22507l = dVar2;
        return dVar2;
    }

    @Override // java.util.Map
    public final boolean equals(Object obj) {
        boolean z10;
        if (obj != this) {
            if (obj instanceof Map) {
                Map map = (Map) obj;
                if (this.f22505i == map.size()) {
                    Iterator<Map.Entry<K, V>> it = map.entrySet().iterator();
                    while (true) {
                        if (!it.hasNext()) {
                            z10 = true;
                            break;
                        }
                        Map.Entry<K, V> next = it.next();
                        if (next != null) {
                            try {
                                Map.Entry<K, V> entry = next;
                                int iS = s(entry.getKey());
                                if (!(iS < 0 ? false : l.a(this.f22498b[iS], entry.getValue()))) {
                                }
                            } catch (ClassCastException unused) {
                            }
                        }
                        z10 = false;
                        break;
                    }
                    if (z10) {
                    }
                }
            }
            return false;
        }
        return true;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.util.Map
    public final V get(Object obj) {
        int iS = s(obj);
        if (iS < 0) {
            return null;
        }
        return this.f22498b[iS];
    }

    @Override // java.util.Map
    public final int hashCode() {
        b bVar = new b(this);
        int i10 = 0;
        while (bVar.hasNext()) {
            int i11 = bVar.f22513b;
            c<K, V> cVar = bVar.f22512a;
            if (i11 >= cVar.f22502f) {
                throw new NoSuchElementException();
            }
            bVar.f22513b = i11 + 1;
            bVar.f22514c = i11;
            K k10 = cVar.f22497a[i11];
            int iHashCode = k10 != null ? k10.hashCode() : 0;
            V v3 = cVar.f22498b[bVar.f22514c];
            int iHashCode2 = v3 != null ? v3.hashCode() : 0;
            bVar.b();
            i10 += iHashCode ^ iHashCode2;
        }
        return i10;
    }

    @Override // java.util.Map
    public final boolean isEmpty() {
        return this.f22505i == 0;
    }

    public final c k() {
        p();
        this.f22508m = true;
        return this.f22505i > 0 ? this : f22496n;
    }

    @Override // java.util.Map
    public final Set<K> keySet() {
        ec.e<K> eVar = this.j;
        if (eVar != null) {
            return eVar;
        }
        ec.e<K> eVar2 = new ec.e(this);
        this.j = eVar2;
        return eVar2;
    }

    public final void p() {
        if (this.f22508m) {
            throw new UnsupportedOperationException();
        }
    }

    @Override // java.util.Map
    public final V put(K k10, V v3) {
        p();
        int iA = a(k10);
        V[] vArr = this.f22498b;
        if (vArr == null) {
            int length = this.f22497a.length;
            if (length < 0) {
                throw new IllegalArgumentException("capacity must be non-negative.");
            }
            vArr = (V[]) new Object[length];
            this.f22498b = vArr;
        }
        if (iA >= 0) {
            vArr[iA] = v3;
            return null;
        }
        int i10 = (-iA) - 1;
        V v8 = vArr[i10];
        vArr[i10] = v3;
        return v8;
    }

    @Override // java.util.Map
    public final void putAll(Map<? extends K, ? extends V> map) {
        p();
        Set<Map.Entry<? extends K, ? extends V>> setEntrySet = map.entrySet();
        if (setEntrySet.isEmpty()) {
            return;
        }
        r(setEntrySet.size());
        for (Map.Entry<? extends K, ? extends V> entry : setEntrySet) {
            int iA = a(entry.getKey());
            V[] vArr = this.f22498b;
            if (vArr == null) {
                int length = this.f22497a.length;
                if (length < 0) {
                    throw new IllegalArgumentException("capacity must be non-negative.");
                }
                vArr = (V[]) new Object[length];
                this.f22498b = vArr;
            }
            if (iA >= 0) {
                vArr[iA] = entry.getValue();
            } else {
                int i10 = (-iA) - 1;
                if (!l.a(entry.getValue(), vArr[i10])) {
                    vArr[i10] = entry.getValue();
                }
            }
        }
    }

    public final void q(boolean z10) {
        int i10;
        V[] vArr = this.f22498b;
        int i11 = 0;
        int i12 = 0;
        while (true) {
            i10 = this.f22502f;
            if (i11 >= i10) {
                break;
            }
            int[] iArr = this.f22499c;
            int i13 = iArr[i11];
            if (i13 >= 0) {
                K[] kArr = this.f22497a;
                kArr[i12] = kArr[i11];
                if (vArr != null) {
                    vArr[i12] = vArr[i11];
                }
                if (z10) {
                    iArr[i12] = i13;
                    this.f22500d[i13] = i12 + 1;
                }
                i12++;
            }
            i11++;
        }
        h0.y(this.f22497a, i12, i10);
        if (vArr != null) {
            h0.y(vArr, i12, this.f22502f);
        }
        this.f22502f = i12;
    }

    public final void r(int i10) {
        K[] kArr = this.f22497a;
        int length = kArr.length;
        int i11 = this.f22502f;
        int i12 = length - i11;
        int i13 = i11 - this.f22505i;
        if (i12 < i10 && i12 + i13 >= i10 && i13 >= kArr.length / 4) {
            q(true);
            return;
        }
        int i14 = i11 + i10;
        if (i14 < 0) {
            throw new OutOfMemoryError();
        }
        if (i14 > kArr.length) {
            dc.d.a aVar = dc.d.Companion;
            int length2 = kArr.length;
            aVar.getClass();
            int iD = dc.d.a.d(length2, i14);
            this.f22497a = (K[]) Arrays.copyOf(this.f22497a, iD);
            V[] vArr = this.f22498b;
            this.f22498b = vArr != null ? (V[]) Arrays.copyOf(vArr, iD) : null;
            this.f22499c = Arrays.copyOf(this.f22499c, iD);
            int iHighestOneBit = Integer.highestOneBit((iD >= 1 ? iD : 1) * 3);
            if (iHighestOneBit > this.f22500d.length) {
                v(iHighestOneBit);
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.util.Map
    public final V remove(Object obj) {
        p();
        int iS = s(obj);
        if (iS < 0) {
            return null;
        }
        V v3 = this.f22498b[iS];
        w(iS);
        return v3;
    }

    public final int s(K k10) {
        int iT = t(k10);
        int i10 = this.f22501e;
        while (true) {
            int i11 = this.f22500d[iT];
            if (i11 == 0) {
                return -1;
            }
            if (i11 > 0) {
                int i12 = i11 - 1;
                if (l.a(this.f22497a[i12], k10)) {
                    return i12;
                }
            }
            i10--;
            if (i10 < 0) {
                return -1;
            }
            iT = iT == 0 ? this.f22500d.length - 1 : iT - 1;
        }
    }

    @Override // java.util.Map
    public final int size() {
        return this.f22505i;
    }

    public final int t(K k10) {
        return ((k10 != null ? k10.hashCode() : 0) * (-1640531527)) >>> this.f22503g;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder((this.f22505i * 3) + 2);
        sb2.append("{");
        b bVar = new b(this);
        int i10 = 0;
        while (bVar.hasNext()) {
            if (i10 > 0) {
                sb2.append(", ");
            }
            int i11 = bVar.f22513b;
            c<K, V> cVar = bVar.f22512a;
            if (i11 >= cVar.f22502f) {
                throw new NoSuchElementException();
            }
            bVar.f22513b = i11 + 1;
            bVar.f22514c = i11;
            K k10 = cVar.f22497a[i11];
            if (k10 == cVar) {
                sb2.append("(this Map)");
            } else {
                sb2.append(k10);
            }
            sb2.append('=');
            V v3 = cVar.f22498b[bVar.f22514c];
            if (v3 == cVar) {
                sb2.append("(this Map)");
            } else {
                sb2.append(v3);
            }
            bVar.b();
            i10++;
        }
        sb2.append("}");
        return sb2.toString();
    }

    public final void v(int i10) {
        int[] iArr;
        this.f22504h++;
        int i11 = 0;
        if (this.f22502f > this.f22505i) {
            q(false);
        }
        this.f22500d = new int[i10];
        this.f22503g = Integer.numberOfLeadingZeros(i10) + 1;
        while (i11 < this.f22502f) {
            int i12 = i11 + 1;
            int iT = t(this.f22497a[i11]);
            int i13 = this.f22501e;
            while (true) {
                iArr = this.f22500d;
                if (iArr[iT] == 0) {
                    break;
                }
                i13--;
                if (i13 < 0) {
                    throw new IllegalStateException("This cannot happen with fixed magic multiplier and grow-only hash array. Have object hashCodes changed?");
                }
                iT = iT == 0 ? iArr.length - 1 : iT - 1;
            }
            iArr[iT] = i12;
            this.f22499c[i11] = iT;
            i11 = i12;
        }
    }

    @Override // java.util.Map
    public final Collection<V> values() {
        ec.f<V> fVar = this.f22506k;
        if (fVar != null) {
            return fVar;
        }
        ec.f<V> fVar2 = new ec.f(this);
        this.f22506k = fVar2;
        return fVar2;
    }

    public final void w(int i10) {
        this.f22497a[i10] = null;
        V[] vArr = this.f22498b;
        if (vArr != null) {
            vArr[i10] = null;
        }
        int length = this.f22499c[i10];
        int i11 = this.f22501e * 2;
        int length2 = this.f22500d.length / 2;
        if (i11 > length2) {
            i11 = length2;
        }
        int i12 = i11;
        int i13 = 0;
        int i14 = length;
        do {
            length = length == 0 ? this.f22500d.length - 1 : length - 1;
            i13++;
            if (i13 > this.f22501e) {
                this.f22500d[i14] = 0;
            } else {
                int[] iArr = this.f22500d;
                int i15 = iArr[length];
                if (i15 == 0) {
                    iArr[i14] = 0;
                } else {
                    if (i15 < 0) {
                        iArr[i14] = -1;
                    } else {
                        int i16 = i15 - 1;
                        int iT = t(this.f22497a[i16]) - length;
                        int[] iArr2 = this.f22500d;
                        if ((iT & (iArr2.length - 1)) >= i13) {
                            iArr2[i14] = i15;
                            this.f22499c[i16] = i14;
                        }
                        i12--;
                    }
                    i14 = length;
                    i13 = 0;
                    i12--;
                }
            }
            this.f22499c[i10] = -1;
            this.f22505i--;
            this.f22504h++;
        } while (i12 >= 0);
        this.f22500d[i14] = -1;
        this.f22499c[i10] = -1;
        this.f22505i--;
        this.f22504h++;
    }
}
