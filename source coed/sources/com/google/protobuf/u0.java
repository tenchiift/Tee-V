package com.google.protobuf;

import com.huawei.hms.framework.common.ContainerUtils;
import j$.util.DesugarCollections;
import java.lang.Comparable;
import java.util.AbstractMap;
import java.util.AbstractSet;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;
import java.util.Set;
import java.util.SortedMap;
import java.util.TreeMap;

/* JADX INFO: loaded from: classes.dex */
public class u0<K extends Comparable<K>, V> extends AbstractMap<K, V> {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final /* synthetic */ int f12572h = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f12573a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public List<u0<K, V>.d> f12574b = Collections.EMPTY_LIST;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Map<K, V> f12575c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f12576d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public volatile u0<K, V>.f f12577e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Map<K, V> f12578f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public volatile u0<K, V>.b f12579g;

    public class a implements Iterator<Map.Entry<K, V>> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f12580a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public Iterator<Map.Entry<K, V>> f12581b;

        public a() {
            this.f12580a = u0.this.f12574b.size();
        }

        public final Iterator<Map.Entry<K, V>> a() {
            if (this.f12581b == null) {
                this.f12581b = u0.this.f12578f.entrySet().iterator();
            }
            return this.f12581b;
        }

        @Override // java.util.Iterator
        public final boolean hasNext() {
            int i10 = this.f12580a;
            return (i10 > 0 && i10 <= u0.this.f12574b.size()) || a().hasNext();
        }

        @Override // java.util.Iterator
        public final Object next() {
            if (a().hasNext()) {
                return a().next();
            }
            List<u0<K, V>.d> list = u0.this.f12574b;
            int i10 = this.f12580a - 1;
            this.f12580a = i10;
            return list.get(i10);
        }

