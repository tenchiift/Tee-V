package com.google.protobuf;

import com.huawei.hms.framework.common.NetworkUtil;
import java.util.AbstractList;
import java.util.Arrays;
import java.util.Collection;
import java.util.RandomAccess;

/* JADX INFO: loaded from: classes.dex */
public final class d extends a implements Internal.BooleanList, RandomAccess, l0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final d f12478c = new d(new boolean[0], 0, false);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean[] f12479a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f12480b;

    public d() {
        this(new boolean[10], 0, true);
    }

    public d(boolean[] zArr, int i10, boolean z10) {
        super(z10);
        this.f12479a = zArr;
        this.f12480b = i10;
    }

    public final void a(int i10) {
        if (i10 < 0 || i10 >= this.f12480b) {
            StringBuilder sbB = androidx.appcompat.widget.p.b(i10, "Index:", ", Size:");
            sbB.append(this.f12480b);
            throw new IndexOutOfBoundsException(sbB.toString());
        }
    }

    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.List
    public final void add(int i10, Object obj) {
        int i11;
        boolean zBooleanValue = ((Boolean) obj).booleanValue();
        ensureIsMutable();
        if (i10 < 0 || i10 > (i11 = this.f12480b)) {
            StringBuilder sbB = androidx.appcompat.widget.p.b(i10, "Index:", ", Size:");
            sbB.append(this.f12480b);
            throw new IndexOutOfBoundsException(sbB.toString());
        }
        boolean[] zArr = this.f12479a;
        if (i11 < zArr.length) {
            System.arraycopy(zArr, i10, zArr, i10 + 1, i11 - i10);
        } else {
            boolean[] zArr2 = new boolean[androidx.appcompat.app.r.a(i11, 3, 2, 1)];
            System.arraycopy(zArr, 0, zArr2, 0, i10);
            System.arraycopy(this.f12479a, i10, zArr2, i10 + 1, this.f12480b - i10);
            this.f12479a = zArr2;
        }
        this.f12479a[i10] = zBooleanValue;
        this.f12480b++;
        ((AbstractList) this).modCount++;
    }

    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean add(Object obj) {
        addBoolean(((Boolean) obj).booleanValue());
        return true;
    }

    @Override // com.google.protobuf.a, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean addAll(Collection<? extends Boolean> collection) {
        ensureIsMutable();
        Internal.checkNotNull(collection);
        if (!(collection instanceof d)) {
            return super.addAll(collection);
        }
        d dVar = (d) collection;
        int i10 = dVar.f12480b;
        if (i10 == 0) {
            return false;
        }
        int i11 = this.f12480b;
        if (NetworkUtil.UNAVAILABLE - i11 < i10) {
            throw new OutOfMemoryError();
        }
        int i12 = i11 + i10;
        boolean[] zArr = this.f12479a;
        if (i12 > zArr.length) {
            this.f12479a = Arrays.copyOf(zArr, i12);
        }
        System.arraycopy(dVar.f12479a, 0, this.f12479a, this.f12480b, dVar.f12480b);
        this.f12480b = i12;
        ((AbstractList) this).modCount++;
        return true;
    }

    @Override // com.google.protobuf.Internal.BooleanList
    public final void addBoolean(boolean z10) {
        ensureIsMutable();
        int i10 = this.f12480b;
        boolean[] zArr = this.f12479a;
        if (i10 == zArr.length) {
            boolean[] zArr2 = new boolean[androidx.appcompat.app.r.a(i10, 3, 2, 1)];
            System.arraycopy(zArr, 0, zArr2, 0, i10);
            this.f12479a = zArr2;
        }
        boolean[] zArr3 = this.f12479a;
        int i11 = this.f12480b;
        this.f12480b = i11 + 1;
        zArr3[i11] = z10;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean contains(Object obj) {
        return indexOf(obj) != -1;
    }

    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.Collection, java.util.List
    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof d)) {
            return super.equals(obj);
        }
        d dVar = (d) obj;
        if (this.f12480b != dVar.f12480b) {
            return false;
        }
        boolean[] zArr = dVar.f12479a;
        for (int i10 = 0; i10 < this.f12480b; i10++) {
            if (this.f12479a[i10] != zArr[i10]) {
                return false;
            }
        }
        return true;
    }

    @Override // java.util.AbstractList, java.util.List
    public final Object get(int i10) {
        return Boolean.valueOf(getBoolean(i10));
    }

    @Override // com.google.protobuf.Internal.BooleanList
    public final boolean getBoolean(int i10) {
        a(i10);
        return this.f12479a[i10];
    }

    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.Collection, java.util.List
    public final int hashCode() {
        int iHashBoolean = 1;
        for (int i10 = 0; i10 < this.f12480b; i10++) {
            iHashBoolean = (iHashBoolean * 31) + Internal.hashBoolean(this.f12479a[i10]);
        }
        return iHashBoolean;
    }

    @Override // java.util.AbstractList, java.util.List
    public final int indexOf(Object obj) {
        if (!(obj instanceof Boolean)) {
            return -1;
        }
        boolean zBooleanValue = ((Boolean) obj).booleanValue();
        int i10 = this.f12480b;
        for (int i11 = 0; i11 < i10; i11++) {
            if (this.f12479a[i11] == zBooleanValue) {
                return i11;
            }
        }
        return -1;
    }

    @Override // com.google.protobuf.Internal.ProtobufList
    /* JADX INFO: renamed from: mutableCopyWithCapacity, reason: merged with bridge method [inline-methods] */
    public final Internal.ProtobufList<Boolean> mutableCopyWithCapacity2(int i10) {
        if (i10 >= this.f12480b) {
            return new d(Arrays.copyOf(this.f12479a, i10), this.f12480b, true);
        }
        throw new IllegalArgumentException();
    }

    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.List
    public final Object remove(int i10) {
        ensureIsMutable();
        a(i10);
        boolean[] zArr = this.f12479a;
        boolean z10 = zArr[i10];
        int i11 = this.f12480b;
        if (i10 < i11 - 1) {
            System.arraycopy(zArr, i10 + 1, zArr, i10, (i11 - i10) - 1);
        }
        this.f12480b--;
        ((AbstractList) this).modCount++;
        return Boolean.valueOf(z10);
    }

    @Override // java.util.AbstractList
    public final void removeRange(int i10, int i11) {
        ensureIsMutable();
        if (i11 < i10) {
            throw new IndexOutOfBoundsException("toIndex < fromIndex");
        }
        boolean[] zArr = this.f12479a;
        System.arraycopy(zArr, i11, zArr, i10, this.f12480b - i11);
        this.f12480b -= i11 - i10;
        ((AbstractList) this).modCount++;
    }

    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.List
    public final Object set(int i10, Object obj) {
        return Boolean.valueOf(setBoolean(i10, ((Boolean) obj).booleanValue()));
    }

    @Override // com.google.protobuf.Internal.BooleanList
    public final boolean setBoolean(int i10, boolean z10) {
        ensureIsMutable();
        a(i10);
        boolean[] zArr = this.f12479a;
        boolean z11 = zArr[i10];
        zArr[i10] = z10;
        return z11;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final int size() {
        return this.f12480b;
    }
}
