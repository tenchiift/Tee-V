package com.google.android.gms.internal.cast;

import com.huawei.hms.framework.common.NetworkUtil;
import java.nio.charset.Charset;
import java.util.AbstractList;
import java.util.Arrays;
import java.util.Collection;
import java.util.RandomAccess;

/* JADX INFO: loaded from: classes.dex */
public final class x6 extends o5 implements RandomAccess, n6, p7 {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final x6 f11227d;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long[] f11228b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f11229c;

    static {
        x6 x6Var = new x6(new long[0], 0);
        f11227d = x6Var;
        x6Var.f11096a = false;
    }

    public x6() {
        this(new long[10], 0);
    }

    public x6(long[] jArr, int i10) {
        this.f11228b = jArr;
        this.f11229c = i10;
    }

    @Override // java.util.AbstractList, java.util.List
    public final /* synthetic */ void add(int i10, Object obj) {
        int i11;
        long jLongValue = ((Long) obj).longValue();
        a();
        if (i10 < 0 || i10 > (i11 = this.f11229c)) {
            throw new IndexOutOfBoundsException(b(i10));
        }
        long[] jArr = this.f11228b;
        if (i11 < jArr.length) {
            System.arraycopy(jArr, i10, jArr, i10 + 1, i11 - i10);
        } else {
            long[] jArr2 = new long[androidx.appcompat.app.r.a(i11, 3, 2, 1)];
            System.arraycopy(jArr, 0, jArr2, 0, i10);
            System.arraycopy(this.f11228b, i10, jArr2, i10 + 1, this.f11229c - i10);
            this.f11228b = jArr2;
        }
        this.f11228b[i10] = jLongValue;
        this.f11229c++;
        ((AbstractList) this).modCount++;
    }

    @Override // com.google.android.gms.internal.cast.o5, java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final /* bridge */ /* synthetic */ boolean add(Object obj) {
        long jLongValue = ((Long) obj).longValue();
        a();
        int i10 = this.f11229c;
        long[] jArr = this.f11228b;
        if (i10 == jArr.length) {
            long[] jArr2 = new long[androidx.appcompat.app.r.a(i10, 3, 2, 1)];
            System.arraycopy(jArr, 0, jArr2, 0, i10);
            this.f11228b = jArr2;
        }
        long[] jArr3 = this.f11228b;
        int i11 = this.f11229c;
        this.f11229c = i11 + 1;
        jArr3[i11] = jLongValue;
        return true;
    }

    @Override // com.google.android.gms.internal.cast.o5, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean addAll(Collection<? extends Long> collection) {
        a();
        Charset charset = p6.f11107a;
        collection.getClass();
        if (!(collection instanceof x6)) {
            return super.addAll(collection);
        }
        x6 x6Var = (x6) collection;
        int i10 = x6Var.f11229c;
        if (i10 == 0) {
            return false;
        }
        int i11 = this.f11229c;
        if (NetworkUtil.UNAVAILABLE - i11 < i10) {
            throw new OutOfMemoryError();
        }
        int i12 = i11 + i10;
        long[] jArr = this.f11228b;
        if (i12 > jArr.length) {
            this.f11228b = Arrays.copyOf(jArr, i12);
        }
        System.arraycopy(x6Var.f11228b, 0, this.f11228b, this.f11229c, x6Var.f11229c);
        this.f11229c = i12;
        ((AbstractList) this).modCount++;
        return true;
    }

    public final String b(int i10) {
        int i11 = this.f11229c;
        StringBuilder sb2 = new StringBuilder(35);
        sb2.append("Index:");
        sb2.append(i10);
        sb2.append(", Size:");
        sb2.append(i11);
        return sb2.toString();
    }

    @Override // com.google.android.gms.internal.cast.o6
    public final /* bridge */ /* synthetic */ o6 c(int i10) {
        if (i10 >= this.f11229c) {
            return new x6(Arrays.copyOf(this.f11228b, i10), this.f11229c);
        }
        throw new IllegalArgumentException();
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean contains(Object obj) {
        return indexOf(obj) != -1;
    }

    public final void d(int i10) {
        if (i10 < 0 || i10 >= this.f11229c) {
            throw new IndexOutOfBoundsException(b(i10));
        }
    }

    @Override // com.google.android.gms.internal.cast.o5, java.util.AbstractList, java.util.Collection, java.util.List
    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof x6)) {
            return super.equals(obj);
        }
        x6 x6Var = (x6) obj;
        if (this.f11229c != x6Var.f11229c) {
            return false;
        }
        long[] jArr = x6Var.f11228b;
        for (int i10 = 0; i10 < this.f11229c; i10++) {
            if (this.f11228b[i10] != jArr[i10]) {
                return false;
            }
        }
        return true;
    }

    @Override // java.util.AbstractList, java.util.List
    public final /* synthetic */ Object get(int i10) {
        d(i10);
        return Long.valueOf(this.f11228b[i10]);
    }

    @Override // com.google.android.gms.internal.cast.o5, java.util.AbstractList, java.util.Collection, java.util.List
    public final int hashCode() {
        int iA = 1;
        for (int i10 = 0; i10 < this.f11229c; i10++) {
            iA = (iA * 31) + p6.a(this.f11228b[i10]);
        }
        return iA;
    }

    @Override // java.util.AbstractList, java.util.List
    public final int indexOf(Object obj) {
        if (!(obj instanceof Long)) {
            return -1;
        }
        long jLongValue = ((Long) obj).longValue();
        int i10 = this.f11229c;
        for (int i11 = 0; i11 < i10; i11++) {
            if (this.f11228b[i11] == jLongValue) {
                return i11;
            }
        }
        return -1;
    }

    @Override // com.google.android.gms.internal.cast.o5, java.util.AbstractList, java.util.List
    public final /* bridge */ /* synthetic */ Object remove(int i10) {
        a();
        d(i10);
        long[] jArr = this.f11228b;
        long j = jArr[i10];
        int i11 = this.f11229c;
        if (i10 < i11 - 1) {
            System.arraycopy(jArr, i10 + 1, jArr, i10, (i11 - i10) - 1);
        }
        this.f11229c--;
        ((AbstractList) this).modCount++;
        return Long.valueOf(j);
    }

    @Override // java.util.AbstractList
    public final void removeRange(int i10, int i11) {
        a();
        if (i11 < i10) {
            throw new IndexOutOfBoundsException("toIndex < fromIndex");
        }
        long[] jArr = this.f11228b;
        System.arraycopy(jArr, i11, jArr, i10, this.f11229c - i11);
        this.f11229c -= i11 - i10;
        ((AbstractList) this).modCount++;
    }

    @Override // java.util.AbstractList, java.util.List
    public final /* bridge */ /* synthetic */ Object set(int i10, Object obj) {
        long jLongValue = ((Long) obj).longValue();
        a();
        d(i10);
        long[] jArr = this.f11228b;
        long j = jArr[i10];
        jArr[i10] = jLongValue;
        return Long.valueOf(j);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final int size() {
        return this.f11229c;
    }
}
