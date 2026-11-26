package com.google.protobuf;

import com.huawei.hms.framework.common.NetworkUtil;
import java.util.AbstractList;
import java.util.Arrays;
import java.util.Collection;
import java.util.RandomAccess;

/* JADX INFO: loaded from: classes.dex */
public final class m extends a implements Internal.FloatList, RandomAccess, l0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final m f12525c = new m(new float[0], 0, false);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public float[] f12526a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f12527b;

    public m() {
        this(new float[10], 0, true);
    }

    public m(float[] fArr, int i10, boolean z10) {
        super(z10);
        this.f12526a = fArr;
        this.f12527b = i10;
    }

    public final void a(int i10) {
        if (i10 < 0 || i10 >= this.f12527b) {
            StringBuilder sbB = androidx.appcompat.widget.p.b(i10, "Index:", ", Size:");
            sbB.append(this.f12527b);
            throw new IndexOutOfBoundsException(sbB.toString());
        }
    }

    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.List
    public final void add(int i10, Object obj) {
        int i11;
        float fFloatValue = ((Float) obj).floatValue();
        ensureIsMutable();
        if (i10 < 0 || i10 > (i11 = this.f12527b)) {
            StringBuilder sbB = androidx.appcompat.widget.p.b(i10, "Index:", ", Size:");
            sbB.append(this.f12527b);
            throw new IndexOutOfBoundsException(sbB.toString());
        }
        float[] fArr = this.f12526a;
        if (i11 < fArr.length) {
            System.arraycopy(fArr, i10, fArr, i10 + 1, i11 - i10);
        } else {
            float[] fArr2 = new float[androidx.appcompat.app.r.a(i11, 3, 2, 1)];
            System.arraycopy(fArr, 0, fArr2, 0, i10);
            System.arraycopy(this.f12526a, i10, fArr2, i10 + 1, this.f12527b - i10);
            this.f12526a = fArr2;
        }
        this.f12526a[i10] = fFloatValue;
        this.f12527b++;
        ((AbstractList) this).modCount++;
    }

    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean add(Object obj) {
        addFloat(((Float) obj).floatValue());
        return true;
    }

    @Override // com.google.protobuf.a, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean addAll(Collection<? extends Float> collection) {
        ensureIsMutable();
        Internal.checkNotNull(collection);
        if (!(collection instanceof m)) {
            return super.addAll(collection);
        }
        m mVar = (m) collection;
        int i10 = mVar.f12527b;
        if (i10 == 0) {
            return false;
        }
        int i11 = this.f12527b;
        if (NetworkUtil.UNAVAILABLE - i11 < i10) {
            throw new OutOfMemoryError();
        }
        int i12 = i11 + i10;
        float[] fArr = this.f12526a;
        if (i12 > fArr.length) {
            this.f12526a = Arrays.copyOf(fArr, i12);
        }
        System.arraycopy(mVar.f12526a, 0, this.f12526a, this.f12527b, mVar.f12527b);
        this.f12527b = i12;
        ((AbstractList) this).modCount++;
        return true;
    }

    @Override // com.google.protobuf.Internal.FloatList
    public final void addFloat(float f10) {
        ensureIsMutable();
        int i10 = this.f12527b;
        float[] fArr = this.f12526a;
        if (i10 == fArr.length) {
            float[] fArr2 = new float[androidx.appcompat.app.r.a(i10, 3, 2, 1)];
            System.arraycopy(fArr, 0, fArr2, 0, i10);
            this.f12526a = fArr2;
        }
        float[] fArr3 = this.f12526a;
        int i11 = this.f12527b;
        this.f12527b = i11 + 1;
        fArr3[i11] = f10;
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
        if (!(obj instanceof m)) {
            return super.equals(obj);
        }
        m mVar = (m) obj;
        if (this.f12527b != mVar.f12527b) {
            return false;
        }
        float[] fArr = mVar.f12526a;
        for (int i10 = 0; i10 < this.f12527b; i10++) {
            if (Float.floatToIntBits(this.f12526a[i10]) != Float.floatToIntBits(fArr[i10])) {
                return false;
            }
        }
        return true;
    }

    @Override // java.util.AbstractList, java.util.List
    public final Object get(int i10) {
        return Float.valueOf(getFloat(i10));
    }

    @Override // com.google.protobuf.Internal.FloatList
    public final float getFloat(int i10) {
        a(i10);
        return this.f12526a[i10];
    }

    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.Collection, java.util.List
    public final int hashCode() {
        int iFloatToIntBits = 1;
        for (int i10 = 0; i10 < this.f12527b; i10++) {
            iFloatToIntBits = (iFloatToIntBits * 31) + Float.floatToIntBits(this.f12526a[i10]);
        }
        return iFloatToIntBits;
    }

    @Override // java.util.AbstractList, java.util.List
    public final int indexOf(Object obj) {
        if (!(obj instanceof Float)) {
            return -1;
        }
        float fFloatValue = ((Float) obj).floatValue();
        int i10 = this.f12527b;
        for (int i11 = 0; i11 < i10; i11++) {
            if (this.f12526a[i11] == fFloatValue) {
                return i11;
            }
        }
        return -1;
    }

    @Override // com.google.protobuf.Internal.ProtobufList
    /* JADX INFO: renamed from: mutableCopyWithCapacity */
    public final Internal.ProtobufList<Float> mutableCopyWithCapacity2(int i10) {
        if (i10 >= this.f12527b) {
            return new m(Arrays.copyOf(this.f12526a, i10), this.f12527b, true);
        }
        throw new IllegalArgumentException();
    }

    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.List
    public final Object remove(int i10) {
        ensureIsMutable();
        a(i10);
        float[] fArr = this.f12526a;
        float f10 = fArr[i10];
        int i11 = this.f12527b;
        if (i10 < i11 - 1) {
            System.arraycopy(fArr, i10 + 1, fArr, i10, (i11 - i10) - 1);
        }
        this.f12527b--;
        ((AbstractList) this).modCount++;
        return Float.valueOf(f10);
    }

    @Override // java.util.AbstractList
    public final void removeRange(int i10, int i11) {
        ensureIsMutable();
        if (i11 < i10) {
            throw new IndexOutOfBoundsException("toIndex < fromIndex");
        }
        float[] fArr = this.f12526a;
        System.arraycopy(fArr, i11, fArr, i10, this.f12527b - i11);
        this.f12527b -= i11 - i10;
        ((AbstractList) this).modCount++;
    }

    @Override // com.google.protobuf.a, java.util.AbstractList, java.util.List
    public final Object set(int i10, Object obj) {
        return Float.valueOf(setFloat(i10, ((Float) obj).floatValue()));
    }

    @Override // com.google.protobuf.Internal.FloatList
    public final float setFloat(int i10, float f10) {
        ensureIsMutable();
        a(i10);
        float[] fArr = this.f12526a;
        float f11 = fArr[i10];
        fArr[i10] = f10;
        return f11;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final int size() {
        return this.f12527b;
    }
}
