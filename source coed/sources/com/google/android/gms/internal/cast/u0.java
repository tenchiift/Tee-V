package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class u0 extends r0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final u0 f11194e = new u0(0, new Object[0]);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final transient Object[] f11195c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final transient int f11196d;

    public u0(int i10, Object[] objArr) {
        this.f11195c = objArr;
        this.f11196d = i10;
    }

    @Override // com.google.android.gms.internal.cast.r0, com.google.android.gms.internal.cast.o0
    public final int a(Object[] objArr) {
        Object[] objArr2 = this.f11195c;
        int i10 = this.f11196d;
        System.arraycopy(objArr2, 0, objArr, 0, i10);
        return i10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.util.List
    public final E get(int i10) {
        r1.b(i10, this.f11196d);
        E e10 = this.f11195c[i10];
        e10.getClass();
        return e10;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final int size() {
        return this.f11196d;
    }

    @Override // com.google.android.gms.internal.cast.o0
    public final int u() {
        return this.f11196d;
    }

    @Override // com.google.android.gms.internal.cast.o0
    public final int v() {
        return 0;
    }

    @Override // com.google.android.gms.internal.cast.o0
    public final Object[] x() {
        return this.f11195c;
    }
}
