package com.google.android.gms.internal.cast;

import java.io.IOException;
import java.nio.charset.Charset;

/* JADX INFO: loaded from: classes.dex */
public final class y5 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final v5 f11239a;

    public y5(v5 v5Var) {
        Charset charset = p6.f11107a;
        this.f11239a = v5Var;
        v5Var.f11226c = this;
    }

    public final void a(int i10, long j) throws IOException {
        this.f11239a.u(i10, (j >> 63) ^ (j + j));
    }

    public final void b(int i10, Object obj, t7 t7Var) throws IOException {
        v5 v5Var = this.f11239a;
        v5Var.r(i10, 3);
        t7Var.c((i7) obj, v5Var.f11226c);
        v5Var.r(i10, 4);
    }

    public final void c(int i10, Object obj, t7 t7Var) throws IOException {
        i7 i7Var = (i7) obj;
        v5 v5Var = this.f11239a;
        v5Var.t((i10 << 3) | 2);
        n5 n5Var = (n5) i7Var;
        int iB = n5Var.b();
        if (iB == -1) {
            iB = t7Var.d(n5Var);
            n5Var.c(iB);
        }
        v5Var.t(iB);
        t7Var.c(i7Var, v5Var.f11226c);
    }

    public final void d(int i10, int i11) throws IOException {
        this.f11239a.s(i10, (i11 >> 31) ^ (i11 + i11));
    }
}
