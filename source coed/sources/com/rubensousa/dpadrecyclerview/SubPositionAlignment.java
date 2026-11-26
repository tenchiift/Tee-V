package com.rubensousa.dpadrecyclerview;

import a0.g;
import android.os.Parcel;
import android.os.Parcelable;
import za.r;

/* JADX INFO: loaded from: classes3.dex */
public final class SubPositionAlignment implements r, Parcelable {
    public static final a CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f21132a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final float f21133b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f21134c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f21135d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f21136e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f21137f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f21138g;

    public static final class a implements Parcelable.Creator<SubPositionAlignment> {
        @Override // android.os.Parcelable.Creator
        public final SubPositionAlignment createFromParcel(Parcel parcel) {
            return new SubPositionAlignment(parcel.readInt(), parcel.readFloat(), parcel.readByte() != 0, parcel.readByte() != 0, parcel.readByte() != 0, parcel.readInt(), parcel.readInt());
        }

        @Override // android.os.Parcelable.Creator
        public final SubPositionAlignment[] newArray(int i10) {
            return new SubPositionAlignment[i10];
        }
    }

    public SubPositionAlignment() {
        this(0, 0.5f, true, false, false, -1, -1);
    }

    public SubPositionAlignment(int i10, float f10, boolean z10, boolean z11, boolean z12, int i11, int i12) {
        this.f21132a = i10;
        this.f21133b = f10;
        this.f21134c = z10;
        this.f21135d = z11;
        this.f21136e = z12;
        this.f21137f = i11;
        this.f21138g = i12;
        if (0.0f > f10 || f10 > 1.0f) {
            throw new IllegalArgumentException("fraction must be a value between 0f and 1f");
        }
    }

    @Override // za.r
    public final boolean a() {
        return this.f21134c;
    }

    @Override // za.r
    public final boolean c() {
        return this.f21135d;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    @Override // za.r
    public final boolean e() {
        return this.f21136e;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof SubPositionAlignment)) {
            return false;
        }
        SubPositionAlignment subPositionAlignment = (SubPositionAlignment) obj;
        return this.f21132a == subPositionAlignment.f21132a && Float.compare(this.f21133b, subPositionAlignment.f21133b) == 0 && this.f21134c == subPositionAlignment.f21134c && this.f21135d == subPositionAlignment.f21135d && this.f21136e == subPositionAlignment.f21136e && this.f21137f == subPositionAlignment.f21137f && this.f21138g == subPositionAlignment.f21138g;
    }

    @Override // za.r
    public final float f() {
        return this.f21133b;
    }

    @Override // za.r
    public final int getOffset() {
        return this.f21132a;
    }

    public final int hashCode() {
        return ((((((((((Float.floatToIntBits(this.f21133b) + (this.f21132a * 31)) * 31) + (this.f21134c ? 1231 : 1237)) * 31) + (this.f21135d ? 1231 : 1237)) * 31) + (this.f21136e ? 1231 : 1237)) * 31) + this.f21137f) * 31) + this.f21138g;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("SubPositionAlignment(offset=");
        sb2.append(this.f21132a);
        sb2.append(", fraction=");
        sb2.append(this.f21133b);
        sb2.append(", isFractionEnabled=");
        sb2.append(this.f21134c);
        sb2.append(", includePadding=");
        sb2.append(this.f21135d);
        sb2.append(", alignToBaseline=");
        sb2.append(this.f21136e);
        sb2.append(", alignmentViewId=");
        sb2.append(this.f21137f);
        sb2.append(", focusViewId=");
        return g.c(sb2, this.f21138g, ")");
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeInt(this.f21132a);
        parcel.writeFloat(this.f21133b);
        parcel.writeByte(this.f21134c ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.f21135d ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.f21136e ? (byte) 1 : (byte) 0);
        parcel.writeInt(this.f21137f);
        parcel.writeInt(this.f21138g);
    }
}
