package com.google.android.exoplayer;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class ColorInfo implements Parcelable {
    public static final Parcelable.Creator<ColorInfo> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f9380a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f9381b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f9382c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final byte[] f9383d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f9384e;

    public static class a implements Parcelable.Creator<ColorInfo> {
        @Override // android.os.Parcelable.Creator
        public final ColorInfo createFromParcel(Parcel parcel) {
            return new ColorInfo(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final ColorInfo[] newArray(int i10) {
            return new ColorInfo[0];
        }
    }

    public ColorInfo(int i10, int i11, byte[] bArr, int i12) {
        this.f9380a = i10;
        this.f9381b = i11;
        this.f9382c = i12;
        this.f9383d = bArr;
    }

    public ColorInfo(Parcel parcel) {
        this.f9380a = parcel.readInt();
        this.f9381b = parcel.readInt();
        this.f9382c = parcel.readInt();
        this.f9383d = parcel.readInt() != 0 ? parcel.createByteArray() : null;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && ColorInfo.class == obj.getClass()) {
            ColorInfo colorInfo = (ColorInfo) obj;
            if (this.f9380a == colorInfo.f9380a && this.f9381b == colorInfo.f9381b && this.f9382c == colorInfo.f9382c && Arrays.equals(this.f9383d, colorInfo.f9383d)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        if (this.f9384e == 0) {
            this.f9384e = Arrays.hashCode(this.f9383d) + ((((((527 + this.f9380a) * 31) + this.f9381b) * 31) + this.f9382c) * 31);
        }
        return this.f9384e;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("ColorInfo(");
        sb2.append(this.f9380a);
        sb2.append(", ");
        sb2.append(this.f9381b);
        sb2.append(", ");
        sb2.append(this.f9382c);
        sb2.append(", ");
        sb2.append(this.f9383d != null);
        sb2.append(")");
        return sb2.toString();
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeInt(this.f9380a);
        parcel.writeInt(this.f9381b);
        parcel.writeInt(this.f9382c);
        byte[] bArr = this.f9383d;
        parcel.writeInt(bArr != null ? 1 : 0);
        if (bArr != null) {
            parcel.writeByteArray(bArr);
        }
    }
}