        @Override // java.util.Iterator
        public final void remove() {
            throw new UnsupportedOperationException();
        }
    }

    public class b extends u0<K, V>.f {
        public b() {
            super();
        }

        @Override // com.google.protobuf.u0.f, java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
        public final Iterator<Map.Entry<K, V>> iterator() {
            return new a();
        }
    }

    public static class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final a f12584a = new a();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final b f12585b = new b();

        public class a implements Iterator<Object> {
            @Override // java.util.Iterator
            public final boolean hasNext() {
                return false;
            }

            @Override // java.util.Iterator
            public final Object next() {
                throw new NoSuchElementException();
            }

            @Override // java.util.Iterator
            public final void remove() {
                throw new UnsupportedOperationException();
            }
        }

        public class b implements Iterable<Object> {
            @Override // java.lang.Iterable
            public final Iterator<Object> iterator() {
                return c.f12584a;
            }
        }
    }

    public class d implements Map.Entry<K, V>, Comparable<u0<K, V>.d> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final K f12586a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public V f12587b;

        public d() {
            throw null;
        }

        public d(K k10, V v3) {
            this.f12586a = k10;
            this.f12587b = v3;
        }

        @Override // java.lang.Comparable
        public final int compareTo(Object obj) {
            return this.f12586a.compareTo(((d) obj).f12586a);
        }

        @Override // java.util.Map.Entry
        public final boolean equals(Object obj) {
            boolean zEquals;
            boolean zEquals2;
            if (obj != this) {
                if (obj instanceof Map.Entry) {
                    Map.Entry entry = (Map.Entry) obj;
                    Object key = entry.getKey();
                    K k10 = this.f12586a;
                    if (k10 == null) {
                        zEquals = key == null;
                    } else {
                        zEquals = k10.equals(key);
                    }
                    if (zEquals) {
                        V v3 = this.f12587b;
                        Object value = entry.getValue();
                        if (v3 == null) {
                            zEquals2 = value == null;
                        } else {
                            zEquals2 = v3.equals(value);
                        }
                        if (zEquals2) {
                        }
                    }
                }
                return false;
            }
            return true;
        }

        @Override // java.util.Map.Entry
        public final Object getKey() {
            return this.f12586a;
        }

        @Override // java.util.Map.Entry
        public final V getValue() {
            return this.f12587b;
        }

        @Override // java.util.Map.Entry
        public final int hashCode() {
            K k10 = this.f12586a;
            int iHashCode = k10 == null ? 0 : k10.hashCode();
            V v3 = this.f12587b;
            return (v3 != null ? v3.hashCode() : 0) ^ iHashCode;
        }

        @Override // java.util.Map.Entry
        public final V setValue(V v3) {
            int i10 = u0.f12572h;
            u0.this.b();
            V v8 = this.f12587b;
            this.f12587b = v3;
            return v8;
        }

        public final String toString() {
            return this.f12586a + ContainerUtils.KEY_VALUE_DELIMITER + this.f12587b;
        }
    }

    public class e implements Iterator<Map.Entry<K, V>> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f12589a = -1;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f12590b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public Iterator<Map.Entry<K, V>> f12591c;

        public e() {
        }

        public final Iterator<Map.Entry<K, V>> a() {
            if (this.f12591c == null) {
                this.f12591c = u0.this.f12575c.entrySet().iterator();
            }
            return this.f12591c;
        }

        @Override // java.util.Iterator
        public final boolean hasNext() {
            int i10 = this.f12589a + 1;
            u0 u0Var = u0.this;
            return i10 < u0Var.f12574b.size() || (!u0Var.f12575c.isEmpty() && a().hasNext());
        }

        @Override // java.util.Iterator
        public final Object next() {
            this.f12590b = true;
            int i10 = this.f12589a + 1;
            this.f12589a = i10;
            u0 u0Var = u0.this;
            return i10 < u0Var.f12574b.size() ? u0Var.f12574b.get(this.f12589a) : a().next();
        }

        @Override // java.util.Iterator
        public final void remove() {
            if (!this.f12590b) {
                throw new IllegalStateException("remove() was called before next()");
            }
            this.f12590b = false;
            int i10 = u0.f12572h;
            u0 u0Var = u0.this;
            u0Var.b();
            if (this.f12589a >= u0Var.f12574b.size()) {
                a().remove();
                return;
            }
            int i11 = this.f12589a;
            this.f12589a = i11 - 1;
            u0Var.h(i11);
        }
    }

    public class f extends AbstractSet<Map.Entry<K, V>> {
        public f() {
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public final boolean add(Object obj) {
            Map.Entry entry = (Map.Entry) obj;
            if (contains(entry)) {
                return false;
            }
            u0.this.g((Comparable) entry.getKey(), entry.getValue());
            return true;
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public final void clear() {
            u0.this.clear();
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public final boolean contains(Object obj) {
            Map.Entry entry = (Map.Entry) obj;
            Object obj2 = u0.this.get(entry.getKey());
            Object value = entry.getValue();
            if (obj2 != value) {
                return obj2 != null && obj2.equals(value);
            }
            return true;
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
        public Iterator<Map.Entry<K, V>> iterator() {
            return new e();
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public final boolean remove(Object obj) {
            Map.Entry entry = (Map.Entry) obj;
            if (!contains(entry)) {
                return false;
            }
            u0.this.remove(entry.getKey());
            return true;
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public final int size() {
            return u0.this.size();
        }
    }

    public u0(int i10) {
        this.f12573a = i10;
        Map<K, V> map = Collections.EMPTY_MAP;
        this.f12575c = map;
        this.f12578f = map;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0024  */
    /* JADX WARN: Code duplicated, block: B:17:0x003e  */
    /* JADX WARN: Code duplicated, block: B:21:0x003c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:22:0x0042 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:23:0x0038 A[SYNTHETIC] */
    public final int a(K k10) {
        int i10;
        int i11;
        int i12;
        int iCompareTo;
        int size = this.f12574b.size();
        int i13 = size - 1;
        if (i13 < 0) {
            i10 = 0;
            while (i10 <= i13) {
                i12 = (i10 + i13) / 2;
                iCompareTo = k10.compareTo(this.f12574b.get(i12).f12586a);
                if (iCompareTo < 0) {
                    i13 = i12 - 1;
                } else {
                    if (iCompareTo > 0) {
                        return i12;
                    }
                    i10 = i12 + 1;
                }
            }
            i11 = i10 + 1;
        } else {
            int iCompareTo2 = k10.compareTo(this.f12574b.get(i13).f12586a);
            if (iCompareTo2 > 0) {
                i11 = size + 1;
            } else {
                if (iCompareTo2 == 0) {
                    return i13;
                }
                i10 = 0;
                while (i10 <= i13) {
                    i12 = (i10 + i13) / 2;
                    iCompareTo = k10.compareTo(this.f12574b.get(i12).f12586a);
                    if (iCompareTo < 0) {
                        i13 = i12 - 1;
                    } else {
                        if (iCompareTo > 0) {
                            return i12;
                        }
                        i10 = i12 + 1;
                    }
                }
                i11 = i10 + 1;
            }
        }
        return -i11;
    }

    public final void b() {
        if (this.f12576d) {
            throw new UnsupportedOperationException();
        }
    }

    public final Map.Entry<K, V> c(int i10) {
        return this.f12574b.get(i10);
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final void clear() {
        b();
        if (!this.f12574b.isEmpty()) {
            this.f12574b.clear();
        }
        if (this.f12575c.isEmpty()) {
            return;
        }
        this.f12575c.clear();
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final boolean containsKey(Object obj) {
        Comparable comparable = (Comparable) obj;
        return a(comparable) >= 0 || this.f12575c.containsKey(comparable);
    }

    public final Iterable<Map.Entry<K, V>> d() {
        return this.f12575c.isEmpty() ? c.f12585b : this.f12575c.entrySet();
    }

    public final SortedMap<K, V> e() {
        b();
        if (this.f12575c.isEmpty() && !(this.f12575c instanceof TreeMap)) {
            TreeMap treeMap = new TreeMap();
            this.f12575c = treeMap;
            this.f12578f = treeMap.descendingMap();
        }
        return (SortedMap) this.f12575c;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final Set<Map.Entry<K, V>> entrySet() {
        if (this.f12577e == null) {
            this.f12577e = new f();
        }
        return this.f12577e;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof u0)) {
            return super.equals(obj);
        }
        u0 u0Var = (u0) obj;
        int size = size();
        if (size == u0Var.size()) {
            int size2 = this.f12574b.size();
            if (size2 != u0Var.f12574b.size()) {
                return ((AbstractSet) entrySet()).equals(u0Var.entrySet());
            }
            for (int i10 = 0; i10 < size2; i10++) {
                if (c(i10).equals(u0Var.c(i10))) {
                }
            }
            if (size2 != size) {
                return this.f12575c.equals(u0Var.f12575c);
            }
            return true;
        }
        return false;
    }

    public void f() {
        if (this.f12576d) {
            return;
        }
        this.f12575c = this.f12575c.isEmpty() ? Collections.EMPTY_MAP : DesugarCollections.unmodifiableMap(this.f12575c);
        this.f12578f = this.f12578f.isEmpty() ? Collections.EMPTY_MAP : DesugarCollections.unmodifiableMap(this.f12578f);
        this.f12576d = true;
    }

    public final V g(K k10, V v3) {
        b();
        int iA = a(k10);
        if (iA >= 0) {
            return this.f12574b.get(iA).setValue(v3);
        }
        b();
        boolean zIsEmpty = this.f12574b.isEmpty();
        int i10 = this.f12573a;
        if (zIsEmpty && !(this.f12574b instanceof ArrayList)) {
            this.f12574b = new ArrayList(i10);
        }
        int i11 = -(iA + 1);
        if (i11 >= i10) {
            return e().put(k10, v3);
        }
        if (this.f12574b.size() == i10) {
            u0<K, V>.d dVarRemove = this.f12574b.remove(i10 - 1);
            e().put(dVarRemove.f12586a, dVarRemove.f12587b);
        }
        this.f12574b.add(i11, new d(k10, v3));
        return null;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final V get(Object obj) {
        Comparable comparable = (Comparable) obj;
        int iA = a(comparable);
        return iA >= 0 ? this.f12574b.get(iA).f12587b : this.f12575c.get(comparable);
    }

    public final V h(int i10) {
        b();
        V v3 = this.f12574b.remove(i10).f12587b;
        if (!this.f12575c.isEmpty()) {
            Iterator<Map.Entry<K, V>> it = e().entrySet().iterator();
            List<u0<K, V>.d> list = this.f12574b;
            Map.Entry<K, V> next = it.next();
            list.add(new d(next.getKey(), next.getValue()));
            it.remove();
        }
        return v3;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final int hashCode() {
        int size = this.f12574b.size();
        int iHashCode = 0;
        for (int i10 = 0; i10 < size; i10++) {
            iHashCode += this.f12574b.get(i10).hashCode();
        }
        return this.f12575c.size() > 0 ? this.f12575c.hashCode() + iHashCode : iHashCode;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final V remove(Object obj) {
        b();
        Comparable comparable = (Comparable) obj;
        int iA = a(comparable);
        if (iA >= 0) {
            return h(iA);
        }
        if (this.f12575c.isEmpty()) {
            return null;
        }
        return this.f12575c.remove(comparable);
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final int size() {
        return this.f12575c.size() + this.f12574b.size();
    }
}
