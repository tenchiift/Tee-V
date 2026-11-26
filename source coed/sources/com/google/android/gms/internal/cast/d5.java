package com.google.android.gms.internal.cast;

import javax.annotation.CheckForNull;

/* JADX INFO: loaded from: classes.dex */
public final class d5 extends x4 {
    @Override // com.google.android.gms.internal.cast.x4
    public final void a(j5 j5Var, @CheckForNull j5 j5Var2) {
        j5Var.f11037b = j5Var2;
    }

    @Override // com.google.android.gms.internal.cast.x4
    public final void b(j5 j5Var, Thread thread) {
        j5Var.f11036a = thread;
    }

    @Override // com.google.android.gms.internal.cast.x4
    public final boolean c(k5<?> k5Var, @CheckForNull a5 a5Var, a5 a5Var2) {
        synchronized (k5Var) {
            try {
                if (k5Var.f11054b != a5Var) {
                    return false;
                }
                k5Var.f11054b = a5Var2;
                return true;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.google.android.gms.internal.cast.x4
    public final boolean d(k5<?> k5Var, @CheckForNull Object obj, Object obj2) {
        synchronized (k5Var) {
            try {
                if (k5Var.f11053a != obj) {
                    return false;
                }
                k5Var.f11053a = obj2;
                return true;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.google.android.gms.internal.cast.x4
    public final boolean e(k5<?> k5Var, @CheckForNull j5 j5Var, @CheckForNull j5 j5Var2) {
        synchronized (k5Var) {
            try {
                if (k5Var.f11055c != j5Var) {
                    return false;
                }
                k5Var.f11055c = j5Var2;
                return true;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
