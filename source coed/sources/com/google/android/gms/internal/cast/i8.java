package com.google.android.gms.internal.cast;

import java.util.ListIterator;

/* JADX INFO: loaded from: classes.dex */
public final class i8 implements ListIterator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ListIterator<String> f11028a;

    public i8(k8 k8Var, int i10) {
        this.f11028a = k8Var.f11056a.listIterator(i10);
    }

    @Override // java.util.ListIterator
    public final /* synthetic */ void add(Object obj) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.ListIterator, java.util.Iterator
    public final boolean hasNext() {
        return this.f11028a.hasNext();
    }

    @Override // java.util.ListIterator
    public final boolean hasPrevious() {
        return this.f11028a.hasPrevious();
    }

    @Override // java.util.ListIterator, java.util.Iterator
    public final /* bridge */ /* synthetic */ Object next() {
        return this.f11028a.next();
    }

    @Override // java.util.ListIterator
    public final int nextIndex() {
        return this.f11028a.nextIndex();
    }

    @Override // java.util.ListIterator
    public final /* bridge */ /* synthetic */ Object previous() {
        return this.f11028a.previous();
    }

    @Override // java.util.ListIterator
    public final int previousIndex() {
        return this.f11028a.previousIndex();
    }

    @Override // java.util.ListIterator, java.util.Iterator
    public final void remove() {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.ListIterator
    public final /* synthetic */ void set(Object obj) {
        throw new UnsupportedOperationException();
    }
}
