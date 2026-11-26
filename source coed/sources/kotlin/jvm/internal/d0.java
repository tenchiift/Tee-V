package kotlin.jvm.internal;

import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public final class d0 {
    public static List a(Object obj) {
        if ((obj instanceof qc.a) && !(obj instanceof qc.c)) {
            d(obj, "kotlin.collections.MutableList");
            throw null;
        }
        try {
            return (List) obj;
        } catch (ClassCastException e10) {
            l.c(e10, d0.class.getName());
            throw e10;
        }
    }

    public static void b(int i10, Object obj) {
        if (obj == null || c(i10, obj)) {
            return;
        }
        d(obj, "kotlin.jvm.functions.Function" + i10);
        throw null;
    }

    public static boolean c(int i10, Object obj) {
        int arity;
        if (obj instanceof cc.a) {
            if (obj instanceof i) {
                arity = ((i) obj).getArity();
            } else if (obj instanceof pc.a) {
                arity = 0;
            } else if (obj instanceof pc.l) {
                arity = 1;
            } else if (obj instanceof pc.p) {
                arity = 2;
            } else if (obj instanceof pc.q) {
                arity = 3;
            } else if (obj instanceof pc.r) {
                arity = 4;
            } else if (obj instanceof pc.s) {
                arity = 5;
            } else if (obj instanceof pc.t) {
                arity = 6;
            } else if (obj instanceof pc.u) {
                arity = 7;
            } else if (obj instanceof pc.v) {
                arity = 8;
            } else if (obj instanceof pc.w) {
                arity = 9;
            } else if (obj instanceof pc.b) {
                arity = 10;
            } else if (obj instanceof pc.c) {
                arity = 11;
            } else if (obj instanceof pc.d) {
                arity = 12;
            } else if (obj instanceof pc.e) {
                arity = 13;
            } else if (obj instanceof pc.f) {
                arity = 14;
            } else if (obj instanceof pc.g) {
                arity = 15;
            } else if (obj instanceof pc.h) {
                arity = 16;
            } else if (obj instanceof pc.i) {
                arity = 17;
            } else if (obj instanceof pc.j) {
                arity = 18;
            } else if (obj instanceof pc.k) {
                arity = 19;
            } else if (obj instanceof pc.m) {
                arity = 20;
            } else if (obj instanceof pc.n) {
                arity = 21;
            } else {
                arity = obj instanceof pc.o ? 22 : -1;
            }
            if (arity == i10) {
                return true;
            }
        }
        return false;
    }

    public static void d(Object obj, String str) {
        ClassCastException classCastException = new ClassCastException(a9.b.c(obj == null ? "null" : obj.getClass().getName(), " cannot be cast to ", str));
        l.c(classCastException, d0.class.getName());
        throw classCastException;
    }
}
