package com.google.protobuf;

import com.huawei.hms.framework.common.NetworkUtil;
import java.util.AbstractList;
import java.util.Arrays;
import java.util.Collection;
import java.util.RandomAccess;

/* JADX INFO: loaded from: classes.dex */
public final class h extends a implements Internal.DoubleList, RandomAccess, l0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final h f12514c = new h(new double[0], 0, false);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public double[] f12515a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f12516b;

    public h() {
        this(new double[10], 0, true);
    }

    public h(double[] dArr, int i10, boolean z10) {
        super(z10);
        this.f12515a = dArr;
        this.f12516b = i10;
    }

    public final void a(int i10) {
        if (i10 < 0 || i10 >= this.f12516b) {
            StringBuilder sbB = androidx.appcompat.widget.p.b(i10, "Index:", ", Size:");
            sbB.append(this.f12516b);
            throw new IndexOutOfBoundsException(sbB.toString());
        }
    }

    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.List
    public final void add(int i10, Object obj) {
        int i11;
        double dDoubleValue = ((Double) obj).doubleValue();
        ensureIsMutable();
        if (i10 < 0 || i10 > (i11 = this.f12516b)) {
            StringBuilder sbB = androidx.appcompat.widget.p.b(i10, "Index:", ", Size:");
            sbB.append(this.f12516b);
            throw new IndexOutOfBoundsException(sbB.toString());
        }
        double[] dArr = this.f12515a;
        if (i11 < dArr.length) {
            System.arraycopy(dArr, i10, dArr, i10 + 1, i11 - i10);
        } else {
            double[] dArr2 = new double[androidx.appcompat.app.r.a(i11, 3, 2, 1)];
            System.arraycopy(dArr, 0, dArr2, 0, i10);
            System.arraycopy(this.f12515a, i10, dArr2, i10 + 1, this.f12516b - i10);
            this.f12515a = dArr2;
        }
        this.f12515a[i10] = dDoubleValue;
        this.f12516b++;
        ((AbstractList) this).modCount++;
    }

    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean add(Object obj) {
        addDouble(((Double) obj).doubleValue());
        return true;
    }

    @Override // com.google.protobuf.a, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean addAll(Collection<? extends Double> collection) {
        ensureIsMutable();
        Internal.checkNotNull(collection);
        if (!(collection instanceof h)) {
            return super.addAll(collection);
        }
        h hVar = (h) collection;
        int i10 = hVar.f12516b;
        if (i10 == 0) {
            return false;
        }
        int i11 = this.f12516b;
        if (NetworkUtil.UNAVAILABLE - i11 < i10) {
            throw new OutOfMemoryError();
        }
        int i12 = i11 + i10;
        double[] dArr = this.f12515a;
        if (i12 > dArr.length) {
            this.f12515a = Arrays.copyOf(dArr, i12);
        }
        System.arraycopy(hVar.f12515a, 0, this.f12515a, this.f12516b, hVar.f12516b);
        this.f12516b = i12;
        ((AbstractList) this).modCount++;
        return true;
    }

    @Override // com.google.protobuf.Internal.DoubleList
    public final void addDouble(double d10) {
        ensureIsMutable();
        int i10 = this.f12516b;
        double[] dArr = this.f12515a;
        if (i10 == dArr.length) {
            double[] dArr2 = new double[androidx.appcompat.app.r.a(i10, 3, 2, 1)];
            System.arraycopy(dArr, 0, dArr2, 0, i10);
            this.f12515a = dArr2;
        }
        double[] dArr3 = this.f12515a;
        int i11 = this.f12516b;
        this.f12516b = i11 + 1;
        dArr3[i11] = d10;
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
        if (!(obj instanceof h)) {
            return super.equals(obj);
        }
        h hVar = (h) obj;
        if (this.f12516b != hVar.f12516b) {
            return false;
        }
        double[] dArr = hVar.f12515a;
        for (int i10 = 0; i10 < this.f12516b; i10++) {
            if (Double.doubleToLongBits(this.f12515a[i10]) != Double.doubleToLongBits(dArr[i10])) {
                return false;
            }
        }
        return true;
    }

    @Override // java.util.AbstractList, java.util.List
    public final Object get(int i10) {
        return Double.valueOf(getDouble(i10));
    }

    @Override // com.google.protobuf.Internal.DoubleList
    public final double getDouble(int i10) {
        a(i10);
        return this.f12515a[i10];
    }

    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.Collection, java.util.List
    public final int hashCode() {
        int iHashLong = 1;
        for (int i10 = 0; i10 < this.f12516b; i10++) {
            iHashLong = (iHashLong * 31) + Internal.hashLong(Double.doubleToLongBits(this.f12515a[i10]));
        }
        return iHashLong;
    }

    @Override // java.util.AbstractList, java.util.List
    public final int indexOf(Object obj) {
        if (!(obj instanceof Double)) {
            return -1;
        }
        double dDoubleValue = ((Double) obj).doubleValue();
        int i10 = this.f12516b;
        for (int i11 = 0; i11 < i10; i11++) {
            if (this.f12515a[i11] == dDoubleValue) {
                return i11;
            }
        }
        return -1;
    }

    @Override // com.google.protobuf.Internal.ProtobufList
    /* JADX INFO: renamed from: mutableCopyWithCapacity */
    public final Internal.ProtobufList<Double> mutableCopyWithCapacity2(int i10) {
        if (i10 >= this.f12516b) {
            return new h(Arrays.copyOf(this.f12515a, i10), this.f12516b, true);
        }
        throw new IllegalArgumentException();
    }

    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.List
    public final Object remove(int i10) {
        ensureIsMutable();
        a(i10);
        double[] dArr = this.f12515a;
        double d10 = dArr[i10];
        int i11 = this.f12516b;
        if (i10 < i11 - 1) {
            System.arraycopy(dArr, i10 + 1, dArr, i10, (i11 - i10) - 1);
        }
        this.f12516b--;
        ((AbstractList) this).modCount++;
        return Double.valueOf(d10);
    }

    @Override // java.util.AbstractList
    public final void removeRange(int i10, int i11) {
        ensureIsMutable();
        if (i11 < i10) {
            throw new IndexOutOfBoundsException("toIndex < fromIndex");
        }
        double[] dArr = this.f12515a;
        System.arraycopy(dArr, i11, dArr, i10, this.f12516b - i11);
        this.f12516b -= i11 - i10;
        ((AbstractList) this).modCount++;
    }

    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.List
    public final Object set(int i10, Object obj) {
        return Double.valueOf(setDouble(i10, ((Double) obj).doubleValue()));
    }

    @Override // com.google.protobuf.Internal.DoubleList
    public final double setDouble(int i10, double d10) {
        ensureIsMutable();
        a(i10);
        double[] dArr = this.f12515a;
        double d11 = dArr[i10];
        dArr[i10] = d10;
        return d11;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final int size() {
        return this.f12516b;
    }
}
