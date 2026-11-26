package q9;

import com.huawei.hms.framework.common.NetworkUtil;
import java.io.Serializable;
import java.util.AbstractCollection;
import java.util.AbstractMap;
import java.util.AbstractSet;
import java.util.Arrays;
import java.util.Collection;
import java.util.ConcurrentModificationException;
import java.util.Iterator;
import java.util.Map;
import java.util.NoSuchElementException;
import java.util.Set;
import org.checkerframework.checker.nullness.compatqual.MonotonicNonNullDecl;
import org.checkerframework.checker.nullness.compatqual.NullableDecl;

/* JADX INFO: loaded from: classes.dex */
public final class l<K, V> extends AbstractMap<K, V> implements Serializable {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final /* synthetic */ int f31522l = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    @MonotonicNonNullDecl
    public transient int[] f31523a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    @MonotonicNonNullDecl
    public transient long[] f31524b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    @MonotonicNonNullDecl
    public transient Object[] f31525c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    @MonotonicNonNullDecl
    public transient Object[] f31526d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public transient float f31527e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public transient int f31528f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public transient int f31529g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public transient int f31530h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    @MonotonicNonNullDecl
    public transient c f31531i;

    @MonotonicNonNullDecl
    public transient a j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    @MonotonicNonNullDecl
    public transient e f31532k;

