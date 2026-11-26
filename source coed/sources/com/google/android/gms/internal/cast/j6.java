package com.google.android.gms.internal.cast;

import com.huawei.hms.framework.common.NetworkUtil;
import java.nio.charset.Charset;
import java.util.AbstractList;
import java.util.Arrays;
import java.util.Collection;
import java.util.RandomAccess;

/* JADX INFO: loaded from: classes.dex */
public final class j6 extends o5 implements RandomAccess, l6, p7 {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final j6 f11038d;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int[] f11039b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f11040c;

    static {
        j6 j6Var = new j6(0, new int[0]);
        f11038d = j6Var;
        j6Var.f11096a = false;
    }

    public j6() {
        this(0, new int[10]);
    }

    public j6(int i10, int[] iArr) {
        this.f11039b = iArr;
        this.f11040c = i10;
    }

    @Override // java.util.AbstractList, java.util.List
    public final /* synthetic */ void add(int i10, Object obj) {
        int i11;
        int iIntValue = ((Integer) obj).intValue();
        a();
        if (i10 < 0 || i10 > (i11 = this.f11040c)) {
            throw new IndexOutOfBoundsException(d(i10));
        }
        int[] iArr = this.f11039b;
        if (i11 < iArr.length) {
            System.arraycopy(iArr, i10, iArr, i10 + 1, i11 - i10);
        } else {
            int[] iArr2 = new int[androidx.appcompat.app.r.a(i11, 3, 2, 1)];
            System.arraycopy(iArr, 0, iArr2, 0, i10);
            System.arraycopy(this.f11039b, i10, iArr2, i10 + 1, this.f11040c - i10);
            this.f11039b = iArr2;
        }
        this.f11039b[i10] = iIntValue;
        this.f11040c++;
        ((AbstractList) this).modCount++;
    }

    @Override // com.google.android.gms.internal.cast.o5, java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final /* bridge */ /* synthetic */ boolean add(Object obj) {
        b(((Integer) obj).intValue());
        return true;
    }

    @Override // com.google.android.gms.internal.cast.o5, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean addAll(Collection<? extends Integer> collection) {
        a();
        Charset charset = p6.f11107a;
        collection.getClass();
        if (!(collection instanceof j6)) {
            return super.addAll(collection);
        }
        j6 j6Var = (j6) collection;
        int i10 = j6Var.f11040c;
        if (i10 == 0) {
            return false;
        }
        int i11 = this.f11040c;
        if (NetworkUtil.UNAVAILABLE - i11 < i10) {
            throw new OutOfMemoryError();
        }
        int i12 = i11 + i10;
        int[] iArr = this.f11039b;
        if (i12 > iArr.length) {
            this.f11039b = Arrays.copyOf(iArr, i12);
        }
        System.arraycopy(j6Var.f11039b, 0, this.f11039b, this.f11040c, j6Var.f11040c);
        this.f11040c = i12;
        ((AbstractList) this).modCount++;
        return true;
    }

    public final void b(int i10) {
        a();
        int i11 = this.f11040c;
        int[] iArr = this.f11039b;
        if (i11 == iArr.length) {
            int[] iArr2 = new int[androidx.appcompat.app.r.a(i11, 3, 2, 1)];
            System.arraycopy(iArr, 0, iArr2, 0, i11);
            this.f11039b = iArr2;
        }
        int[] iArr3 = this.f11039b;
        int i12 = this.f11040c;
        this.f11040c = i12 + 1;
        iArr3[i12] = i10;
    }

    @Override // com.google.android.gms.internal.cast.o6
    public final o6 c(int i10) {
        if (i10 < this.f11040c) {
            throw new IllegalArgumentException();
        }
        return new j6(this.f11040c, Arrays.copyOf(this.f11039b, i10));
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean contains(Object obj) {
        return indexOf(obj) != -1;
    }

    public final String d(int i10) {
        int i11 = this.f11040c;
        StringBuilder sb2 = new StringBuilder(35);
        sb2.append("Index:");
        sb2.append(i10);
        sb2.append(", Size:");
        sb2.append(i11);
        return sb2.toString();
    }

    public final void e(int i10) {
        if (i10 < 0 || i10 >= this.f11040c) {
            throw new IndexOutOfBoundsException(d(i10));
        }
    }

    @Override // com.google.android.gms.internal.cast.o5, java.util.AbstractList, java.util.Collection, java.util.List
    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof j6)) {
            return super.equals(obj);
        }
        j6 j6Var = (j6) obj;
        if (this.f11040c != j6Var.f11040c) {
            return false;
        }
        int[] iArr = j6Var.f11039b;
        for (int i10 = 0; i10 < this.f11040c; i10++) {
            if (this.f11039b[i10] != iArr[i10]) {
                return false;
            }
        }
        return true;
    }

    @Override // java.util.AbstractList, java.util.List
    public final /* synthetic */ Object get(int i10) {
        e(i10);
        return Integer.valueOf(this.f11039b[i10]);
    }

    @Override // com.google.android.gms.internal.cast.o5, java.util.AbstractList, java.util.Collection, java.util.List
    public final int hashCode() {
        int i10 = 1;
        for (int i11 = 0; i11 < this.f11040c; i11++) {
            i10 = (i10 * 31) + this.f11039b[i11];
        }
        return i10;
    }

    @Override // java.util.AbstractList, java.util.List
    public final int indexOf(Object obj) {
        if (!(obj instanceof Integer)) {
            return -1;
        }
        int iIntValue = ((Integer) obj).intValue();
        int i10 = this.f11040c;
        for (int i11 = 0; i11 < i10; i11++) {
            if (this.f11039b[i11] == iIntValue) {
                return i11;
            }
        }
        return -1;
    }

    @Override // com.google.android.gms.internal.cast.o5, java.util.AbstractList, java.util.List
    public final /* bridge */ /* synthetic */ Object remove(int i10) {
        a();
        e(i10);
        int[] iArr = this.f11039b;
        int i11 = iArr[i10];
        int i12 = this.f11040c;
        if (i10 < i12 - 1) {
            System.arraycopy(iArr, i10 + 1, iArr, i10, (i12 - i10) - 1);
        }
        this.f11040c--;
        ((AbstractList) this).modCount++;
        return Integer.valueOf(i11);
    }

    @Override // java.util.AbstractList
    public final void removeRange(int i10, int i11) {
        a();
        if (i11 < i10) {
            throw new IndexOutOfBoundsException("toIndex < fromIndex");
        }
        int[] iArr = this.f11039b;
        System.arraycopy(iArr, i11, iArr, i10, this.f11040c - i11);
        this.f11040c -= i11 - i10;
        ((AbstractList) this).modCount++;
    }

    @Override // java.util.AbstractList, java.util.List
    public final /* bridge */ /* synthetic */ Object set(int i10, Object obj) {
        int iIntValue = ((Integer) obj).intValue();
        a();
        e(i10);
        int[] iArr = this.f11039b;
        int i11 = iArr[i10];
        iArr[i10] = iIntValue;
        return Integer.valueOf(i11);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final int size() {
        return this.f11040c;
    }
}
