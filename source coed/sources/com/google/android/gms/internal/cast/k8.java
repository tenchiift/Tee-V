package com.google.android.gms.internal.cast;

import j$.util.DesugarCollections;
import java.util.AbstractList;
import java.util.Iterator;
import java.util.List;
import java.util.ListIterator;
import java.util.RandomAccess;

/* JADX INFO: loaded from: classes.dex */
public final class k8 extends AbstractList implements RandomAccess, t6 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final s6 f11056a;

    public k8(s6 s6Var) {
        this.f11056a = s6Var;
    }

    @Override // java.util.AbstractList, java.util.List
    public final /* bridge */ /* synthetic */ Object get(int i10) {
        return this.f11056a.get(i10);
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.List
    public final Iterator<String> iterator() {
        return new j8(this);
    }

    @Override // java.util.AbstractList, java.util.List
    public final ListIterator<String> listIterator(int i10) {
        return new i8(this, i10);
    }

    @Override // com.google.android.gms.internal.cast.t6
    public final t6 p() {
        return this;
    }

    @Override // com.google.android.gms.internal.cast.t6
    public final List<?> q() {
        return DesugarCollections.unmodifiableList(this.f11056a.f11170b);
    }

    @Override // com.google.android.gms.internal.cast.t6
    public final Object r(int i10) {
        return this.f11056a.f11170b.get(i10);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final int size() {
        return this.f11056a.size();
    }
}
