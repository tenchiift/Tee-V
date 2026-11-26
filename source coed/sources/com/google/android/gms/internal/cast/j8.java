package com.google.android.gms.internal.cast;

import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class j8 implements Iterator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Iterator<String> f11041a;

    public j8(k8 k8Var) {
        this.f11041a = k8Var.f11056a.iterator();
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.f11041a.hasNext();
    }

    @Override // java.util.Iterator
    public final /* bridge */ /* synthetic */ Object next() {
        return this.f11041a.next();
    }

    @Override // java.util.Iterator
    public final void remove() {
        throw new UnsupportedOperationException();
    }
}
