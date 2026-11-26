package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.utils.df;

/* JADX INFO: loaded from: classes3.dex */
public abstract class tf {
    public static int A(String str) {
        Integer numA = df.a(str, 1, 1);
        if (numA != null) {
            return numA.intValue();
        }
        return 0;
    }

    public static boolean B(String str) {
        Integer numA = df.a(str, 2, 1);
        return numA != null && numA.intValue() == 1;
    }

    public static int C(String str) {
        Integer numA = df.a(str, 3, 1);
        if (numA == null) {
            return 0;
        }
        return numA.intValue();
    }

    public static boolean D(String str) {
        Integer numA = df.a(str, 1, 2);
        return numA != null && 1 == numA.intValue();
    }

    public static boolean E(String str) {
        Integer numA = df.a(str, 4, 1);
        return numA != null && numA.intValue() == 1;
    }

    public static boolean a(String str) {
        Integer numA = df.a(str, 1);
        return numA == null || 1 == numA.intValue();
    }

    public static boolean b(String str) {
        Integer numA = df.a(str, 5);
        return numA == null || 1 == numA.intValue();
    }

    public static boolean c(String str) {
        Integer numA = df.a(str, 7);
        return numA != null && 1 == numA.intValue();
    }

    public static int d(String str) {
        Integer numA = df.a(str, 17);
        if (numA == null) {
            return 2;
        }
        return numA.intValue();
    }

    public static boolean e(String str) {
        Integer numA = df.a(str, 9);
        return numA == null || 1 == numA.intValue();
    }

    public static boolean f(String str) {
        Integer numA = df.a(str, 2);
        return (numA == null || numA.intValue() == 0) ? false : true;
    }

    public static boolean g(String str) {
        Integer numA = df.a(str, 10);
        return numA != null && 1 == numA.intValue();
    }

    public static int h(String str) {
        Integer numA = df.a(str, 11);
        if (numA != null) {
            return numA.intValue();
        }
        return 2;
    }

    public static boolean i(String str) {
        Integer numA = df.a(str, 0);
        return numA == null || 1 == numA.intValue();
    }

    public static boolean j(String str) {
        Integer numA = df.a(str, 13);
        return numA == null || 1 == numA.intValue();
    }

    public static boolean k(String str) {
        Integer numA = df.a(str, 14);
        return numA != null && 1 == numA.intValue();
    }

    public static int l(String str) {
        Integer numA = df.a(str, 15);
        if (numA != null) {
            return numA.intValue();
        }
        return 1;
    }

    public static boolean m(String str) {
        Integer numA = df.a(str, 16);
        return numA == null || 1 == numA.intValue();
    }

    public static boolean n(String str) {
        Integer numA = df.a(str, 16);
        return numA != null && numA.intValue() == 0;
    }

    public static boolean o(String str) {
        Integer numA = df.a(str, 16);
        return numA != null && 2 == numA.intValue();
    }

    public static boolean p(String str) {
        Integer numA = df.a(str, 18);
        return numA != null && 1 == numA.intValue();
    }

    public static boolean q(String str) {
        Integer numA = df.a(str, 19);
        return numA != null && 1 == numA.intValue();
    }

    public static boolean r(String str) {
        Integer numA = df.a(str, 12);
        return numA != null && 1 == numA.intValue();
    }

    public static int s(String str) {
        Integer numA = df.a(str, 20);
        if (numA != null) {
            return numA.intValue();
        }
        return 1;
    }

    public static boolean t(String str) {
        Integer numA = df.a(str, 21);
        return numA != null && numA.intValue() == 0;
    }

    public static boolean u(String str) {
        Integer numA = df.a(str, 22);
        return numA != null && 1 == numA.intValue();
    }

    public static boolean v(String str) {
        Integer numA = df.a(str, 23);
        return numA == null || numA.intValue() == 0;
    }

    public static boolean w(String str) {
        Integer numA = df.a(str, 23);
        return numA != null && numA.intValue() == 1;
    }

    public static boolean x(String str) {
        Integer numA = df.a(str, 23);
        return numA != null && numA.intValue() == 2;
    }

    public static boolean y(String str) {
        Integer numA = df.a(str, 0, 2);
        return numA != null && 1 == numA.intValue();
    }

    public static int z(String str) {
        if (u(str)) {
            return 3;
        }
        Integer numA = df.a(str, 0, 2);
        if (numA == null || !(numA.intValue() == 1 || numA.intValue() == 2)) {
            return 0;
        }
        return numA.intValue();
    }
}
