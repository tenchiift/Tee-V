package za;

import android.util.SparseIntArray;

/* JADX INFO: loaded from: classes3.dex */
public abstract class h {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final a f37410e = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final SparseIntArray f37411a = new SparseIntArray();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final SparseIntArray f37412b = new SparseIntArray();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f37413c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f37414d;

    public static final class a extends h {
        @Override // za.h
        public final int b(int i10, int i11) {
            return i10 / i11;
        }

        @Override // za.h
        public final int c(int i10, int i11) {
            return i10 % i11;
        }
    }

    public final int a(int i10, int i11) {
        if (!this.f37413c) {
            return c(i10, i11);
        }
        SparseIntArray sparseIntArray = this.f37411a;
        int i12 = sparseIntArray.get(i10, -1);
        if (i12 != -1) {
            return i12;
        }
        int iC = c(i10, i11);
        sparseIntArray.put(i10, iC);
        return iC;
    }

    public abstract int b(int i10, int i11);

    public abstract int c(int i10, int i11);
}
