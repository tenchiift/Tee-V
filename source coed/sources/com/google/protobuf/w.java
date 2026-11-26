package com.google.protobuf;

import com.huawei.hms.framework.common.NetworkUtil;
import java.util.AbstractList;
import java.util.Arrays;
import java.util.Collection;
import java.util.RandomAccess;

/* JADX INFO: loaded from: classes.dex */
public final class w extends a implements Internal.LongList, RandomAccess, l0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final w f12597c = new w(new long[0], 0, false);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public long[] f12598a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f12599b;

    public w() {
        this(new long[10], 0, true);
    }

    public w(long[] jArr, int i10, boolean z10) {
        super(z10);
        this.f12598a = jArr;
        this.f12599b = i10;
    }

    public final void a(int i10) {
        if (i10 < 0 || i10 >= this.f12599b) {
            StringBuilder sbB = androidx.appcompat.widget.p.b(i10, "Index:", ", Size:");
            sbB.append(this.f12599b);
            throw new IndexOutOfBoundsException(sbB.toString());
        }
    }

    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.List
    public final void add(int i10, Object obj) {
        int i11;
        long jLongValue = ((Long) obj).longValue();
        ensureIsMutable();
        if (i10 < 0 || i10 > (i11 = this.f12599b)) {
            StringBuilder sbB = androidx.appcompat.widget.p.b(i10, "Index:", ", Size:");
            sbB.append(this.f12599b);
            throw new IndexOutOfBoundsException(sbB.toString());
        }
        long[] jArr = this.f12598a;
        if (i11 < jArr.length) {
            System.arraycopy(jArr, i10, jArr, i10 + 1, i11 - i10);
        } else {
            long[] jArr2 = new long[androidx.appcompat.app.r.a(i11, 3, 2, 1)];
            System.arraycopy(jArr, 0, jArr2, 0, i10);
            System.arraycopy(this.f12598a, i10, jArr2, i10 + 1, this.f12599b - i10);
            this.f12598a = jArr2;
        }
        this.f12598a[i10] = jLongValue;
        this.f12599b++;
        ((AbstractList) this).modCount++;
    }

    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean add(Object obj) {
        addLong(((Long) obj).longValue());
        return true;
    }

    @Override // com.google.protobuf.a, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean addAll(Collection<? extends Long> collection) {
        ensureIsMutable();
        Internal.checkNotNull(collection);
        if (!(collection instanceof w)) {
            return super.addAll(collection);
        }
        w wVar = (w) collection;
        int i10 = wVar.f12599b;
        if (i10 == 0) {
            return false;
        }
        int i11 = this.f12599b;
        if (NetworkUtil.UNAVAILABLE - i11 < i10) {
            throw new OutOfMemoryError();
        }
        int i12 = i11 + i10;
        long[] jArr = this.f12598a;
        if (i12 > jArr.length) {
            this.f12598a = Arrays.copyOf(jArr, i12);
        }
        System.arraycopy(wVar.f12598a, 0, this.f12598a, this.f12599b, wVar.f12599b);
        this.f12599b = i12;
        ((AbstractList) this).modCount++;
        return true;
    }

    @Override // com.google.protobuf.Internal.LongList
    public final void addLong(long j) {
        ensureIsMutable();
        int i10 = this.f12599b;
        long[] jArr = this.f12598a;
        if (i10 == jArr.length) {
            long[] jArr2 = new long[androidx.appcompat.app.r.a(i10, 3, 2, 1)];
            System.arraycopy(jArr, 0, jArr2, 0, i10);
            this.f12598a = jArr2;
        }
        long[] jArr3 = this.f12598a;
        int i11 = this.f12599b;
        this.f12599b = i11 + 1;
        jArr3[i11] = j;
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
        if (!(obj instanceof w)) {
            return super.equals(obj);
        }
        w wVar = (w) obj;
        if (this.f12599b != wVar.f12599b) {
            return false;
        }
        long[] jArr = wVar.f12598a;
        for (int i10 = 0; i10 < this.f12599b; i10++) {
            if (this.f12598a[i10] != jArr[i10]) {
                return false;
            }
        }
        return true;
    }

    @Override // java.util.AbstractList, java.util.List
    public final Object get(int i10) {
        return Long.valueOf(getLong(i10));
    }

    @Override // com.google.protobuf.Internal.LongList
    public final long getLong(int i10) {
        a(i10);
        return this.f12598a[i10];
    }

    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.Collection, java.util.List
    public final int hashCode() {
        int iHashLong = 1;
        for (int i10 = 0; i10 < this.f12599b; i10++) {
            iHashLong = (iHashLong * 31) + Internal.hashLong(this.f12598a[i10]);
        }
        return iHashLong;
    }

    @Override // java.util.AbstractList, java.util.List
    public final int indexOf(Object obj) {
        if (!(obj instanceof Long)) {
            return -1;
        }
        long jLongValue = ((Long) obj).longValue();
        int i10 = this.f12599b;
        for (int i11 = 0; i11 < i10; i11++) {
            if (this.f12598a[i11] == jLongValue) {
                return i11;
            }
        }
        return -1;
    }

    @Override // com.google.protobuf.Internal.ProtobufList
    /* JADX INFO: renamed from: mutableCopyWithCapacity */
    public final Internal.ProtobufList<Long> mutableCopyWithCapacity2(int i10) {
        if (i10 >= this.f12599b) {
            return new w(Arrays.copyOf(this.f12598a, i10), this.f12599b, true);
        }
        throw new IllegalArgumentException();
    }

    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.List
    public final Object remove(int i10) {
        ensureIsMutable();
        a(i10);
        long[] jArr = this.f12598a;
        long j = jArr[i10];
        int i11 = this.f12599b;
        if (i10 < i11 - 1) {
            System.arraycopy(jArr, i10 + 1, jArr, i10, (i11 - i10) - 1);
        }
        this.f12599b--;
        ((AbstractList) this).modCount++;
        return Long.valueOf(j);
    }

    @Override // java.util.AbstractList
    public final void removeRange(int i10, int i11) {
        ensureIsMutable();
        if (i11 < i10) {
            throw new IndexOutOfBoundsException("toIndex < fromIndex");
        }
        long[] jArr = this.f12598a;
        System.arraycopy(jArr, i11, jArr, i10, this.f12599b - i11);
        this.f12599b -= i11 - i10;
        ((AbstractList) this).modCount++;
    }

    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.List
    public final Object set(int i10, Object obj) {
        return Long.valueOf(setLong(i10, ((Long) obj).longValue()));
    }

    @Override // com.google.protobuf.Internal.LongList
    public final long setLong(int i10, long j) {
        ensureIsMutable();
        a(i10);
        long[] jArr = this.f12598a;
        long j10 = jArr[i10];
        jArr[i10] = j;
        return j10;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final int size() {
        return this.f12599b;
    }
}
