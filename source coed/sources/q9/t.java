package q9;

import com.google.j2objc.annotations.RetainedWith;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.io.Serializable;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;
import java.util.SortedMap;
import java.util.function.BiConsumer;
import java.util.function.BiFunction;
import java.util.function.Function;
import org.checkerframework.checker.nullness.compatqual.NullableDecl;

/* JADX INFO: loaded from: classes.dex */
public abstract class t<K, V> implements Map<K, V>, Serializable, j$.util.Map {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public transient v<Map.Entry<K, V>> f31588a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    @RetainedWith
    public transient v<K> f31589b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    @RetainedWith
    public transient p<V> f31590c;

    public static class a<K, V> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public Object[] f31591a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f31592b;

        public final void a(Object obj, Object obj2) {
            int i10 = (this.f31592b + 1) * 2;
            Object[] objArr = this.f31591a;
            if (i10 > objArr.length) {
                this.f31591a = Arrays.copyOf(objArr, p.b.a(objArr.length, i10));
            }
            a4.b.f(obj, obj2);
            Object[] objArr2 = this.f31591a;
            int i11 = this.f31592b;
            int i12 = i11 * 2;
            objArr2[i12] = obj;
            objArr2[i12 + 1] = obj2;
            this.f31592b = i11 + 1;
        }
    }

    public static <K, V> t<K, V> a(Map<? extends K, ? extends V> map) {
        int size;
        if ((map instanceof t) && !(map instanceof SortedMap)) {
            return (t) map;
        }
        Set<Map.Entry<? extends K, ? extends V>> setEntrySet = map.entrySet();
        int i10 = 0;
        boolean z10 = setEntrySet != null;
        int size2 = (z10 ? setEntrySet.size() : 4) * 2;
        Object[] objArrCopyOf = new Object[size2];
        if (z10 && (size = setEntrySet.size() * 2) > size2) {
            objArrCopyOf = Arrays.copyOf(objArrCopyOf, p.b.a(size2, size));
        }
        Iterator<T> it = setEntrySet.iterator();
        while (it.hasNext()) {
            Map.Entry entry = (Map.Entry) it.next();
            Object key = entry.getKey();
            Object value = entry.getValue();
            int i11 = i10 + 1;
            int i12 = i11 * 2;
            if (i12 > objArrCopyOf.length) {
                objArrCopyOf = Arrays.copyOf(objArrCopyOf, p.b.a(objArrCopyOf.length, i12));
            }
            a4.b.f(key, value);
            int i13 = i10 * 2;
            objArrCopyOf[i13] = key;
            objArrCopyOf[i13 + 1] = value;
            i10 = i11;
        }
        return m0.r(i10, objArrCopyOf);
    }

    @Override // java.util.Map
    @Deprecated
    public final void clear() {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Map, j$.util.Map
    public /* synthetic */ Object compute(Object obj, BiFunction biFunction) {
        return j$.util.Map.CC.$default$compute(this, obj, biFunction);
    }

    @Override // java.util.Map, j$.util.Map
    public /* synthetic */ Object computeIfAbsent(Object obj, Function function) {
        return j$.util.Map.CC.$default$computeIfAbsent(this, obj, function);
    }

    @Override // java.util.Map, j$.util.Map
    public /* synthetic */ Object computeIfPresent(Object obj, BiFunction biFunction) {
        return j$.util.Map.CC.$default$computeIfPresent(this, obj, biFunction);
    }

    @Override // java.util.Map
    public final boolean containsKey(@NullableDecl Object obj) {
        return get(obj) != null;
    }

    @Override // java.util.Map
    public final boolean containsValue(@NullableDecl Object obj) {
        p pVarQ = this.f31590c;
        if (pVarQ == null) {
            pVarQ = q();
            this.f31590c = pVarQ;
        }
        return pVarQ.contains(obj);
    }

    @Override // java.util.Map
    public final Set entrySet() {
        v<Map.Entry<K, V>> vVar = this.f31588a;
        if (vVar != null) {
            return vVar;
        }
        m0.a aVarK = k();
        this.f31588a = aVarK;
        return aVarK;
    }

    @Override // java.util.Map
    public final boolean equals(@NullableDecl Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof Map)) {
            return false;
        }
        return ((v) entrySet()).equals(((Map) obj).entrySet());
    }

    @Override // java.util.Map, j$.util.Map
    public /* synthetic */ void forEach(BiConsumer biConsumer) {
        j$.util.Map.CC.$default$forEach(this, biConsumer);
    }

    @Override // java.util.Map
    public abstract V get(@NullableDecl Object obj);

    @Override // java.util.Map, j$.util.Map
    public final V getOrDefault(@NullableDecl Object obj, @NullableDecl V v3) {
        V v8 = get(obj);
        return v8 != null ? v8 : v3;
    }

    @Override // java.util.Map
    public final int hashCode() {
        m0.a aVarK = this.f31588a;
        if (aVarK == null) {
            aVarK = k();
            this.f31588a = aVarK;
        }
        return s0.a(aVarK);
    }

    @Override // java.util.Map
    public final boolean isEmpty() {
        return size() == 0;
    }

    public abstract m0.a k();

    @Override // java.util.Map
    public final Set keySet() {
        v<K> vVar = this.f31589b;
        if (vVar != null) {
            return vVar;
        }
        m0.b bVarP = p();
        this.f31589b = bVarP;
        return bVarP;
    }

    @Override // java.util.Map, j$.util.Map
    public /* synthetic */ Object merge(Object obj, Object obj2, BiFunction biFunction) {
        return j$.util.Map.CC.$default$merge(this, obj, obj2, biFunction);
    }

    public abstract m0.b p();

    @Override // java.util.Map
    @Deprecated
    public final V put(K k10, V v3) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Map
    @Deprecated
    public final void putAll(Map<? extends K, ? extends V> map) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Map, j$.util.Map
    public /* synthetic */ Object putIfAbsent(Object obj, Object obj2) {
        return j$.util.Map.CC.$default$putIfAbsent(this, obj, obj2);
    }

    public abstract m0.c q();

    @Override // java.util.Map
    @Deprecated
    public final V remove(Object obj) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Map, j$.util.Map
    public /* synthetic */ boolean remove(Object obj, Object obj2) {
        return j$.util.Map.CC.$default$remove(this, obj, obj2);
    }

    @Override // java.util.Map, j$.util.Map
    public /* synthetic */ Object replace(Object obj, Object obj2) {
        return j$.util.Map.CC.$default$replace(this, obj, obj2);
    }

    @Override // java.util.Map, j$.util.Map
    public /* synthetic */ boolean replace(Object obj, Object obj2, Object obj3) {
        return j$.util.Map.CC.$default$replace(this, obj, obj2, obj3);
    }

    @Override // java.util.Map, j$.util.Map
    public /* synthetic */ void replaceAll(BiFunction biFunction) {
        j$.util.Map.CC.$default$replaceAll(this, biFunction);
    }

    public final String toString() {
        int size = size();
        a4.b.g(size, "size");
        StringBuilder sb2 = new StringBuilder((int) Math.min(((long) size) * 8, aw.cN));
        sb2.append('{');
        boolean z10 = true;
        for (Map.Entry entry : entrySet()) {
            if (!z10) {
                sb2.append(", ");
            }
            sb2.append(entry.getKey());
            sb2.append('=');
            sb2.append(entry.getValue());
            z10 = false;
        }
        sb2.append('}');
        return sb2.toString();
    }

    @Override // java.util.Map
    public final Collection values() {
        p<V> pVar = this.f31590c;
        if (pVar != null) {
            return pVar;
        }
        m0.c cVarQ = q();
        this.f31590c = cVarQ;
        return cVarQ;
    }
}
