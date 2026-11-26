package com.huawei.hms.ads;

/* JADX INFO: loaded from: classes3.dex */
public abstract class fb {
    public static final int Code = 3;
    public static final int I = 5;
    public static final int V = 4;
    public static final int Z = 6;

    public static String Code(int i10) {
        if (i10 == 3) {
            return "D";
        }
        if (i10 == 4) {
            return "I";
        }
        if (i10 != 5) {
            return i10 != 6 ? String.valueOf(i10) : "E";
        }
        return "W";
    }
}
