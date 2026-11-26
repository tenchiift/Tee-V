package com.google.android.exoplayer2.video;

import android.os.Parcel;
import android.os.Parcelable;
import d7.j0;
import java.util.Arrays;
import org.checkerframework.dataflow.qual.Pure;

/* JADX INFO: loaded from: classes.dex */
public final class ColorInfo implements Parcelable {
    public static final Parcelable.Creator<ColorInfo> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f10259a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f10260b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f10261c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final byte[] f10262d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f10263e;

    public class a implements Parcelable.Creator<ColorInfo> {
        @Override // android.os.Parcelable.Creator
        public final ColorInfo createFromParcel(Parcel parcel) {
            return new ColorInfo(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final ColorInfo[] newArray(int i10) {
            return new ColorInfo[i10];
        }
    }

    public ColorInfo(int i10, int i11, byte[] bArr, int i12) {
        this.f10259a = i10;
        this.f10260b = i11;
        this.f10261c = i12;
        this.f10262d = bArr;
    }

    public ColorInfo(Parcel parcel) {
        this.f10259a = parcel.readInt();
        this.f10260b = parcel.readInt();
        this.f10261c = parcel.readInt();
        int i10 = j0.f21513a;
        this.f10262d = parcel.readInt() != 0 ? parcel.createByteArray() : null;
    }

    @Pure
    public static int a(int i10) {
        if (i10 == 1) {
            return 1;
        }
        if (i10 != 9) {
            return (i10 == 4 || i10 == 5 || i10 == 6 || i10 == 7) ? 2 : -1;
        }
        return 6;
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
            if (this.f10259a == colorInfo.f10259a && this.f10260b == colorInfo.f10260b && this.f10261c == colorInfo.f10261c && Arrays.equals(this.f10262d, colorInfo.f10262d)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        if (this.f10263e == 0) {
            this.f10263e = Arrays.hashCode(this.f10262d) + ((((((527 + this.f10259a) * 31) + this.f10260b) * 31) + this.f10261c) * 31);
        }
        return this.f10263e;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("ColorInfo(");
        sb2.append(this.f10259a);
        sb2.append(", ");
        sb2.append(this.f10260b);
        sb2.append(", ");
        sb2.append(this.f10261c);
        sb2.append(", ");
        sb2.append(this.f10262d != null);
        sb2.append(")");
        return sb2.toString();
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeInt(this.f10259a);
        parcel.writeInt(this.f10260b);
        parcel.writeInt(this.f10261c);
        byte[] bArr = this.f10262d;
        int i11 = bArr != null ? 1 : 0;
        int i12 = j0.f21513a;
        parcel.writeInt(i11);
        if (bArr != null) {
            parcel.writeByteArray(bArr);
        }
    }
}
