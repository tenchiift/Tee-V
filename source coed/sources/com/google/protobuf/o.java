package com.google.protobuf;

import com.huawei.hms.framework.common.NetworkUtil;
import java.util.AbstractList;
import java.util.Arrays;
import java.util.Collection;
import java.util.RandomAccess;

/* JADX INFO: loaded from: classes.dex */
public final class o extends a implements Internal.IntList, RandomAccess, l0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final o f12535c = new o(new int[0], 0, false);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int[] f12536a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f12537b;

    public o() {
        this(new int[10], 0, true);
    }

    public o(int[] iArr, int i10, boolean z10) {
        super(z10);
        this.f12536a = iArr;
        this.f12537b = i10;
    }

    public final void a(int i10) {
        if (i10 < 0 || i10 >= this.f12537b) {
            StringBuilder sbB = androidx.appcompat.widget.p.b(i10, "Index:", ", Size:");
            sbB.append(this.f12537b);
            throw new IndexOutOfBoundsException(sbB.toString());
        }
    }

    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.List
    public final void add(int i10, Object obj) {
        int i11;
        int iIntValue = ((Integer) obj).intValue();
        ensureIsMutable();
        if (i10 < 0 || i10 > (i11 = this.f12537b)) {
            StringBuilder sbB = androidx.appcompat.widget.p.b(i10, "Index:", ", Size:");
            sbB.append(this.f12537b);
            throw new IndexOutOfBoundsException(sbB.toString());
        }
        int[] iArr = this.f12536a;
        if (i11 < iArr.length) {
            System.arraycopy(iArr, i10, iArr, i10 + 1, i11 - i10);
        } else {
            int[] iArr2 = new int[androidx.appcompat.app.r.a(i11, 3, 2, 1)];
            System.arraycopy(iArr, 0, iArr2, 0, i10);
            System.arraycopy(this.f12536a, i10, iArr2, i10 + 1, this.f12537b - i10);
            this.f12536a = iArr2;
        }
        this.f12536a[i10] = iIntValue;
        this.f12537b++;
        ((AbstractList) this).modCount++;
    }

    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean add(Object obj) {
        addInt(((Integer) obj).intValue());
        return true;
    }

    @Override // com.google.protobuf.a, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean addAll(Collection<? extends Integer> collection) {
        ensureIsMutable();
        Internal.checkNotNull(collection);
        if (!(collection instanceof o)) {
            return super.addAll(collection);
        }
        o oVar = (o) collection;
        int i10 = oVar.f12537b;
        if (i10 == 0) {
            return false;
        }
        int i11 = this.f12537b;
        if (NetworkUtil.UNAVAILABLE - i11 < i10) {
            throw new OutOfMemoryError();
        }
        int i12 = i11 + i10;
        int[] iArr = this.f12536a;
        if (i12 > iArr.length) {
            this.f12536a = Arrays.copyOf(iArr, i12);
        }
        System.arraycopy(oVar.f12536a, 0, this.f12536a, this.f12537b, oVar.f12537b);
        this.f12537b = i12;
        ((AbstractList) this).modCount++;
        return true;
    }

    @Override // com.google.protobuf.Internal.IntList
    public final void addInt(int i10) {
        ensureIsMutable();
        int i11 = this.f12537b;
        int[] iArr = this.f12536a;
        if (i11 == iArr.length) {
            int[] iArr2 = new int[androidx.appcompat.app.r.a(i11, 3, 2, 1)];
            System.arraycopy(iArr, 0, iArr2, 0, i11);
            this.f12536a = iArr2;
        }
        int[] iArr3 = this.f12536a;
        int i12 = this.f12537b;
        this.f12537b = i12 + 1;
        iArr3[i12] = i10;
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
        if (!(obj instanceof o)) {
            return super.equals(obj);
        }
        o oVar = (o) obj;
        if (this.f12537b != oVar.f12537b) {
            return false;
        }
        int[] iArr = oVar.f12536a;
        for (int i10 = 0; i10 < this.f12537b; i10++) {
            if (this.f12536a[i10] != iArr[i10]) {
                return false;
            }
        }
        return true;
    }

    @Override // java.util.AbstractList, java.util.List
    public final Object get(int i10) {
        return Integer.valueOf(getInt(i10));
    }

    @Override // com.google.protobuf.Internal.IntList
    public final int getInt(int i10) {
        a(i10);
        return this.f12536a[i10];
    }

    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.Collection, java.util.List
    public final int hashCode() {
        int i10 = 1;
        for (int i11 = 0; i11 < this.f12537b; i11++) {
            i10 = (i10 * 31) + this.f12536a[i11];
        }
        return i10;
    }

    @Override // java.util.AbstractList, java.util.List
    public final int indexOf(Object obj) {
        if (!(obj instanceof Integer)) {
            return -1;
        }
        int iIntValue = ((Integer) obj).intValue();
        int i10 = this.f12537b;
        for (int i11 = 0; i11 < i10; i11++) {
            if (this.f12536a[i11] == iIntValue) {
                return i11;
            }
        }
        return -1;
    }

    @Override // com.google.protobuf.Internal.ProtobufList
    /* JADX INFO: renamed from: mutableCopyWithCapacity */
    public final Internal.ProtobufList<Integer> mutableCopyWithCapacity2(int i10) {
        if (i10 >= this.f12537b) {
            return new o(Arrays.copyOf(this.f12536a, i10), this.f12537b, true);
        }
        throw new IllegalArgumentException();
    }

    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.List
    public final Object remove(int i10) {
        ensureIsMutable();
        a(i10);
        int[] iArr = this.f12536a;
        int i11 = iArr[i10];
        int i12 = this.f12537b;
        if (i10 < i12 - 1) {
            System.arraycopy(iArr, i10 + 1, iArr, i10, (i12 - i10) - 1);
        }
        this.f12537b--;
        ((AbstractList) this).modCount++;
        return Integer.valueOf(i11);
    }

    @Override // java.util.AbstractList
    public final void removeRange(int i10, int i11) {
        ensureIsMutable();
        if (i11 < i10) {
            throw new IndexOutOfBoundsException("toIndex < fromIndex");
        }
        int[] iArr = this.f12536a;
        System.arraycopy(iArr, i11, iArr, i10, this.f12537b - i11);
        this.f12537b -= i11 - i10;
        ((AbstractList) this).modCount++;
    }

    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.List
    public final Object set(int i10, Object obj) {
        return Integer.valueOf(setInt(i10, ((Integer) obj).intValue()));
    }

    @Override // com.google.protobuf.Internal.IntList
    public final int setInt(int i10, int i11) {
        ensureIsMutable();
        a(i10);
        int[] iArr = this.f12536a;
        int i12 = iArr[i10];
        iArr[i10] = i11;
        return i12;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final int size() {
        return this.f12537b;
    }
}
