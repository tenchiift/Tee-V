package q9;

import j$.util.DesugarCollections;
import java.io.Serializable;
import java.util.AbstractCollection;
import java.util.Collection;
import java.util.Comparator;
import java.util.ConcurrentModificationException;
import java.util.Iterator;
import java.util.List;
import java.util.ListIterator;
import java.util.Map;
import java.util.NavigableMap;
import java.util.NavigableSet;
import java.util.RandomAccess;
import java.util.Set;
import java.util.SortedMap;
import java.util.SortedSet;
import org.checkerframework.checker.nullness.compatqual.MonotonicNonNullDecl;
import org.checkerframework.checker.nullness.compatqual.NullableDecl;

/* JADX INFO: loaded from: classes.dex */
public abstract class e<K, V> extends q9.g<K, V> implements Serializable {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public transient Map<K, Collection<V>> f31478d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public transient int f31479e;

    public class a extends e0<K, Collection<V>> {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final transient Map<K, Collection<V>> f31480c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ h0 f31481d;

        /* JADX INFO: renamed from: q9.e$a$a, reason: collision with other inner class name */
        public class C0312a extends b0<K, Collection<V>> {
            public C0312a() {
            }

            @Override // q9.b0, java.util.AbstractCollection, java.util.Collection, java.util.Set
            public final boolean contains(Object obj) {
                Set<Map.Entry<K, Collection<V>>> setEntrySet = a.this.f31480c.entrySet();
                setEntrySet.getClass();
                try {
                    return setEntrySet.contains(obj);
                } catch (ClassCastException | NullPointerException unused) {
                    return false;
                }
            }

            @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
            public final Iterator<Map.Entry<K, Collection<V>>> iterator() {
                return a.this.new b();
            }

            @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
            public final boolean remove(Object obj) {
                Collection<V> collectionRemove;
                if (!contains(obj)) {
                    return false;
                }
                h0 h0Var = a.this.f31481d;
                Object key = ((Map.Entry) obj).getKey();
                Map<K, Collection<V>> map = h0Var.f31478d;
                map.getClass();
                try {
                    collectionRemove = map.remove(key);
                } catch (ClassCastException | NullPointerException unused) {
                    collectionRemove = null;
                }
                Collection<V> collection = collectionRemove;
                if (collection == null) {
                    return true;
                }
                int size = collection.size();
                collection.clear();
                h0Var.f31479e -= size;
                return true;
            }
        }

        public class b implements Iterator<Map.Entry<K, Collection<V>>> {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final Iterator<Map.Entry<K, Collection<V>>> f31483a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            @NullableDecl
            public Collection<V> f31484b;

            public b() {
                this.f31483a = a.this.f31480c.entrySet().iterator();
            }

            @Override // java.util.Iterator
            public final boolean hasNext() {
                return this.f31483a.hasNext();
            }

            @Override // java.util.Iterator
            public final Object next() {
                Map.Entry<K, Collection<V>> next = this.f31483a.next();
                this.f31484b = next.getValue();
                return a.this.a(next);
            }

            @Override // java.util.Iterator
            public final void remove() {
                if (!(this.f31484b != null)) {
                    throw new IllegalStateException("no calls to next() since the last call to remove()");
                }
                this.f31483a.remove();
                a.this.f31481d.f31479e -= this.f31484b.size();
                this.f31484b.clear();
                this.f31484b = null;
            }
        }

        public a(h0 h0Var, Map map) {
            this.f31481d = h0Var;
            this.f31480c = map;
        }

        public final q a(Map.Entry entry) {
            Object key = entry.getKey();
            List list = (List) ((Collection) entry.getValue());
            boolean z10 = list instanceof RandomAccess;
            h0 h0Var = this.f31481d;
            return new q(key, z10 ? new f(key, list, null) : new j(key, list, null));
        }

