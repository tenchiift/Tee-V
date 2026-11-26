package com.google.android.gms.internal.cast;

import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.io.Serializable;
import java.util.Collection;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;
import java.util.function.BiConsumer;
import java.util.function.BiFunction;
import java.util.function.Function;
import javax.annotation.CheckForNull;

/* JADX INFO: loaded from: classes.dex */
public abstract class s0 implements Map, Serializable, j$.util.Map {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    @CheckForNull
    public transient w0 f11163a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    @CheckForNull
    public transient y0 f11164b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    @CheckForNull
    public transient z0 f11165c;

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
    public final boolean containsKey(@CheckForNull Object obj) {
        return false;
    }

    @Override // java.util.Map
    public final boolean containsValue(@CheckForNull Object obj) {
        z0 z0Var = this.f11165c;
        if (z0Var == null) {
            z0 z0Var2 = new z0(1, ((a1) this).f10887d);
            this.f11165c = z0Var2;
            z0Var = z0Var2;
        }
        return z0Var.contains(obj);
    }

    @Override // java.util.Map
    public final Set entrySet() {
        w0 w0Var = this.f11163a;
        if (w0Var != null) {
            return w0Var;
        }
        w0 w0Var2 = new w0(((a1) this).f10887d);
        this.f11163a = w0Var2;
        return w0Var2;
    }

    @Override // java.util.Map
    public final boolean equals(@CheckForNull Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof Map)) {
            return false;
        }
        return ((t0) entrySet()).equals(((Map) obj).entrySet());
    }

    @Override // java.util.Map, j$.util.Map
    public /* synthetic */ void forEach(BiConsumer biConsumer) {
        j$.util.Map.CC.$default$forEach(this, biConsumer);
    }

    @Override // java.util.Map, j$.util.Map
    @CheckForNull
    public final V getOrDefault(@CheckForNull Object obj, @CheckForNull V v3) {
        return v3;
    }

    @Override // java.util.Map
    public final int hashCode() {
        w0 w0Var = this.f11163a;
        if (w0Var == null) {
            w0 w0Var2 = new w0(((a1) this).f10887d);
            this.f11163a = w0Var2;
            w0Var = w0Var2;
        }
        Iterator it = w0Var.iterator();
        int iHashCode = 0;
        while (it.hasNext()) {
            Object next = it.next();
            iHashCode += next != null ? next.hashCode() : 0;
        }
        return iHashCode;
    }

    @Override // java.util.Map
    public final boolean isEmpty() {
        return true;
    }

    @Override // java.util.Map
    public final Set keySet() {
        y0 y0Var = this.f11164b;
        if (y0Var != null) {
            return y0Var;
        }
        y0 y0Var2 = new y0(new z0(0, ((a1) this).f10887d));
        this.f11164b = y0Var2;
        return y0Var2;
    }

    @Override // java.util.Map, j$.util.Map
    public /* synthetic */ Object merge(Object obj, Object obj2, BiFunction biFunction) {
        return j$.util.Map.CC.$default$merge(this, obj, obj2, biFunction);
    }

    @Override // java.util.Map
    @CheckForNull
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

    @Override // java.util.Map
    @CheckForNull
    @Deprecated
    public final V remove(@CheckForNull Object obj) {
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
        StringBuilder sb2 = new StringBuilder((int) Math.min(((long) 0) * 8, aw.cN));
        sb2.append('{');
        boolean z10 = true;
        for (Map.Entry entry : (w0) entrySet()) {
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
        z0 z0Var = this.f11165c;
        if (z0Var != null) {
            return z0Var;
        }
        z0 z0Var2 = new z0(1, ((a1) this).f10887d);
        this.f11165c = z0Var2;
        return z0Var2;
    }
}
