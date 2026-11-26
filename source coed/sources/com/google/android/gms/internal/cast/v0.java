package com.google.android.gms.internal.cast;

import java.util.AbstractMap;

/* JADX INFO: loaded from: classes.dex */
public final class v0 extends r0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ w0 f11207c;

    public v0(w0 w0Var) {
        this.f11207c = w0Var;
    }

    @Override // java.util.List
    public final /* synthetic */ Object get(int i10) {
        r1.b(i10, 0);
        int i11 = i10 + i10;
        Object[] objArr = this.f11207c.f11214c;
        Object obj = objArr[i11];
        obj.getClass();
        Object obj2 = objArr[i11 + 1];
        obj2.getClass();
        return new AbstractMap.SimpleImmutableEntry(obj, obj2);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final int size() {
        return 0;
    }
}
