package com.google.protobuf;

import java.util.AbstractList;
import java.util.Arrays;
import java.util.RandomAccess;

/* JADX INFO: loaded from: classes.dex */
public final class n0 extends a implements RandomAccess {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final n0<Object> f12532c = new n0(new Object[0], 0, false);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public E[] f12533a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f12534b;

    public n0(E[] eArr, int i10, boolean z10) {
        super(z10);
        this.f12533a = eArr;
        this.f12534b = i10;
    }

    public final void a(int i10) {
        if (i10 < 0 || i10 >= this.f12534b) {
            StringBuilder sbB = androidx.appcompat.widget.p.b(i10, "Index:", ", Size:");
            sbB.append(this.f12534b);
            throw new IndexOutOfBoundsException(sbB.toString());
        }
    }

    /* JADX WARN: Type inference failed for: r0v4, types: [E[], java.lang.Object, java.lang.Object[]] */
    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.List
    public final void add(int i10, E e10) {
        int i11;
        ensureIsMutable();
        if (i10 < 0 || i10 > (i11 = this.f12534b)) {
            StringBuilder sbB = androidx.appcompat.widget.p.b(i10, "Index:", ", Size:");
            sbB.append(this.f12534b);
            throw new IndexOutOfBoundsException(sbB.toString());
        }
        E[] eArr = this.f12533a;
        if (i11 < eArr.length) {
            System.arraycopy(eArr, i10, eArr, i10 + 1, i11 - i10);
        } else {
            ?? r10 = new Object[androidx.appcompat.app.r.a(i11, 3, 2, 1)];
            System.arraycopy(eArr, 0, r10, 0, i10);
            System.arraycopy(this.f12533a, i10, r10, i10 + 1, this.f12534b - i10);
            this.f12533a = r10;
        }
        this.f12533a[i10] = e10;
        this.f12534b++;
        ((AbstractList) this).modCount++;
    }

    /* JADX WARN: Type inference failed for: r0v5, types: [E[], java.lang.Object[]] */
    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean add(E e10) {
        ensureIsMutable();
        int i10 = this.f12534b;
        E[] eArr = this.f12533a;
        if (i10 == eArr.length) {
            this.f12533a = Arrays.copyOf(eArr, ((i10 * 3) / 2) + 1);
        }
        E[] eArr2 = this.f12533a;
        int i11 = this.f12534b;
        this.f12534b = i11 + 1;
        eArr2[i11] = e10;
        ((AbstractList) this).modCount++;
        return true;
    }

    @Override // java.util.AbstractList, java.util.List
    public final E get(int i10) {
        a(i10);
        return this.f12533a[i10];
    }

    @Override // com.google.protobuf.Internal.ProtobufList
    public final Internal.ProtobufList mutableCopyWithCapacity(int i10) {
        if (i10 >= this.f12534b) {
            return new n0(Arrays.copyOf(this.f12533a, i10), this.f12534b, true);
        }
        throw new IllegalArgumentException();
    }

    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.List
    public final E remove(int i10) {
        ensureIsMutable();
        a(i10);
        E[] eArr = this.f12533a;
        E e10 = eArr[i10];
        int i11 = this.f12534b;
        if (i10 < i11 - 1) {
            System.arraycopy(eArr, i10 + 1, eArr, i10, (i11 - i10) - 1);
        }
        this.f12534b--;
        ((AbstractList) this).modCount++;
        return e10;
    }

    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.List
    public final E set(int i10, E e10) {
        ensureIsMutable();
        a(i10);
        E[] eArr = this.f12533a;
        E e11 = eArr[i10];
        eArr[i10] = e10;
        ((AbstractList) this).modCount++;
        return e11;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final int size() {
        return this.f12534b;
    }
}
