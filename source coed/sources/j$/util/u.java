package j$.util;

import java.io.Serializable;
import java.util.function.BiConsumer;
import java.util.function.BiFunction;
import java.util.function.Function;

/* JADX INFO: loaded from: classes2.dex */
public final class u implements java.util.Map, Serializable, Map {
    private static final long serialVersionUID = -1034234728574286014L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final java.util.Map f25424a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public transient java.util.Set f25425b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public transient t f25426c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public transient java.util.Collection f25427d;

    public u(java.util.Map map) {
        map.getClass();
        this.f25424a = map;
    }

    @Override // java.util.Map
    public final void clear() {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Map, j$.util.Map
    public final Object compute(Object obj, BiFunction biFunction) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Map, j$.util.Map
    public final Object computeIfAbsent(Object obj, Function function) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Map, j$.util.Map
    public final Object computeIfPresent(Object obj, BiFunction biFunction) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Map
    public final boolean containsKey(Object obj) {
        return this.f25424a.containsKey(obj);
    }

    @Override // java.util.Map
    public final boolean containsValue(Object obj) {
        return this.f25424a.containsValue(obj);
    }

    @Override // java.util.Map
    public final java.util.Set entrySet() {
        if (this.f25426c == null) {
            this.f25426c = new t(this.f25424a.entrySet());
        }
        return this.f25426c;
    }

    @Override // java.util.Map
    public final boolean equals(Object obj) {
        return obj == this || this.f25424a.equals(obj);
    }

    @Override // java.util.Map, j$.util.Map
    public final void forEach(BiConsumer biConsumer) {
        Map.EL.a(this.f25424a, biConsumer);
    }

    @Override // java.util.Map
    public final Object get(Object obj) {
        return this.f25424a.get(obj);
    }

    @Override // java.util.Map, j$.util.Map
    public final Object getOrDefault(Object obj, Object obj2) {
        return Map.EL.getOrDefault(this.f25424a, obj, obj2);
    }

    @Override // java.util.Map
    public final int hashCode() {
        return this.f25424a.hashCode();
    }

    @Override // java.util.Map
    public final boolean isEmpty() {
        return this.f25424a.isEmpty();
    }

    @Override // java.util.Map
    public final java.util.Set keySet() {
        if (this.f25425b == null) {
            this.f25425b = DesugarCollections.unmodifiableSet(this.f25424a.keySet());
        }
        return this.f25425b;
    }

    @Override // java.util.Map, j$.util.Map
    public final Object merge(Object obj, Object obj2, BiFunction biFunction) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Map
    public final Object put(Object obj, Object obj2) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Map
    public final void putAll(java.util.Map map) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Map, j$.util.Map
    public final Object putIfAbsent(Object obj, Object obj2) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Map
    public final Object remove(Object obj) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Map, j$.util.Map
    public final boolean remove(Object obj, Object obj2) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Map, j$.util.Map
    public final Object replace(Object obj, Object obj2) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Map, j$.util.Map
    public final boolean replace(Object obj, Object obj2, Object obj3) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Map, j$.util.Map
    public final void replaceAll(BiFunction biFunction) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Map
    public final int size() {
        return this.f25424a.size();
    }

    public final String toString() {
        return this.f25424a.toString();
    }

    @Override // java.util.Map
    public final java.util.Collection values() {
        if (this.f25427d == null) {
            this.f25427d = DesugarCollections.unmodifiableCollection(this.f25424a.values());
        }
        return this.f25427d;
    }
}
