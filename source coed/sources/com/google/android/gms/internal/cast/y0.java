package com.google.android.gms.internal.cast;

import java.util.Iterator;
import javax.annotation.CheckForNull;

/* JADX INFO: loaded from: classes.dex */
public final class y0 extends t0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final transient z0 f11233c;

    public y0(z0 z0Var) {
        this.f11233c = z0Var;
    }

    @Override // com.google.android.gms.internal.cast.o0
    public final int a(Object[] objArr) {
        return this.f11233c.a(objArr);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final boolean contains(@CheckForNull Object obj) {
        return false;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
    public final /* synthetic */ Iterator iterator() {
        return this.f11233c.listIterator(0);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final int size() {
        return 0;
    }
}