    public class a extends AbstractSet<Map.Entry<K, V>> {
        public a() {
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public final void clear() {
            l.this.clear();
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public final boolean contains(@NullableDecl Object obj) {
            if (obj instanceof Map.Entry) {
                Map.Entry entry = (Map.Entry) obj;
                Object key = entry.getKey();
                l lVar = l.this;
                int iL = lVar.l(key);
                if (iL != -1 && p9.e.a(lVar.f31526d[iL], entry.getValue())) {
                    return true;
                }
            }
            return false;
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
        public final Iterator<Map.Entry<K, V>> iterator() {
            return new j(l.this);
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public final boolean remove(@NullableDecl Object obj) {
            if (!(obj instanceof Map.Entry)) {
                return false;
            }
            Map.Entry entry = (Map.Entry) obj;
            Object key = entry.getKey();
            l lVar = l.this;
            int iL = lVar.l(key);
            if (iL == -1 || !p9.e.a(lVar.f31526d[iL], entry.getValue())) {
                return false;
            }
            l.a(lVar, iL);
            return true;
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public final int size() {
            return l.this.f31530h;
        }
    }

    public abstract class b<T> implements Iterator<T> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f31534a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f31535b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f31536c;

        public b() {
            this.f31534a = l.this.f31528f;
            this.f31535b = l.this.isEmpty() ? -1 : 0;
            this.f31536c = -1;
        }

        public abstract T a(int i10);

        @Override // java.util.Iterator
        public final boolean hasNext() {
            return this.f31535b >= 0;
        }

        @Override // java.util.Iterator
        public final T next() {
            l lVar = l.this;
            if (lVar.f31528f != this.f31534a) {
                throw new ConcurrentModificationException();
            }
            if (!hasNext()) {
                throw new NoSuchElementException();
            }
            int i10 = this.f31535b;
            this.f31536c = i10;
            T tA = a(i10);
            int i11 = this.f31535b + 1;
            if (i11 >= lVar.f31530h) {
                i11 = -1;
            }
            this.f31535b = i11;
            return tA;
        }

        @Override // java.util.Iterator
        public final void remove() {
            l lVar = l.this;
            int i10 = lVar.f31528f;
            int i11 = this.f31534a;
            if (i10 != i11) {
                throw new ConcurrentModificationException();
            }
            int i12 = this.f31536c;
            if (!(i12 >= 0)) {
                throw new IllegalStateException("no calls to next() since the last call to remove()");
            }
            this.f31534a = i11 + 1;
            l.a(lVar, i12);
            this.f31535b--;
            this.f31536c = -1;
        }
    }

    public class c extends AbstractSet<K> {
        public c() {
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public final void clear() {
            l.this.clear();
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public final boolean contains(Object obj) {
            return l.this.containsKey(obj);
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
        public final Iterator<K> iterator() {
            return new i(l.this);
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public final boolean remove(@NullableDecl Object obj) {
            l lVar = l.this;
            int iL = lVar.l(obj);
            if (iL == -1) {
                return false;
            }
            l.a(lVar, iL);
            return true;
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public final int size() {
            return l.this.f31530h;
        }
    }

    public final class d extends f<K, V> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        @NullableDecl
        public final K f31539a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f31540b;

        public d(int i10) {
            this.f31539a = (K) l.this.f31525c[i10];
            this.f31540b = i10;
        }

        @Override // java.util.Map.Entry
        public final K getKey() {
            return this.f31539a;
        }

        @Override // java.util.Map.Entry
        public final V getValue() {
            k();
            int i10 = this.f31540b;
            if (i10 == -1) {
                return null;
            }
            return (V) l.this.f31526d[i10];
        }

        public final void k() {
            int i10 = this.f31540b;
            K k10 = this.f31539a;
            l lVar = l.this;
            if (i10 == -1 || i10 >= lVar.f31530h || !p9.e.a(k10, lVar.f31525c[i10])) {
                int i11 = l.f31522l;
                this.f31540b = lVar.l(k10);
            }
        }

        @Override // java.util.Map.Entry
        public final V setValue(V v3) {
            k();
            int i10 = this.f31540b;
            l lVar = l.this;
            if (i10 == -1) {
                lVar.put(this.f31539a, v3);
                return null;
            }
            Object[] objArr = lVar.f31526d;
            V v8 = (V) objArr[i10];
            objArr[i10] = v3;
            return v8;
        }
    }

    public class e extends AbstractCollection<V> {
        public e() {
        }

        @Override // java.util.AbstractCollection, java.util.Collection
        public final void clear() {
            l.this.clear();
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable
        public final Iterator<V> iterator() {
            return new k(l.this);
        }

        @Override // java.util.AbstractCollection, java.util.Collection
        public final int size() {
            return l.this.f31530h;
        }
    }

    public static void a(l lVar, int i10) {
        lVar.m((int) (lVar.f31524b[i10] >>> 32), lVar.f31525c[i10]);
    }

    public static <K, V> l<K, V> k() {
        l<K, V> lVar = new l<>();
        int iMax = Math.max(3, 2);
        int iHighestOneBit = Integer.highestOneBit(iMax);
        if (iMax > ((int) (((double) 1.0f) * ((double) iHighestOneBit))) && (iHighestOneBit = iHighestOneBit << 1) <= 0) {
            iHighestOneBit = 1073741824;
        }
        int[] iArr = new int[iHighestOneBit];
        Arrays.fill(iArr, -1);
        lVar.f31523a = iArr;
        lVar.f31527e = 1.0f;
        lVar.f31525c = new Object[3];
        lVar.f31526d = new Object[3];
        long[] jArr = new long[3];
        Arrays.fill(jArr, -1L);
        lVar.f31524b = jArr;
        lVar.f31529g = Math.max(1, (int) (iHighestOneBit * 1.0f));
        return lVar;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final void clear() {
        this.f31528f++;
        Arrays.fill(this.f31525c, 0, this.f31530h, (Object) null);
        Arrays.fill(this.f31526d, 0, this.f31530h, (Object) null);
        Arrays.fill(this.f31523a, -1);
        Arrays.fill(this.f31524b, -1L);
        this.f31530h = 0;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final boolean containsKey(@NullableDecl Object obj) {
        return l(obj) != -1;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final boolean containsValue(@NullableDecl Object obj) {
        for (int i10 = 0; i10 < this.f31530h; i10++) {
            if (p9.e.a(obj, this.f31526d[i10])) {
                return true;
            }
        }
        return false;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final Set<Map.Entry<K, V>> entrySet() {
        a aVar = this.j;
        if (aVar != null) {
            return aVar;
        }
        a aVar2 = new a();
        this.j = aVar2;
        return aVar2;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final V get(@NullableDecl Object obj) {
        int iL = l(obj);
        if (iL == -1) {
            return null;
        }
        return (V) this.f31526d[iL];
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final boolean isEmpty() {
        return this.f31530h == 0;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final Set<K> keySet() {
        c cVar = this.f31531i;
        if (cVar != null) {
            return cVar;
        }
        c cVar2 = new c();
        this.f31531i = cVar2;
        return cVar2;
    }

    public final int l(@NullableDecl Object obj) {
        int iP = a4.c.p(obj == null ? 0 : obj.hashCode());
        int[] iArr = this.f31523a;
        int i10 = iArr[(iArr.length - 1) & iP];
        while (i10 != -1) {
            long j = this.f31524b[i10];
            if (((int) (j >>> 32)) == iP && p9.e.a(obj, this.f31525c[i10])) {
                return i10;
            }
            i10 = (int) j;
        }
        return -1;
    }

    @NullableDecl
    public final Object m(int i10, @NullableDecl Object obj) {
        Object obj2;
        long[] jArr;
        long j;
        int[] iArr = this.f31523a;
        int length = (iArr.length - 1) & i10;
        int i11 = iArr[length];
        if (i11 == -1) {
            return null;
        }
        int i12 = -1;
        while (true) {
            if (((int) (this.f31524b[i11] >>> 32)) == i10 && p9.e.a(obj, this.f31525c[i11])) {
                Object[] objArr = this.f31526d;
                Object obj3 = objArr[i11];
                if (i12 == -1) {
                    this.f31523a[length] = (int) this.f31524b[i11];
                    obj2 = null;
                } else {
                    long[] jArr2 = this.f31524b;
                    obj2 = null;
                    jArr2[i12] = (((long) ((int) jArr2[i11])) & 4294967295L) | (jArr2[i12] & (-4294967296L));
                }
                int i13 = this.f31530h - 1;
                if (i11 < i13) {
                    Object[] objArr2 = this.f31525c;
                    objArr2[i11] = objArr2[i13];
                    objArr[i11] = objArr[i13];
                    objArr2[i13] = obj2;
                    objArr[i13] = obj2;
                    long[] jArr3 = this.f31524b;
                    long j10 = jArr3[i13];
                    jArr3[i11] = j10;
                    jArr3[i13] = -1;
                    int[] iArr2 = this.f31523a;
                    int length2 = ((int) (j10 >>> 32)) & (iArr2.length - 1);
                    int i14 = iArr2[length2];
                    if (i14 == i13) {
                        iArr2[length2] = i11;
                    } else {
                        while (true) {
                            jArr = this.f31524b;
                            j = jArr[i14];
                            int i15 = (int) j;
                            if (i15 == i13) {
                                break;
                            }
                            i14 = i15;
                        }
                        jArr[i14] = (j & (-4294967296L)) | (((long) i11) & 4294967295L);
                    }
                } else {
                    this.f31525c[i11] = obj2;
                    objArr[i11] = obj2;
                    this.f31524b[i11] = -1;
                }
                this.f31530h--;
                this.f31528f++;
                return obj3;
            }
            int i16 = (int) this.f31524b[i11];
            if (i16 == -1) {
                return null;
            }
            i12 = i11;
            i11 = i16;
        }
    }

    @Override // java.util.AbstractMap, java.util.Map
    @NullableDecl
    public final V put(@NullableDecl K k10, @NullableDecl V v3) {
        long j;
        long[] jArr = this.f31524b;
        Object[] objArr = this.f31525c;
        Object[] objArr2 = this.f31526d;
        int iP = a4.c.p(k10 == null ? 0 : k10.hashCode());
        int[] iArr = this.f31523a;
        int length = (iArr.length - 1) & iP;
        int i10 = this.f31530h;
        int i11 = iArr[length];
        if (i11 == -1) {
            iArr[length] = i10;
            j = 4294967295L;
        } else {
            while (true) {
                long j10 = jArr[i11];
                j = 4294967295L;
                if (((int) (j10 >>> 32)) == iP && p9.e.a(k10, objArr[i11])) {
                    V v8 = (V) objArr2[i11];
                    objArr2[i11] = v3;
                    return v8;
                }
                int i12 = (int) j10;
                if (i12 == -1) {
                    jArr[i11] = ((-4294967296L) & j10) | (((long) i10) & 4294967295L);
                    break;
                }
                i11 = i12;
            }
        }
        if (i10 == Integer.MAX_VALUE) {
            throw new IllegalStateException("Cannot contain more than Integer.MAX_VALUE elements!");
        }
        int i13 = i10 + 1;
        int length2 = this.f31524b.length;
        if (i13 > length2) {
            int iMax = Math.max(1, length2 >>> 1) + length2;
            if (iMax < 0) {
                iMax = NetworkUtil.UNAVAILABLE;
            }
            if (iMax != length2) {
                this.f31525c = Arrays.copyOf(this.f31525c, iMax);
                this.f31526d = Arrays.copyOf(this.f31526d, iMax);
                long[] jArr2 = this.f31524b;
                int length3 = jArr2.length;
                long[] jArrCopyOf = Arrays.copyOf(jArr2, iMax);
                if (iMax > length3) {
                    Arrays.fill(jArrCopyOf, length3, iMax, -1L);
                }
                this.f31524b = jArrCopyOf;
            }
        }
        this.f31524b[i10] = (((long) iP) << 32) | j;
        this.f31525c[i10] = k10;
        this.f31526d[i10] = v3;
        this.f31530h = i13;
        if (i10 >= this.f31529g) {
            int[] iArr2 = this.f31523a;
            int length4 = iArr2.length * 2;
            if (iArr2.length >= 1073741824) {
                this.f31529g = NetworkUtil.UNAVAILABLE;
            } else {
                int i14 = ((int) (length4 * this.f31527e)) + 1;
                int[] iArr3 = new int[length4];
                Arrays.fill(iArr3, -1);
                long[] jArr3 = this.f31524b;
                int i15 = length4 - 1;
                for (int i16 = 0; i16 < this.f31530h; i16++) {
                    int i17 = (int) (jArr3[i16] >>> 32);
                    int i18 = i17 & i15;
                    int i19 = iArr3[i18];
                    iArr3[i18] = i16;
                    jArr3[i16] = (((long) i17) << 32) | (((long) i19) & j);
                }
                this.f31529g = i14;
                this.f31523a = iArr3;
            }
        }
        this.f31528f++;
        return null;
    }

    @Override // java.util.AbstractMap, java.util.Map
    @NullableDecl
    public final V remove(@NullableDecl Object obj) {
        return (V) m(a4.c.p(obj == null ? 0 : obj.hashCode()), obj);
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final int size() {
        return this.f31530h;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final Collection<V> values() {
        e eVar = this.f31532k;
        if (eVar != null) {
            return eVar;
        }
        e eVar2 = new e();
        this.f31532k = eVar2;
        return eVar2;
    }
}
