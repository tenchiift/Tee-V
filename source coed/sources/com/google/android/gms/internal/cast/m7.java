package com.google.android.gms.internal.cast;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class m7 implements t7 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final i7 f11078a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final f8<?, ?> f11079b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f11080c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final z5<?> f11081d;

    public m7(f8<?, ?> f8Var, z5<?> z5Var, i7 i7Var) {
        this.f11079b = f8Var;
        this.f11080c = z5Var.c(i7Var);
        this.f11081d = z5Var;
        this.f11078a = i7Var;
    }

    @Override // com.google.android.gms.internal.cast.t7
    public final boolean a(T t10) {
        this.f11081d.a(t10);
        throw null;
    }

    @Override // com.google.android.gms.internal.cast.t7
    public final void b(T t10) {
        this.f11079b.e(t10);
        this.f11081d.b(t10);
        throw null;
    }

    @Override // com.google.android.gms.internal.cast.t7
    public final void c(T t10, y5 y5Var) throws IOException {
        this.f11081d.a(t10);
        throw null;
    }

    @Override // com.google.android.gms.internal.cast.t7
    public final int d(T t10) {
        f8<?, ?> f8Var = this.f11079b;
        int iB = f8Var.b(f8Var.c(t10));
        if (!this.f11080c) {
            return iB;
        }
        this.f11081d.a(t10);
        throw null;
    }

    @Override // com.google.android.gms.internal.cast.t7
    public final int e(i6 i6Var) {
        this.f11079b.c(i6Var).getClass();
        if (!this.f11080c) {
            return 506991;
        }
        this.f11081d.a(i6Var);
        throw null;
    }

    @Override // com.google.android.gms.internal.cast.t7
    public final boolean f(i6 i6Var, i6 i6Var2) {
        f8<?, ?> f8Var = this.f11079b;
        if (!f8Var.c(i6Var).equals(f8Var.c(i6Var2))) {
            return false;
        }
        if (!this.f11080c) {
            return true;
        }
        this.f11081d.a(i6Var);
        throw null;
    }

    @Override // com.google.android.gms.internal.cast.t7
    public final void g(i6 i6Var, i6 i6Var2) {
        Class<?> cls = u7.f11202a;
        f8<?, ?> f8Var = this.f11079b;
        f8Var.f(i6Var, f8Var.d(f8Var.c(i6Var), f8Var.c(i6Var2)));
        if (this.f11080c) {
            this.f11081d.a(i6Var2);
            throw null;
        }
    }
}
