package com.rubensousa.dpadrecyclerview;

import android.os.Parcel;
import android.os.Parcelable;
import za.r;

/* JADX INFO: loaded from: classes3.dex */
public final class ChildAlignment implements r, Parcelable {
    public static final a CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f21108a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final float f21109b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f21110c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f21111d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f21112e;

    public static final class a implements Parcelable.Creator<ChildAlignment> {
        @Override // android.os.Parcelable.Creator
        public final ChildAlignment createFromParcel(Parcel parcel) {
            return new ChildAlignment(parcel.readInt(), parcel.readFloat(), parcel.readByte() != 0, parcel.readByte() != 0, parcel.readByte() != 0);
        }

        @Override // android.os.Parcelable.Creator
        public final ChildAlignment[] newArray(int i10) {
            return new ChildAlignment[i10];
        }
    }

    public /* synthetic */ ChildAlignment(int i10, float f10, boolean z10, int i11) {
        this((i11 & 1) != 0 ? 0 : i10, (i11 & 2) != 0 ? 0.5f : f10, (i11 & 4) != 0 ? true : z10, false, false);
    }

    public ChildAlignment(int i10, float f10, boolean z10, boolean z11, boolean z12) {
        this.f21108a = i10;
        this.f21109b = f10;
        this.f21110c = z10;
        this.f21111d = z11;
        this.f21112e = z12;
        if (0.0f > f10 || f10 > 1.0f) {
            throw new IllegalArgumentException("fraction must be a value between 0f and 1f");
        }
    }

    @Override // za.r
    public final boolean a() {
        return this.f21110c;
    }

    @Override // za.r
    public final boolean c() {
        return this.f21111d;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    @Override // za.r
    public final boolean e() {
        return this.f21112e;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof ChildAlignment)) {
            return false;
        }
        ChildAlignment childAlignment = (ChildAlignment) obj;
        return this.f21108a == childAlignment.f21108a && Float.compare(this.f21109b, childAlignment.f21109b) == 0 && this.f21110c == childAlignment.f21110c && this.f21111d == childAlignment.f21111d && this.f21112e == childAlignment.f21112e;
    }

    @Override // za.r
    public final float f() {
        return this.f21109b;
    }

    @Override // za.r
    public final int getOffset() {
        return this.f21108a;
    }

    public final int hashCode() {
        return ((((((Float.floatToIntBits(this.f21109b) + (this.f21108a * 31)) * 31) + (this.f21110c ? 1231 : 1237)) * 31) + (this.f21111d ? 1231 : 1237)) * 31) + (this.f21112e ? 1231 : 1237);
    }

    public final String toString() {
        return "ChildAlignment(offset=" + this.f21108a + ", fraction=" + this.f21109b + ", isFractionEnabled=" + this.f21110c + ", includePadding=" + this.f21111d + ", alignToBaseline=" + this.f21112e + ")";
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeInt(this.f21108a);
        parcel.writeFloat(this.f21109b);
        parcel.writeByte(this.f21110c ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.f21111d ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.f21112e ? (byte) 1 : (byte) 0);
    }
}
