package com.google.android.gms.internal.cast;

import java.io.IOException;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class u7 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Class<?> f11202a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final f8<?, ?> f11203b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final f8<?, ?> f11204c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final h8 f11205d;

    static {
        Class<?> cls;
        try {
            cls = Class.forName("com.google.protobuf.GeneratedMessage");
        } catch (Throwable unused) {
            cls = null;
        }
        f11202a = cls;
        f11203b = r(false);
        f11204c = r(true);
        f11205d = new h8();
    }

    public static int A(int i10, Object obj, t7 t7Var) {
        if (obj instanceof r6) {
            return androidx.appcompat.app.t.a(0, 0, x5.a(i10 << 3));
        }
        int iA = x5.a(i10 << 3);
        n5 n5Var = (n5) ((i7) obj);
        int iB = n5Var.b();
        if (iB == -1) {
            iB = t7Var.d(n5Var);
            n5Var.c(iB);
        }
        return androidx.appcompat.app.t.a(iB, iB, iA);
    }

    public static int B(int i10, List<?> list, t7 t7Var) {
        int size = list.size();
        if (size == 0) {
            return 0;
        }
        int iF = x5.f(i10) * size;
        for (int i11 = 0; i11 < size; i11++) {
            Object obj = list.get(i11);
            if (obj instanceof r6) {
                iF = androidx.appcompat.app.t.a(0, 0, iF);
            } else {
                n5 n5Var = (n5) ((i7) obj);
                int iB = n5Var.b();
                if (iB == -1) {
                    iB = t7Var.d(n5Var);
                    n5Var.c(iB);
                }
                iF = androidx.appcompat.app.t.a(iB, iB, iF);
            }
        }
        return iF;
    }

    public static int C(List<Integer> list) {
        int size = list.size();
        int i10 = 0;
        if (size == 0) {
            return 0;
        }
        if (!(list instanceof j6)) {
            int iA = 0;
            while (i10 < size) {
                int iIntValue = list.get(i10).intValue();
                iA += x5.a((iIntValue >> 31) ^ (iIntValue + iIntValue));
                i10++;
            }
            return iA;
        }
        j6 j6Var = (j6) list;
        int iA2 = 0;
        while (i10 < size) {
            j6Var.e(i10);
            int i11 = j6Var.f11039b[i10];
            iA2 += x5.a((i11 >> 31) ^ (i11 + i11));
            i10++;
        }
        return iA2;
    }

    public static int D(List<Long> list) {
        int size = list.size();
        int i10 = 0;
        if (size == 0) {
            return 0;
        }
        if (!(list instanceof x6)) {
            int iB = 0;
            while (i10 < size) {
                long jLongValue = list.get(i10).longValue();
                iB += x5.b((jLongValue >> 63) ^ (jLongValue + jLongValue));
                i10++;
            }
            return iB;
        }
        x6 x6Var = (x6) list;
        int iB2 = 0;
        while (i10 < size) {
            x6Var.d(i10);
            long j = x6Var.f11228b[i10];
            iB2 += x5.b((j >> 63) ^ (j + j));
            i10++;
        }
        return iB2;
    }

    public static int E(int i10, List<?> list) {
        int size = list.size();
        int i11 = 0;
        if (size == 0) {
            return 0;
        }
        int iF = x5.f(i10) * size;
        if (!(list instanceof t6)) {
            while (i11 < size) {
                Object obj = list.get(i11);
                if (obj instanceof u5) {
                    int iU = ((u5) obj).u();
                    iF = androidx.appcompat.app.t.a(iU, iU, iF);
                } else {
                    iF = x5.e((String) obj) + iF;
                }
                i11++;
            }
            return iF;
        }
        t6 t6Var = (t6) list;
        while (i11 < size) {
            Object objR = t6Var.r(i11);
            if (objR instanceof u5) {
                int iU2 = ((u5) objR).u();
                iF = androidx.appcompat.app.t.a(iU2, iU2, iF);
            } else {
                iF = x5.e((String) objR) + iF;
            }
            i11++;
        }
        return iF;
    }

    public static int F(List<Integer> list) {
        int size = list.size();
        int i10 = 0;
        if (size == 0) {
            return 0;
        }
        if (!(list instanceof j6)) {
            int iA = 0;
            while (i10 < size) {
                iA += x5.a(list.get(i10).intValue());
                i10++;
            }
            return iA;
        }
        j6 j6Var = (j6) list;
        int iA2 = 0;
        while (i10 < size) {
            j6Var.e(i10);
            iA2 += x5.a(j6Var.f11039b[i10]);
            i10++;
        }
        return iA2;
    }

    public static int G(List<Long> list) {
        int size = list.size();
        int i10 = 0;
        if (size == 0) {
            return 0;
        }
        if (!(list instanceof x6)) {
            int iB = 0;
            while (i10 < size) {
                iB += x5.b(list.get(i10).longValue());
                i10++;
            }
            return iB;
        }
        x6 x6Var = (x6) list;
        int iB2 = 0;
        while (i10 < size) {
            x6Var.d(i10);
            iB2 += x5.b(x6Var.f11228b[i10]);
            i10++;
        }
        return iB2;
    }

    public static boolean a(Object obj, Object obj2) {
        if (obj != obj2) {
            return obj != null && obj.equals(obj2);
        }
        return true;
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public static void b(int i10, List<Boolean> list, y5 y5Var, boolean z10) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        v5 v5Var = y5Var.f11239a;
        int i11 = 0;
        if (!z10) {
            while (i11 < list.size()) {
                v5Var.i(i10, list.get(i11).booleanValue());
                i11++;
            }
            return;
        }
        v5Var.r(i10, 2);
        int i12 = 0;
        for (int i13 = 0; i13 < list.size(); i13++) {
            list.get(i13).getClass();
            i12++;
        }
        v5Var.t(i12);
        while (i11 < list.size()) {
            v5Var.g(list.get(i11).booleanValue() ? (byte) 1 : (byte) 0);
            i11++;
        }
    }

    public static void c(int i10, List<u5> list, y5 y5Var) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        y5Var.getClass();
        for (int i11 = 0; i11 < list.size(); i11++) {
            y5Var.f11239a.j(i10, list.get(i11));
        }
    }

    public static void d(int i10, List<Double> list, y5 y5Var, boolean z10) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        v5 v5Var = y5Var.f11239a;
        int i11 = 0;
        if (!z10) {
            while (i11 < list.size()) {
                v5Var.m(i10, Double.doubleToRawLongBits(list.get(i11).doubleValue()));
                i11++;
            }
            return;
        }
        v5Var.r(i10, 2);
        int i12 = 0;
        for (int i13 = 0; i13 < list.size(); i13++) {
            list.get(i13).getClass();
            i12 += 8;
        }
        v5Var.t(i12);
        while (i11 < list.size()) {
            v5Var.n(Double.doubleToRawLongBits(list.get(i11).doubleValue()));
            i11++;
        }
    }

    public static void e(int i10, List<Integer> list, y5 y5Var, boolean z10) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        v5 v5Var = y5Var.f11239a;
        int i11 = 0;
        if (!z10) {
            while (i11 < list.size()) {
                v5Var.o(i10, list.get(i11).intValue());
                i11++;
            }
            return;
        }
        v5Var.r(i10, 2);
        int iD = 0;
        for (int i12 = 0; i12 < list.size(); i12++) {
            iD += x5.d(list.get(i12).intValue());
        }
        v5Var.t(iD);
        while (i11 < list.size()) {
            v5Var.p(list.get(i11).intValue());
            i11++;
        }
    }

    public static void f(int i10, List<Integer> list, y5 y5Var, boolean z10) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        v5 v5Var = y5Var.f11239a;
        int i11 = 0;
        if (!z10) {
            while (i11 < list.size()) {
                v5Var.k(i10, list.get(i11).intValue());
                i11++;
            }
            return;
        }
        v5Var.r(i10, 2);
        int i12 = 0;
        for (int i13 = 0; i13 < list.size(); i13++) {
            list.get(i13).getClass();
            i12 += 4;
        }
        v5Var.t(i12);
        while (i11 < list.size()) {
            v5Var.l(list.get(i11).intValue());
            i11++;
        }
    }

    public static void g(int i10, List<Long> list, y5 y5Var, boolean z10) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        v5 v5Var = y5Var.f11239a;
        int i11 = 0;
        if (!z10) {
            while (i11 < list.size()) {
                v5Var.m(i10, list.get(i11).longValue());
                i11++;
            }
            return;
        }
        v5Var.r(i10, 2);
        int i12 = 0;
        for (int i13 = 0; i13 < list.size(); i13++) {
            list.get(i13).getClass();
            i12 += 8;
        }
        v5Var.t(i12);
        while (i11 < list.size()) {
            v5Var.n(list.get(i11).longValue());
            i11++;
        }
    }

    public static void h(int i10, List<Float> list, y5 y5Var, boolean z10) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        v5 v5Var = y5Var.f11239a;
        int i11 = 0;
        if (!z10) {
            while (i11 < list.size()) {
                v5Var.k(i10, Float.floatToRawIntBits(list.get(i11).floatValue()));
                i11++;
            }
            return;
        }
        v5Var.r(i10, 2);
        int i12 = 0;
        for (int i13 = 0; i13 < list.size(); i13++) {
            list.get(i13).getClass();
            i12 += 4;
        }
        v5Var.t(i12);
        while (i11 < list.size()) {
            v5Var.l(Float.floatToRawIntBits(list.get(i11).floatValue()));
            i11++;
        }
    }

    public static void i(int i10, List<Integer> list, y5 y5Var, boolean z10) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        v5 v5Var = y5Var.f11239a;
        int i11 = 0;
        if (!z10) {
            while (i11 < list.size()) {
                v5Var.o(i10, list.get(i11).intValue());
                i11++;
            }
            return;
        }
        v5Var.r(i10, 2);
        int iD = 0;
        for (int i12 = 0; i12 < list.size(); i12++) {
            iD += x5.d(list.get(i12).intValue());
        }
        v5Var.t(iD);
        while (i11 < list.size()) {
            v5Var.p(list.get(i11).intValue());
            i11++;
        }
    }

    public static void j(int i10, List<Long> list, y5 y5Var, boolean z10) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        v5 v5Var = y5Var.f11239a;
        int i11 = 0;
        if (!z10) {
            while (i11 < list.size()) {
                v5Var.u(i10, list.get(i11).longValue());
                i11++;
            }
            return;
        }
        v5Var.r(i10, 2);
        int iB = 0;
        for (int i12 = 0; i12 < list.size(); i12++) {
            iB += x5.b(list.get(i12).longValue());
        }
        v5Var.t(iB);
        while (i11 < list.size()) {
            v5Var.v(list.get(i11).longValue());
            i11++;
        }
    }

    public static void k(int i10, List<Integer> list, y5 y5Var, boolean z10) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        v5 v5Var = y5Var.f11239a;
        int i11 = 0;
        if (!z10) {
            while (i11 < list.size()) {
                v5Var.k(i10, list.get(i11).intValue());
                i11++;
            }
            return;
        }
        v5Var.r(i10, 2);
        int i12 = 0;
        for (int i13 = 0; i13 < list.size(); i13++) {
            list.get(i13).getClass();
            i12 += 4;
        }
        v5Var.t(i12);
        while (i11 < list.size()) {
            v5Var.l(list.get(i11).intValue());
            i11++;
        }
    }

    public static void l(int i10, List<Long> list, y5 y5Var, boolean z10) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        v5 v5Var = y5Var.f11239a;
        int i11 = 0;
        if (!z10) {
            while (i11 < list.size()) {
                v5Var.m(i10, list.get(i11).longValue());
                i11++;
            }
            return;
        }
        v5Var.r(i10, 2);
        int i12 = 0;
        for (int i13 = 0; i13 < list.size(); i13++) {
            list.get(i13).getClass();
            i12 += 8;
        }
        v5Var.t(i12);
        while (i11 < list.size()) {
            v5Var.n(list.get(i11).longValue());
            i11++;
        }
    }

    public static void m(int i10, List<Integer> list, y5 y5Var, boolean z10) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        v5 v5Var = y5Var.f11239a;
        int i11 = 0;
        if (!z10) {
            while (i11 < list.size()) {
                int iIntValue = list.get(i11).intValue();
                v5Var.s(i10, (iIntValue >> 31) ^ (iIntValue + iIntValue));
                i11++;
            }
            return;
        }
        v5Var.r(i10, 2);
        int iA = 0;
        for (int i12 = 0; i12 < list.size(); i12++) {
            int iIntValue2 = list.get(i12).intValue();
            iA += x5.a((iIntValue2 >> 31) ^ (iIntValue2 + iIntValue2));
        }
        v5Var.t(iA);
        while (i11 < list.size()) {
            int iIntValue3 = list.get(i11).intValue();
            v5Var.t((iIntValue3 >> 31) ^ (iIntValue3 + iIntValue3));
            i11++;
        }
    }

    public static void n(int i10, List<Long> list, y5 y5Var, boolean z10) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        v5 v5Var = y5Var.f11239a;
        int i11 = 0;
        if (!z10) {
            while (i11 < list.size()) {
                long jLongValue = list.get(i11).longValue();
                v5Var.u(i10, (jLongValue >> 63) ^ (jLongValue + jLongValue));
                i11++;
            }
            return;
        }
        v5Var.r(i10, 2);
        int iB = 0;
        for (int i12 = 0; i12 < list.size(); i12++) {
            long jLongValue2 = list.get(i12).longValue();
            iB += x5.b((jLongValue2 >> 63) ^ (jLongValue2 + jLongValue2));
        }
        v5Var.t(iB);
        while (i11 < list.size()) {
            long jLongValue3 = list.get(i11).longValue();
            v5Var.v((jLongValue3 >> 63) ^ (jLongValue3 + jLongValue3));
            i11++;
        }
    }

    public static void o(int i10, List<String> list, y5 y5Var) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        v5 v5Var = y5Var.f11239a;
        int i11 = 0;
        if (!(list instanceof t6)) {
            while (i11 < list.size()) {
                v5Var.q(i10, list.get(i11));
                i11++;
            }
            return;
        }
        t6 t6Var = (t6) list;
        while (i11 < list.size()) {
            Object objR = t6Var.r(i11);
            if (objR instanceof String) {
                v5Var.q(i10, (String) objR);
            } else {
                v5Var.j(i10, (u5) objR);
            }
            i11++;
        }
    }

    public static void p(int i10, List<Integer> list, y5 y5Var, boolean z10) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        v5 v5Var = y5Var.f11239a;
        int i11 = 0;
        if (!z10) {
            while (i11 < list.size()) {
                v5Var.s(i10, list.get(i11).intValue());
                i11++;
            }
            return;
        }
        v5Var.r(i10, 2);
        int iA = 0;
        for (int i12 = 0; i12 < list.size(); i12++) {
            iA += x5.a(list.get(i12).intValue());
        }
        v5Var.t(iA);
        while (i11 < list.size()) {
            v5Var.t(list.get(i11).intValue());
            i11++;
        }
    }

    public static void q(int i10, List<Long> list, y5 y5Var, boolean z10) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        v5 v5Var = y5Var.f11239a;
        int i11 = 0;
        if (!z10) {
            while (i11 < list.size()) {
                v5Var.u(i10, list.get(i11).longValue());
                i11++;
            }
            return;
        }
        v5Var.r(i10, 2);
        int iB = 0;
        for (int i12 = 0; i12 < list.size(); i12++) {
            iB += x5.b(list.get(i12).longValue());
        }
        v5Var.t(iB);
        while (i11 < list.size()) {
            v5Var.v(list.get(i11).longValue());
            i11++;
        }
    }

    public static f8<?, ?> r(boolean z10) {
        Class<?> cls;
        try {
            cls = Class.forName("com.google.protobuf.UnknownFieldSetSchema");
        } catch (Throwable unused) {
            cls = null;
        }
        if (cls != null) {
            try {
                return (f8) cls.getConstructor(Boolean.TYPE).newInstance(Boolean.valueOf(z10));
            } catch (Throwable unused2) {
            }
        }
        return null;
    }

    public static int s(int i10, List<u5> list) {
        int size = list.size();
        if (size == 0) {
            return 0;
        }
        int iF = x5.f(i10) * size;
        for (int i11 = 0; i11 < list.size(); i11++) {
            int iU = list.get(i11).u();
            iF = androidx.appcompat.app.t.a(iU, iU, iF);
        }
        return iF;
    }

    public static int t(List<Integer> list) {
        int size = list.size();
        int i10 = 0;
        if (size == 0) {
            return 0;
        }
        if (!(list instanceof j6)) {
            int iD = 0;
            while (i10 < size) {
                iD += x5.d(list.get(i10).intValue());
                i10++;
            }
            return iD;
        }
        j6 j6Var = (j6) list;
        int iD2 = 0;
        while (i10 < size) {
            j6Var.e(i10);
            iD2 += x5.d(j6Var.f11039b[i10]);
            i10++;
        }
        return iD2;
    }

    public static int u(int i10, List list) {
        int size = list.size();
        if (size == 0) {
            return 0;
        }
        return (x5.a(i10 << 3) + 4) * size;
    }

    public static int v(List<?> list) {
        return list.size() * 4;
    }

    public static int w(int i10, List list) {
        int size = list.size();
        if (size == 0) {
            return 0;
        }
        return (x5.a(i10 << 3) + 8) * size;
    }

    public static int x(List<?> list) {
        return list.size() * 8;
    }

    public static int y(List<Integer> list) {
        int size = list.size();
        int i10 = 0;
        if (size == 0) {
            return 0;
        }
        if (!(list instanceof j6)) {
            int iD = 0;
            while (i10 < size) {
                iD += x5.d(list.get(i10).intValue());
                i10++;
            }
            return iD;
        }
        j6 j6Var = (j6) list;
        int iD2 = 0;
        while (i10 < size) {
            j6Var.e(i10);
            iD2 += x5.d(j6Var.f11039b[i10]);
            i10++;
        }
        return iD2;
    }

    public static int z(List<Long> list) {
        int size = list.size();
        int i10 = 0;
        if (size == 0) {
            return 0;
        }
        if (!(list instanceof x6)) {
            int iB = 0;
            while (i10 < size) {
                iB += x5.b(list.get(i10).longValue());
                i10++;
            }
            return iB;
        }
        x6 x6Var = (x6) list;
        int iB2 = 0;
        while (i10 < size) {
            x6Var.d(i10);
            iB2 += x5.b(x6Var.f11228b[i10]);
            i10++;
        }
        return iB2;
    }
}
