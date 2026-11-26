package com.google.android.gms.internal.cast;

import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes.dex */
public final class q5 implements Iterator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f11125a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f11126b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ u5 f11127c;

    public q5(u5 u5Var) {
        this.f11127c = u5Var;
        this.f11126b = u5Var.u();
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.f11125a < this.f11126b;
    }

    @Override // java.util.Iterator
    public final Object next() {
        int i10 = this.f11125a;
        if (i10 >= this.f11126b) {
            throw new NoSuchElementException();
        }
        this.f11125a = i10 + 1;
        return Byte.valueOf(this.f11127c.b(i10));
    }

    @Override // java.util.Iterator
    public final void remove() {
        throw new UnsupportedOperationException();
    }
}
