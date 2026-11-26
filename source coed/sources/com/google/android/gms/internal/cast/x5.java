package com.google.android.gms.internal.cast;

import java.util.logging.Logger;

/* JADX INFO: loaded from: classes.dex */
public abstract class x5 extends v1 {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Logger f11224d = Logger.getLogger(x5.class.getName());

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final boolean f11225e = p8.f11113e;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public y5 f11226c;

    public static int a(int i10) {
        if ((i10 & (-128)) == 0) {
            return 1;
        }
        if ((i10 & (-16384)) == 0) {
            return 2;
        }
        if (((-2097152) & i10) == 0) {
            return 3;
        }
        return (i10 & (-268435456)) == 0 ? 4 : 5;
    }

    public static int b(long j) {
        int i10;
        if (((-128) & j) == 0) {
            return 1;
        }
        if (j < 0) {
            return 10;
        }
        if (((-34359738368L) & j) != 0) {
            j >>>= 28;
            i10 = 6;
        } else {
            i10 = 2;
        }
        if (((-2097152) & j) != 0) {
            i10 += 2;
            j >>>= 14;
        }
        return (j & (-16384)) != 0 ? i10 + 1 : i10;
    }

    @Deprecated
    public static int c(int i10, i7 i7Var, t7 t7Var) {
        int iA = a(i10 << 3);
        int i11 = iA + iA;
        n5 n5Var = (n5) i7Var;
        int iB = n5Var.b();
        if (iB == -1) {
            iB = t7Var.d(n5Var);
            n5Var.c(iB);
        }
        return i11 + iB;
    }

    public static int d(int i10) {
        if (i10 >= 0) {
            return a(i10);
        }
        return 10;
    }

    public static int e(String str) {
        int length;
        try {
            length = r8.c(str);
        } catch (q8 unused) {
            length = str.getBytes(p6.f11107a).length;
        }
        return a(length) + length;
    }

    public static int f(int i10) {
        return a(i10 << 3);
    }
}
