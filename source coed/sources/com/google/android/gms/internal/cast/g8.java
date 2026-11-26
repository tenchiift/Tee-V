package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class g8 {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final g8 f11007d = new g8(new int[0], new Object[0]);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int[] f11008a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object[] f11009b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f11010c;

    public g8() {
        this(new int[8], new Object[8]);
    }

    public g8(int[] iArr, Object[] objArr) {
        this.f11010c = -1;
        this.f11008a = iArr;
        this.f11009b = objArr;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || !(obj instanceof g8)) {
            return false;
        }
        return true;
    }

    public final int hashCode() {
        return 506991;
    }
}
