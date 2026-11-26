package com.google.android.gms.internal.cast;

import j$.util.DesugarCollections;
import java.util.AbstractMap;
import java.util.AbstractSet;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.SortedMap;
import java.util.TreeMap;

/* JADX INFO: loaded from: classes.dex */
public class b8 extends AbstractMap {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final /* synthetic */ int f10921g = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f10922a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public List<y7> f10923b = Collections.EMPTY_LIST;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Map<K, V> f10924c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f10925d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public volatile a8 f10926e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Map<K, V> f10927f;

    public /* synthetic */ b8(int i10) {
        this.f10922a = i10;
        Map<K, V> map = Collections.EMPTY_MAP;
        this.f10924c = map;
        this.f10927f = map;
    }

    public void a() {
        if (this.f10925d) {
            return;
        }
        this.f10924c = this.f10924c.isEmpty() ? Collections.EMPTY_MAP : DesugarCollections.unmodifiableMap(this.f10924c);
        this.f10927f = this.f10927f.isEmpty() ? Collections.EMPTY_MAP : DesugarCollections.unmodifiableMap(this.f10927f);
        this.f10925d = true;
    }

    /* JADX WARN: Incorrect types in method signature: (TK;TV;)TV; */
    @Override // java.util.AbstractMap, java.util.Map
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public final Object put(Comparable comparable, Object obj) {
        f();
        int iC = c(comparable);
        if (iC >= 0) {
            return this.f10923b.get(iC).setValue(obj);
        }
        f();
        boolean zIsEmpty = this.f10923b.isEmpty();
        int i10 = this.f10922a;
        if (zIsEmpty && !(this.f10923b instanceof ArrayList)) {
            this.f10923b = new ArrayList(i10);
        }
        int i11 = -(iC + 1);
        if (i11 >= i10) {
            return e().put(comparable, obj);
        }
        if (this.f10923b.size() == i10) {
            y7 y7VarRemove = this.f10923b.remove(i10 - 1);
            e().put(y7VarRemove.f11240a, y7VarRemove.f11241b);
        }
        this.f10923b.add(i11, new y7(this, comparable, obj));
        return null;
    }

    /* JADX WARN: Incorrect types in method signature: (TK;)I */
    public final int c(Comparable comparable) {
        int size = this.f10923b.size();
        int i10 = size - 1;
        int i11 = 0;
        if (i10 >= 0) {
            int iCompareTo = comparable.compareTo(this.f10923b.get(i10).f11240a);
            if (iCompareTo > 0) {
                return -(size + 1);
            }
            if (iCompareTo == 0) {
                return i10;
            }
        }
        while (i11 <= i10) {
            int i12 = (i11 + i10) / 2;
            int iCompareTo2 = comparable.compareTo(this.f10923b.get(i12).f11240a);
            if (iCompareTo2 < 0) {
                i10 = i12 - 1;
            } else {
                if (iCompareTo2 <= 0) {
                    return i12;
                }
                i11 = i12 + 1;
            }
        }
        return -(i11 + 1);
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final void clear() {
        f();
        if (!this.f10923b.isEmpty()) {
            this.f10923b.clear();
        }
        if (this.f10924c.isEmpty()) {
            return;
        }
        this.f10924c.clear();
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final boolean containsKey(Object obj) {
        Comparable comparable = (Comparable) obj;
        return c(comparable) >= 0 || this.f10924c.containsKey(comparable);
    }

    /* JADX WARN: Type inference failed for: r6v3, types: [V, java.lang.Object] */
    public final V d(int i10) {
        f();
        ?? r10 = this.f10923b.remove(i10).f11241b;
        if (!this.f10924c.isEmpty()) {
            Iterator it = e().entrySet().iterator();
            List<y7> list = this.f10923b;
            Map.Entry entry = (Map.Entry) it.next();
            list.add(new y7(this, (Comparable) entry.getKey(), entry.getValue()));
            it.remove();
        }
        return r10;
    }

    public final SortedMap<K, V> e() {
        f();
        if (this.f10924c.isEmpty() && !(this.f10924c instanceof TreeMap)) {
            TreeMap treeMap = new TreeMap();
            this.f10924c = treeMap;
            this.f10927f = treeMap.descendingMap();
        }
        return (SortedMap) this.f10924c;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final Set<Map.Entry<K, V>> entrySet() {
        if (this.f10926e == null) {
            this.f10926e = new a8(this);
        }
        return this.f10926e;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof b8)) {
            return super.equals(obj);
        }
        b8 b8Var = (b8) obj;
        int size = size();
        if (size == b8Var.size()) {
            int size2 = this.f10923b.size();
            if (size2 != b8Var.f10923b.size()) {
                return ((AbstractSet) entrySet()).equals(b8Var.entrySet());
            }
            for (int i10 = 0; i10 < size2; i10++) {
                if (this.f10923b.get(i10).equals(b8Var.f10923b.get(i10))) {
                }
            }
            if (size2 != size) {
                return this.f10924c.equals(b8Var.f10924c);
            }
            return true;
        }
        return false;
    }

    public final void f() {
        if (this.f10925d) {
            throw new UnsupportedOperationException();
        }
    }

    /* JADX WARN: Type inference failed for: r2v2, types: [V, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r2v6, types: [V, java.lang.Object] */
    @Override // java.util.AbstractMap, java.util.Map
    public final V get(Object obj) {
        Comparable comparable = (Comparable) obj;
        int iC = c(comparable);
        return iC >= 0 ? this.f10923b.get(iC).f11241b : this.f10924c.get(comparable);
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final int hashCode() {
        int size = this.f10923b.size();
        int iHashCode = 0;
        for (int i10 = 0; i10 < size; i10++) {
            iHashCode += this.f10923b.get(i10).hashCode();
        }
        return this.f10924c.size() > 0 ? this.f10924c.hashCode() + iHashCode : iHashCode;
    }

    /* JADX WARN: Type inference failed for: r2v2, types: [V, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r2v4, types: [V, java.lang.Object] */
    @Override // java.util.AbstractMap, java.util.Map
    public final V remove(Object obj) {
        f();
        Comparable comparable = (Comparable) obj;
        int iC = c(comparable);
        if (iC >= 0) {
            return d(iC);
        }
        if (this.f10924c.isEmpty()) {
            return null;
        }
        return this.f10924c.remove(comparable);
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final int size() {
        return this.f10924c.size() + this.f10923b.size();
    }
}
