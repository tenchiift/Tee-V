package com.google.android.gms.internal.cast;

import java.util.AbstractList;
import java.util.Arrays;
import java.util.RandomAccess;

/* JADX INFO: loaded from: classes.dex */
public final class r7 extends o5 implements RandomAccess {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final r7<Object> f11151d;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public E[] f11152b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f11153c;

    static {
        r7<Object> r7Var = new r7(0, new Object[0]);
        f11151d = r7Var;
        r7Var.f11096a = false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public r7(int i10, Object[] objArr) {
        this.f11152b = objArr;
        this.f11153c = i10;
    }

    /* JADX WARN: Type inference failed for: r0v2, types: [E[], java.lang.Object, java.lang.Object[]] */
    @Override // java.util.AbstractList, java.util.List
    public final void add(int i10, E e10) {
        int i11;
        a();
        if (i10 < 0 || i10 > (i11 = this.f11153c)) {
            throw new IndexOutOfBoundsException(b(i10));
        }
        E[] eArr = this.f11152b;
        if (i11 < eArr.length) {
            System.arraycopy(eArr, i10, eArr, i10 + 1, i11 - i10);
        } else {
            ?? r10 = new Object[androidx.appcompat.app.r.a(i11, 3, 2, 1)];
            System.arraycopy(eArr, 0, r10, 0, i10);
            System.arraycopy(this.f11152b, i10, r10, i10 + 1, this.f11153c - i10);
            this.f11152b = r10;
        }
        this.f11152b[i10] = e10;
        this.f11153c++;
        ((AbstractList) this).modCount++;
    }

    /* JADX WARN: Type inference failed for: r0v5, types: [E[], java.lang.Object[]] */
    @Override // com.google.android.gms.internal.cast.o5, java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean add(E e10) {
        a();
        int i10 = this.f11153c;
        E[] eArr = this.f11152b;
        if (i10 == eArr.length) {
            this.f11152b = Arrays.copyOf(eArr, ((i10 * 3) / 2) + 1);
        }
        E[] eArr2 = this.f11152b;
        int i11 = this.f11153c;
        this.f11153c = i11 + 1;
        eArr2[i11] = e10;
        ((AbstractList) this).modCount++;
        return true;
    }

    public final String b(int i10) {
        int i11 = this.f11153c;
        StringBuilder sb2 = new StringBuilder(35);
        sb2.append("Index:");
        sb2.append(i10);
        sb2.append(", Size:");
        sb2.append(i11);
        return sb2.toString();
    }

    @Override // com.google.android.gms.internal.cast.o6
    public final /* bridge */ /* synthetic */ o6 c(int i10) {
        if (i10 < this.f11153c) {
            throw new IllegalArgumentException();
        }
        return new r7(this.f11153c, Arrays.copyOf(this.f11152b, i10));
    }

    public final void d(int i10) {
        if (i10 < 0 || i10 >= this.f11153c) {
            throw new IndexOutOfBoundsException(b(i10));
        }
    }

    @Override // java.util.AbstractList, java.util.List
    public final E get(int i10) {
        d(i10);
        return this.f11152b[i10];
    }

    @Override // com.google.android.gms.internal.cast.o5, java.util.AbstractList, java.util.List
    public final E remove(int i10) {
        a();
        d(i10);
        E[] eArr = this.f11152b;
        E e10 = eArr[i10];
        int i11 = this.f11153c;
        if (i10 < i11 - 1) {
            System.arraycopy(eArr, i10 + 1, eArr, i10, (i11 - i10) - 1);
        }
        this.f11153c--;
        ((AbstractList) this).modCount++;
        return e10;
    }

    @Override // java.util.AbstractList, java.util.List
    public final E set(int i10, E e10) {
        a();
        d(i10);
        E[] eArr = this.f11152b;
        E e11 = eArr[i10];
        eArr[i10] = e10;
        ((AbstractList) this).modCount++;
        return e11;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final int size() {
        return this.f11153c;
    }
}
