package com.google.android.gms.internal.cast;

import java.util.Iterator;
import java.util.Map;
import javax.annotation.CheckForNull;

/* JADX INFO: loaded from: classes.dex */
public final class w0 extends t0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final transient Object[] f11214c;

    public w0(Object[] objArr) {
        this.f11214c = objArr;
    }

    @Override // com.google.android.gms.internal.cast.o0
    public final int a(Object[] objArr) {
        r0 v0Var = this.f11179b;
        if (v0Var == null) {
            v0Var = new v0(this);
            this.f11179b = v0Var;
        }
        return v0Var.a(objArr);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final boolean contains(@CheckForNull Object obj) {
        if (obj instanceof Map.Entry) {
            Map.Entry entry = (Map.Entry) obj;
            entry.getKey();
            Object value = entry.getValue();
            if (value != null && value.equals(null)) {
                return true;
            }
        }
        return false;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
    public final Iterator iterator() {
        r0 v0Var = this.f11179b;
        if (v0Var == null) {
            v0Var = new v0(this);
            this.f11179b = v0Var;
        }
        return v0Var.listIterator(0);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final int size() {
        return 0;
    }
}