        @Override // java.util.AbstractMap, java.util.Map
        public final void clear() {
            h0 h0Var = this.f31481d;
            if (this.f31480c == h0Var.f31478d) {
                h0Var.p();
                return;
            }
            b bVar = new b();
            while (bVar.hasNext()) {
                bVar.next();
                bVar.remove();
            }
        }

        @Override // java.util.AbstractMap, java.util.Map
        public final boolean containsKey(Object obj) {
            Map<K, Collection<V>> map = this.f31480c;
            map.getClass();
            try {
                return map.containsKey(obj);
            } catch (ClassCastException | NullPointerException unused) {
                return false;
            }
        }

        @Override // java.util.AbstractMap, java.util.Map
        public final boolean equals(@NullableDecl Object obj) {
            return this == obj || this.f31480c.equals(obj);
        }

        @Override // java.util.AbstractMap, java.util.Map
        public final Object get(Object obj) {
            Collection<V> collection;
            Map<K, Collection<V>> map = this.f31480c;
            map.getClass();
            try {
                collection = map.get(obj);
            } catch (ClassCastException | NullPointerException unused) {
                collection = null;
            }
            Collection<V> collection2 = collection;
            if (collection2 == null) {
                return null;
            }
            List list = (List) collection2;
            boolean z10 = list instanceof RandomAccess;
            h0 h0Var = this.f31481d;
            return z10 ? new f(obj, list, null) : new j(obj, list, null);
        }

        @Override // java.util.AbstractMap, java.util.Map
        public final int hashCode() {
            return this.f31480c.hashCode();
        }

        @Override // java.util.AbstractMap, java.util.Map
        public Set<K> keySet() {
            Set<K> hVar;
            h0 h0Var = this.f31481d;
            Set<K> set = h0Var.f31512a;
            if (set != null) {
                return set;
            }
            Map<K, Collection<V>> map = h0Var.f31478d;
            if (map instanceof NavigableMap) {
                hVar = new C0313e(h0Var, (NavigableMap) map);
            } else {
                hVar = map instanceof SortedMap ? new h(h0Var, (SortedMap) map) : new c(h0Var, map);
            }
            h0Var.f31512a = hVar;
            return hVar;
        }

        @Override // java.util.AbstractMap, java.util.Map
        public final Object remove(Object obj) {
            Collection<V> collectionRemove = this.f31480c.remove(obj);
            if (collectionRemove == null) {
                return null;
            }
            h0 h0Var = this.f31481d;
            List list = (List) h0Var.f31517f.k();
            list.addAll(collectionRemove);
            h0Var.f31479e -= collectionRemove.size();
            collectionRemove.clear();
            return list;
        }

        @Override // java.util.AbstractMap, java.util.Map
        public final int size() {
            return this.f31480c.size();
        }

        @Override // java.util.AbstractMap
        public final String toString() {
            return this.f31480c.toString();
        }
    }

    public abstract class b<T> implements Iterator<T> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Iterator<Map.Entry<K, Collection<V>>> f31486a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        @NullableDecl
        public K f31487b = null;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        @MonotonicNonNullDecl
        public Collection<V> f31488c = null;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public Iterator<V> f31489d = y.f31602a;

        public b() {
            this.f31486a = e.this.f31478d.entrySet().iterator();
        }

        public abstract T a(K k10, V v3);

        @Override // java.util.Iterator
        public final boolean hasNext() {
            return this.f31486a.hasNext() || this.f31489d.hasNext();
        }

        @Override // java.util.Iterator
        public final T next() {
            if (!this.f31489d.hasNext()) {
                Map.Entry<K, Collection<V>> next = this.f31486a.next();
                this.f31487b = next.getKey();
                Collection<V> value = next.getValue();
                this.f31488c = value;
                this.f31489d = value.iterator();
            }
            return this.f31489d.next();
        }

