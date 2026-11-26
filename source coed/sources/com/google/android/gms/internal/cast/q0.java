package com.google.android.gms.internal.cast;

import javax.annotation.CheckForNull;

/* JADX INFO: loaded from: classes.dex */
public final class q0 extends r0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final transient int f11117c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final transient int f11118d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ r0 f11119e;

    public q0(r0 r0Var, int i10, int i11) {
        this.f11119e = r0Var;
        this.f11117c = i10;
        this.f11118d = i11;
    }

    @Override // java.util.List
    public final Object get(int i10) {
        r1.b(i10, this.f11118d);
        return this.f11119e.get(i10 + this.f11117c);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final int size() {
        return this.f11118d;
    }

    @Override // com.google.android.gms.internal.cast.o0
    public final int u() {
        return this.f11119e.v() + this.f11117c + this.f11118d;
    }

    @Override // com.google.android.gms.internal.cast.o0
    public final int v() {
        return this.f11119e.v() + this.f11117c;
    }

    @Override // com.google.android.gms.internal.cast.o0
    @CheckForNull
    public final Object[] x() {
        return this.f11119e.x();
    }

    @Override // com.google.android.gms.internal.cast.r0, java.util.List
    /* JADX INFO: renamed from: y, reason: merged with bridge method [inline-methods] */
    public final r0 subList(int i10, int i11) {
        r1.c(i10, i11, this.f11118d);
        int i12 = this.f11117c;
        return this.f11119e.subList(i10 + i12, i11 + i12);
    }
}
