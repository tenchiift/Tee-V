package com.google.android.exoplayer2.offline;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public final class StreamKey implements Comparable, Parcelable {
    public static final Parcelable.Creator<StreamKey> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f9684a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f9685b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f9686c;

    public class a implements Parcelable.Creator<StreamKey> {
        @Override // android.os.Parcelable.Creator
        public final StreamKey createFromParcel(Parcel parcel) {
            return new StreamKey(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final StreamKey[] newArray(int i10) {
            return new StreamKey[i10];
        }
    }

    public StreamKey() {
        this.f9684a = -1;
        this.f9685b = -1;
        this.f9686c = -1;
    }

    public StreamKey(Parcel parcel) {
        this.f9684a = parcel.readInt();
        this.f9685b = parcel.readInt();
        this.f9686c = parcel.readInt();
    }

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        StreamKey streamKey = (StreamKey) obj;
        int i10 = this.f9684a - streamKey.f9684a;
        if (i10 != 0) {
            return i10;
        }
        int i11 = this.f9685b - streamKey.f9685b;
        return i11 == 0 ? this.f9686c - streamKey.f9686c : i11;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && StreamKey.class == obj.getClass()) {
            StreamKey streamKey = (StreamKey) obj;
            if (this.f9684a == streamKey.f9684a && this.f9685b == streamKey.f9685b && this.f9686c == streamKey.f9686c) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return (((this.f9684a * 31) + this.f9685b) * 31) + this.f9686c;
    }

    public final String toString() {
        return this.f9684a + "." + this.f9685b + "." + this.f9686c;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeInt(this.f9684a);
        parcel.writeInt(this.f9685b);
        parcel.writeInt(this.f9686c);
    }
}
