package com.google.android.gms.internal.cast;

import com.huawei.hms.framework.common.ContainerUtils;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class y7 implements Map.Entry, Comparable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Comparable f11240a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Object f11241b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ b8 f11242c;

    public y7(b8 b8Var, Comparable comparable, Object obj) {
        this.f11242c = b8Var;
        this.f11240a = comparable;
        this.f11241b = obj;
    }

    @Override // java.lang.Comparable
    public final /* bridge */ /* synthetic */ int compareTo(Object obj) {
        return this.f11240a.compareTo(((y7) obj).f11240a);
    }

    @Override // java.util.Map.Entry
    public final boolean equals(Object obj) {
        boolean zEquals;
        boolean zEquals2;
        if (obj != this) {
            if (obj instanceof Map.Entry) {
                Map.Entry entry = (Map.Entry) obj;
                Object key = entry.getKey();
                Comparable comparable = this.f11240a;
                if (comparable == null) {
                    zEquals = key == null;
                } else {
                    zEquals = comparable.equals(key);
                }
                if (zEquals) {
                    Object obj2 = this.f11241b;
                    Object value = entry.getValue();
                    if (obj2 == null) {
                        zEquals2 = value == null;
                    } else {
                        zEquals2 = obj2.equals(value);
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
    public final /* synthetic */ Object getKey() {
        return this.f11240a;
    }

    @Override // java.util.Map.Entry
    public final Object getValue() {
        return this.f11241b;
    }

    @Override // java.util.Map.Entry
    public final int hashCode() {
        Comparable comparable = this.f11240a;
        int iHashCode = comparable == null ? 0 : comparable.hashCode();
        Object obj = this.f11241b;
        return (obj != null ? obj.hashCode() : 0) ^ iHashCode;
    }

    @Override // java.util.Map.Entry
    public final Object setValue(Object obj) {
        int i10 = b8.f10921g;
        this.f11242c.f();
        Object obj2 = this.f11241b;
        this.f11241b = obj;
        return obj2;
    }

    public final String toString() {
        String strValueOf = String.valueOf(this.f11240a);
        String strValueOf2 = String.valueOf(this.f11241b);
        return androidx.appcompat.app.q.c(new StringBuilder(strValueOf.length() + 1 + strValueOf2.length()), strValueOf, ContainerUtils.KEY_VALUE_DELIMITER, strValueOf2);
    }
}
