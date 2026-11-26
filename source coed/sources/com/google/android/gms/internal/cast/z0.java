package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class z0 extends r0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final transient Object[] f11245c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final transient int f11246d;

    public z0(int i10, Object[] objArr) {
        this.f11245c = objArr;
        this.f11246d = i10;
    }

    @Override // java.util.List
    public final Object get(int i10) {
        r1.b(i10, 0);
        Object obj = this.f11245c[i10 + i10 + this.f11246d];
        obj.getClass();
        return obj;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final int size() {
        return 0;
    }
}