        @Override // java.util.Iterator
        public final void remove() {
            this.f31489d.remove();
            if (this.f31488c.isEmpty()) {
                this.f31486a.remove();
            }
            e.this.f31479e--;
        }
    }

    public class c extends c0<K, Collection<V>> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ h0 f31491b;

        public class a implements Iterator<K> {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            @NullableDecl
            public Map.Entry<K, Collection<V>> f31492a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ Iterator f31493b;

            public a(Iterator it) {
                this.f31493b = it;
            }

            @Override // java.util.Iterator
            public final boolean hasNext() {
                return this.f31493b.hasNext();
            }

            @Override // java.util.Iterator
            public final K next() {
                Map.Entry<K, Collection<V>> entry = (Map.Entry) this.f31493b.next();
                this.f31492a = entry;
                return entry.getKey();
            }

            @Override // java.util.Iterator
            public final void remove() {
                Map.Entry<K, Collection<V>> entry = this.f31492a;
                if (!(entry != null)) {
                    throw new IllegalStateException("no calls to next() since the last call to remove()");
                }
                Collection<V> value = entry.getValue();
                this.f31493b.remove();
                c.this.f31491b.f31479e -= value.size();
                value.clear();
                this.f31492a = null;
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public c(h0 h0Var, Map map) {
            super(map);
            this.f31491b = h0Var;
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public final void clear() {
            Iterator<K> it = iterator();
            while (true) {
                a aVar = (a) it;
                if (!aVar.hasNext()) {
                    return;
                }
                aVar.next();
                aVar.remove();
            }
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public final boolean containsAll(Collection<?> collection) {
            return this.f31476a.keySet().containsAll(collection);
        }

        @Override // java.util.AbstractSet, java.util.Collection, java.util.Set
        public final boolean equals(@NullableDecl Object obj) {
            return this == obj || this.f31476a.keySet().equals(obj);
        }

        @Override // java.util.AbstractSet, java.util.Collection, java.util.Set
        public final int hashCode() {
            return this.f31476a.keySet().hashCode();
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
        public final Iterator<K> iterator() {
            return new a(this.f31476a.entrySet().iterator());
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public final boolean remove(Object obj) {
            int size;
            Collection collection = (Collection) this.f31476a.remove(obj);
            if (collection != null) {
                size = collection.size();
                collection.clear();
                this.f31491b.f31479e -= size;
            } else {
                size = 0;
            }
            return size > 0;
        }
    }

    public class d extends e<K, V>.g implements NavigableMap<K, Collection<V>> {

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final /* synthetic */ h0 f31495g;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public d(h0 h0Var, NavigableMap navigableMap) {
            super(h0Var, navigableMap);
            this.f31495g = h0Var;
        }

        @Override // q9.e.g
        public final SortedSet b() {
            return new C0313e(this.f31495g, d());
        }

        @Override // q9.e.g
        /* JADX INFO: renamed from: c */
        public final SortedSet keySet() {
            return (NavigableSet) super.keySet();
        }

        @Override // java.util.NavigableMap
        public final Map.Entry<K, Collection<V>> ceilingEntry(K k10) {
            Map.Entry<K, Collection<V>> entryCeilingEntry = d().ceilingEntry(k10);
            if (entryCeilingEntry == null) {
                return null;
            }
            return a(entryCeilingEntry);
        }

        @Override // java.util.NavigableMap
        public final K ceilingKey(K k10) {
            return d().ceilingKey(k10);
        }

        @Override // java.util.NavigableMap
        public final NavigableSet<K> descendingKeySet() {
            return (NavigableSet) super.keySet();
        }

        @Override // java.util.NavigableMap
        public final NavigableMap<K, Collection<V>> descendingMap() {
            return new d(this.f31495g, d().descendingMap());
        }

        public final q e(Iterator it) {
            if (!it.hasNext()) {
                return null;
            }
            Map.Entry entry = (Map.Entry) it.next();
            List list = (List) this.f31495g.f31517f.k();
            list.addAll((Collection) entry.getValue());
            it.remove();
            return new q(entry.getKey(), DesugarCollections.unmodifiableList(list));
        }

        @Override // q9.e.g
        /* JADX INFO: renamed from: f, reason: merged with bridge method [inline-methods] */
        public final NavigableMap<K, Collection<V>> d() {
            return (NavigableMap) ((SortedMap) this.f31480c);
        }

        @Override // java.util.NavigableMap
        public final Map.Entry<K, Collection<V>> firstEntry() {
            Map.Entry<K, Collection<V>> entryFirstEntry = d().firstEntry();
            if (entryFirstEntry == null) {
                return null;
            }
            return a(entryFirstEntry);
        }

        @Override // java.util.NavigableMap
        public final Map.Entry<K, Collection<V>> floorEntry(K k10) {
            Map.Entry<K, Collection<V>> entryFloorEntry = d().floorEntry(k10);
            if (entryFloorEntry == null) {
                return null;
            }
            return a(entryFloorEntry);
        }

        @Override // java.util.NavigableMap
        public final K floorKey(K k10) {
            return d().floorKey(k10);
        }

        @Override // java.util.NavigableMap
        public final NavigableMap<K, Collection<V>> headMap(K k10, boolean z10) {
            return new d(this.f31495g, d().headMap(k10, z10));
        }

        @Override // q9.e.g, java.util.SortedMap, java.util.NavigableMap
        public final SortedMap headMap(Object obj) {
            return headMap(obj, false);
        }

        @Override // java.util.NavigableMap
        public final Map.Entry<K, Collection<V>> higherEntry(K k10) {
            Map.Entry<K, Collection<V>> entryHigherEntry = d().higherEntry(k10);
            if (entryHigherEntry == null) {
                return null;
            }
            return a(entryHigherEntry);
        }

        @Override // java.util.NavigableMap
        public final K higherKey(K k10) {
            return d().higherKey(k10);
        }

        @Override // q9.e.g, q9.e.a, java.util.AbstractMap, java.util.Map
        public final Set keySet() {
            return (NavigableSet) super.keySet();
        }

        @Override // java.util.NavigableMap
        public final Map.Entry<K, Collection<V>> lastEntry() {
            Map.Entry<K, Collection<V>> entryLastEntry = d().lastEntry();
            if (entryLastEntry == null) {
                return null;
            }
            return a(entryLastEntry);
        }

        @Override // java.util.NavigableMap
        public final Map.Entry<K, Collection<V>> lowerEntry(K k10) {
            Map.Entry<K, Collection<V>> entryLowerEntry = d().lowerEntry(k10);
            if (entryLowerEntry == null) {
                return null;
            }
            return a(entryLowerEntry);
        }

        @Override // java.util.NavigableMap
        public final K lowerKey(K k10) {
            return d().lowerKey(k10);
        }

        @Override // java.util.NavigableMap
        public final NavigableSet<K> navigableKeySet() {
            return (NavigableSet) super.keySet();
        }

        @Override // java.util.NavigableMap
        public final Map.Entry<K, Collection<V>> pollFirstEntry() {
            return e(((a.C0312a) entrySet()).iterator());
        }

        @Override // java.util.NavigableMap
        public final Map.Entry<K, Collection<V>> pollLastEntry() {
            return e(((a.C0312a) ((e0) descendingMap()).entrySet()).iterator());
        }

        @Override // java.util.NavigableMap
        public final NavigableMap<K, Collection<V>> subMap(K k10, boolean z10, K k11, boolean z11) {
            return new d(this.f31495g, d().subMap(k10, z10, k11, z11));
        }

        @Override // q9.e.g, java.util.SortedMap, java.util.NavigableMap
        public final SortedMap subMap(Object obj, Object obj2) {
            return subMap(obj, true, obj2, false);
        }

        @Override // java.util.NavigableMap
        public final NavigableMap<K, Collection<V>> tailMap(K k10, boolean z10) {
            return new d(this.f31495g, d().tailMap(k10, z10));
        }

        @Override // q9.e.g, java.util.SortedMap, java.util.NavigableMap
        public final SortedMap tailMap(Object obj) {
            return tailMap(obj, true);
        }
    }

    /* JADX INFO: renamed from: q9.e$e, reason: collision with other inner class name */
    public class C0313e extends e<K, V>.h implements NavigableSet<K> {

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ h0 f31496d;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C0313e(h0 h0Var, NavigableMap navigableMap) {
            super(h0Var, navigableMap);
            this.f31496d = h0Var;
        }

        @Override // q9.e.h
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public final NavigableMap<K, Collection<V>> a() {
            return (NavigableMap) ((SortedMap) this.f31476a);
        }

        @Override // java.util.NavigableSet
        public final K ceiling(K k10) {
            return a().ceilingKey(k10);
        }

        @Override // java.util.NavigableSet
        public final Iterator<K> descendingIterator() {
            return ((c) descendingSet()).iterator();
        }

        @Override // java.util.NavigableSet
        public final NavigableSet<K> descendingSet() {
            return new C0313e(this.f31496d, a().descendingMap());
        }

        @Override // java.util.NavigableSet
        public final K floor(K k10) {
            return a().floorKey(k10);
        }

        @Override // java.util.NavigableSet
        public final NavigableSet<K> headSet(K k10, boolean z10) {
            return new C0313e(this.f31496d, a().headMap(k10, z10));
        }

        @Override // q9.e.h, java.util.SortedSet, java.util.NavigableSet
        public final SortedSet headSet(Object obj) {
            return headSet(obj, false);
        }

        @Override // java.util.NavigableSet
        public final K higher(K k10) {
            return a().higherKey(k10);
        }

        @Override // java.util.NavigableSet
        public final K lower(K k10) {
            return a().lowerKey(k10);
        }

        @Override // java.util.NavigableSet
        public final K pollFirst() {
            c.a aVar = (c.a) iterator();
            if (!aVar.hasNext()) {
                return null;
            }
            K k10 = (K) aVar.next();
            aVar.remove();
            return k10;
        }

        @Override // java.util.NavigableSet
        public final K pollLast() {
            Iterator<K> itDescendingIterator = descendingIterator();
            if (!itDescendingIterator.hasNext()) {
                return null;
            }
            K next = itDescendingIterator.next();
            itDescendingIterator.remove();
            return next;
        }

        @Override // java.util.NavigableSet
        public final NavigableSet<K> subSet(K k10, boolean z10, K k11, boolean z11) {
            return new C0313e(this.f31496d, a().subMap(k10, z10, k11, z11));
        }

        @Override // q9.e.h, java.util.SortedSet, java.util.NavigableSet
        public final SortedSet subSet(Object obj, Object obj2) {
            return subSet(obj, true, obj2, false);
        }

        @Override // java.util.NavigableSet
        public final NavigableSet<K> tailSet(K k10, boolean z10) {
            return new C0313e(this.f31496d, a().tailMap(k10, z10));
        }

        @Override // q9.e.h, java.util.SortedSet, java.util.NavigableSet
        public final SortedSet tailSet(Object obj) {
            return tailSet(obj, true);
        }
    }

    public class f extends e<K, V>.j implements RandomAccess {
    }

    public class g extends e<K, V>.a implements SortedMap<K, Collection<V>> {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        @MonotonicNonNullDecl
        public SortedSet<K> f31497e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final /* synthetic */ h0 f31498f;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public g(h0 h0Var, SortedMap sortedMap) {
            super(h0Var, sortedMap);
            this.f31498f = h0Var;
        }

        public SortedSet<K> b() {
            return new h(this.f31498f, d());
        }

        @Override // q9.e.a, java.util.AbstractMap, java.util.Map
        /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
        public SortedSet<K> keySet() {
            SortedSet<K> sortedSet = this.f31497e;
            if (sortedSet != null) {
                return sortedSet;
            }
            SortedSet<K> sortedSetB = b();
            this.f31497e = sortedSetB;
            return sortedSetB;
        }

        @Override // java.util.SortedMap
        public final Comparator<? super K> comparator() {
            return d().comparator();
        }

        public SortedMap<K, Collection<V>> d() {
            return (SortedMap) this.f31480c;
        }

        @Override // java.util.SortedMap
        public final K firstKey() {
            return d().firstKey();
        }

        public SortedMap<K, Collection<V>> headMap(K k10) {
            return new g(this.f31498f, d().headMap(k10));
        }

        @Override // java.util.SortedMap
        public final K lastKey() {
            return d().lastKey();
        }

        public SortedMap<K, Collection<V>> subMap(K k10, K k11) {
            return new g(this.f31498f, d().subMap(k10, k11));
        }

        public SortedMap<K, Collection<V>> tailMap(K k10) {
            return new g(this.f31498f, d().tailMap(k10));
        }
    }

    public class h extends e<K, V>.c implements SortedSet<K> {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ h0 f31499c;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public h(h0 h0Var, SortedMap sortedMap) {
            super(h0Var, sortedMap);
            this.f31499c = h0Var;
        }

        public SortedMap<K, Collection<V>> a() {
            return (SortedMap) this.f31476a;
        }

        @Override // java.util.SortedSet
        public final Comparator<? super K> comparator() {
            return a().comparator();
        }

        @Override // java.util.SortedSet
        public final K first() {
            return a().firstKey();
        }

        public SortedSet<K> headSet(K k10) {
            return new h(this.f31499c, a().headMap(k10));
        }

        @Override // java.util.SortedSet
        public final K last() {
            return a().lastKey();
        }

        public SortedSet<K> subSet(K k10, K k11) {
            return new h(this.f31499c, a().subMap(k10, k11));
        }

        public SortedSet<K> tailSet(K k10) {
            return new h(this.f31499c, a().tailMap(k10));
        }
    }

    public class i extends AbstractCollection<V> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        @NullableDecl
        public final K f31500a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public Collection<V> f31501b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        @NullableDecl
        public final e<K, V>.i f31502c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        @NullableDecl
        public final Collection<V> f31503d;

        public class a implements Iterator<V> {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final Iterator<V> f31505a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final Collection<V> f31506b;

            public a() {
                Collection<V> collection = i.this.f31501b;
                this.f31506b = collection;
                this.f31505a = collection instanceof List ? ((List) collection).listIterator() : collection.iterator();
            }

            public a(j jVar, ListIterator listIterator) {
                i.this = jVar;
                this.f31506b = jVar.f31501b;
                this.f31505a = listIterator;
            }

            public final void a() {
                i iVar = i.this;
                iVar.b();
                if (iVar.f31501b != this.f31506b) {
                    throw new ConcurrentModificationException();
                }
            }

            @Override // java.util.Iterator
            public final boolean hasNext() {
                a();
                return this.f31505a.hasNext();
            }

            @Override // java.util.Iterator
            public final V next() {
                a();
                return this.f31505a.next();
            }

            @Override // java.util.Iterator
            public final void remove() {
                this.f31505a.remove();
                i iVar = i.this;
                e.this.f31479e--;
                iVar.d();
            }
        }

        /* JADX WARN: Multi-variable type inference failed */
        public i(Object obj, @NullableDecl List list, i iVar) {
            this.f31500a = obj;
            this.f31501b = list;
            this.f31502c = iVar;
            this.f31503d = iVar == null ? null : iVar.f31501b;
        }

        public final void a() {
            e<K, V>.i iVar = this.f31502c;
            if (iVar != null) {
                iVar.a();
            } else {
                e.this.f31478d.put(this.f31500a, this.f31501b);
            }
        }

        @Override // java.util.AbstractCollection, java.util.Collection
        public final boolean add(V v3) {
            b();
            boolean zIsEmpty = this.f31501b.isEmpty();
            boolean zAdd = this.f31501b.add(v3);
            if (zAdd) {
                e.this.f31479e++;
                if (zIsEmpty) {
                    a();
                }
            }
            return zAdd;
        }

        @Override // java.util.AbstractCollection, java.util.Collection
        public final boolean addAll(Collection<? extends V> collection) {
            if (collection.isEmpty()) {
                return false;
            }
            int size = size();
            boolean zAddAll = this.f31501b.addAll(collection);
            if (zAddAll) {
                int size2 = this.f31501b.size();
                e eVar = e.this;
                eVar.f31479e = (size2 - size) + eVar.f31479e;
                if (size == 0) {
                    a();
                }
            }
            return zAddAll;
        }

        public final void b() {
            Collection<V> collection;
            e<K, V>.i iVar = this.f31502c;
            if (iVar != null) {
                iVar.b();
                if (iVar.f31501b != this.f31503d) {
                    throw new ConcurrentModificationException();
                }
            } else {
                if (!this.f31501b.isEmpty() || (collection = e.this.f31478d.get(this.f31500a)) == null) {
                    return;
                }
                this.f31501b = collection;
            }
        }

        @Override // java.util.AbstractCollection, java.util.Collection
        public final void clear() {
            int size = size();
            if (size == 0) {
                return;
            }
            this.f31501b.clear();
            e.this.f31479e -= size;
            d();
        }

        @Override // java.util.AbstractCollection, java.util.Collection
        public final boolean contains(Object obj) {
            b();
            return this.f31501b.contains(obj);
        }

        @Override // java.util.AbstractCollection, java.util.Collection
        public final boolean containsAll(Collection<?> collection) {
            b();
            return this.f31501b.containsAll(collection);
        }

        public final void d() {
            e<K, V>.i iVar = this.f31502c;
            if (iVar != null) {
                iVar.d();
            } else if (this.f31501b.isEmpty()) {
                e.this.f31478d.remove(this.f31500a);
            }
        }

        @Override // java.util.Collection
        public final boolean equals(@NullableDecl Object obj) {
            if (obj == this) {
                return true;
            }
            b();
            return this.f31501b.equals(obj);
        }

        @Override // java.util.Collection
        public final int hashCode() {
            b();
            return this.f31501b.hashCode();
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable
        public final Iterator<V> iterator() {
            b();
            return new a();
        }

        @Override // java.util.AbstractCollection, java.util.Collection
        public final boolean remove(Object obj) {
            b();
            boolean zRemove = this.f31501b.remove(obj);
            if (zRemove) {
                e.this.f31479e--;
                d();
            }
            return zRemove;
        }

        @Override // java.util.AbstractCollection, java.util.Collection
        public final boolean removeAll(Collection<?> collection) {
            if (collection.isEmpty()) {
                return false;
            }
            int size = size();
            boolean zRemoveAll = this.f31501b.removeAll(collection);
            if (zRemoveAll) {
                int size2 = this.f31501b.size();
                e eVar = e.this;
                eVar.f31479e = (size2 - size) + eVar.f31479e;
                d();
            }
            return zRemoveAll;
        }

        @Override // java.util.AbstractCollection, java.util.Collection
        public final boolean retainAll(Collection<?> collection) {
            collection.getClass();
            int size = size();
            boolean zRetainAll = this.f31501b.retainAll(collection);
            if (zRetainAll) {
                int size2 = this.f31501b.size();
                e eVar = e.this;
                eVar.f31479e = (size2 - size) + eVar.f31479e;
                d();
            }
            return zRetainAll;
        }

        @Override // java.util.AbstractCollection, java.util.Collection
        public final int size() {
            b();
            return this.f31501b.size();
        }

        @Override // java.util.AbstractCollection
        public final String toString() {
            b();
            return this.f31501b.toString();
        }
    }

    public class j extends e<K, V>.i implements List<V> {

        public class a extends e<K, V>.i.a implements ListIterator<V> {
            public a() {
                super();
            }

            public a(int i10) {
                super(j.this, ((List) j.this.f31501b).listIterator(i10));
            }

            @Override // java.util.ListIterator
            public final void add(V v3) {
                j jVar = j.this;
                boolean zIsEmpty = jVar.isEmpty();
                b().add(v3);
                e.this.f31479e++;
                if (zIsEmpty) {
                    jVar.a();
                }
            }

            public final ListIterator<V> b() {
                a();
                return (ListIterator) this.f31505a;
            }

            @Override // java.util.ListIterator
            public final boolean hasPrevious() {
                return b().hasPrevious();
            }

            @Override // java.util.ListIterator
            public final int nextIndex() {
                return b().nextIndex();
            }

            @Override // java.util.ListIterator
            public final V previous() {
                return b().previous();
            }

            @Override // java.util.ListIterator
            public final int previousIndex() {
                return b().previousIndex();
            }

            @Override // java.util.ListIterator
            public final void set(V v3) {
                b().set(v3);
            }
        }

        public j(K k10, @NullableDecl List<V> list, e<K, V>.i iVar) {
            super(k10, list, iVar);
        }

        @Override // java.util.List
        public final void add(int i10, V v3) {
            b();
            boolean zIsEmpty = this.f31501b.isEmpty();
            ((List) this.f31501b).add(i10, v3);
            e.this.f31479e++;
            if (zIsEmpty) {
                a();
            }
        }

        @Override // java.util.List
        public final boolean addAll(int i10, Collection<? extends V> collection) {
            if (collection.isEmpty()) {
                return false;
            }
            int size = size();
            boolean zAddAll = ((List) this.f31501b).addAll(i10, collection);
            if (zAddAll) {
                int size2 = this.f31501b.size();
                e eVar = e.this;
                eVar.f31479e = (size2 - size) + eVar.f31479e;
                if (size == 0) {
                    a();
                }
            }
            return zAddAll;
        }

        @Override // java.util.List
        public final V get(int i10) {
            b();
            return (V) ((List) this.f31501b).get(i10);
        }

        @Override // java.util.List
        public final int indexOf(Object obj) {
            b();
            return ((List) this.f31501b).indexOf(obj);
        }

        @Override // java.util.List
        public final int lastIndexOf(Object obj) {
            b();
            return ((List) this.f31501b).lastIndexOf(obj);
        }

        @Override // java.util.List
        public final ListIterator<V> listIterator() {
            b();
            return new a();
        }

        @Override // java.util.List
        public final ListIterator<V> listIterator(int i10) {
            b();
            return new a(i10);
        }

        @Override // java.util.List
        public final V remove(int i10) {
            b();
            V v3 = (V) ((List) this.f31501b).remove(i10);
            e.this.f31479e--;
            d();
            return v3;
        }

        @Override // java.util.List
        public final V set(int i10, V v3) {
            b();
            return (V) ((List) this.f31501b).set(i10, v3);
        }

        @Override // java.util.List
        public final List<V> subList(int i10, int i11) {
            b();
            List listSubList = ((List) this.f31501b).subList(i10, i11);
            e<K, V>.i iVar = this.f31502c;
            if (iVar == null) {
                iVar = this;
            }
            boolean z10 = listSubList instanceof RandomAccess;
            e eVar = e.this;
            K k10 = this.f31500a;
            return z10 ? new f(k10, listSubList, iVar) : new j(k10, listSubList, iVar);
        }
    }

    public final void p() {
        Map<K, Collection<V>> map = this.f31478d;
        Iterator<Collection<V>> it = map.values().iterator();
        while (it.hasNext()) {
            it.next().clear();
        }
        map.clear();
        this.f31479e = 0;
    }
}
