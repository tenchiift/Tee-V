package com.google.android.exoplayer2.source;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class TrackGroupArray implements Parcelable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f9692a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final TrackGroup[] f9693b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f9694c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final TrackGroupArray f9691d = new TrackGroupArray(new TrackGroup[0]);
    public static final Parcelable.Creator<TrackGroupArray> CREATOR = new a();

    public class a implements Parcelable.Creator<TrackGroupArray> {
        @Override // android.os.Parcelable.Creator
        public final TrackGroupArray createFromParcel(Parcel parcel) {
            return new TrackGroupArray(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final TrackGroupArray[] newArray(int i10) {
            return new TrackGroupArray[i10];
        }
    }

    public TrackGroupArray(Parcel parcel) {
        int i10 = parcel.readInt();
        this.f9692a = i10;
        this.f9693b = new TrackGroup[i10];
        for (int i11 = 0; i11 < this.f9692a; i11++) {
            this.f9693b[i11] = (TrackGroup) parcel.readParcelable(TrackGroup.class.getClassLoader());
        }
    }

    public TrackGroupArray(TrackGroup... trackGroupArr) {
        this.f9693b = trackGroupArr;
        this.f9692a = trackGroupArr.length;
    }

    public final int a(TrackGroup trackGroup) {
        for (int i10 = 0; i10 < this.f9692a; i10++) {
            if (this.f9693b[i10] == trackGroup) {
                return i10;
            }
        }
        return -1;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && TrackGroupArray.class == obj.getClass()) {
            TrackGroupArray trackGroupArray = (TrackGroupArray) obj;
            if (this.f9692a == trackGroupArray.f9692a && Arrays.equals(this.f9693b, trackGroupArray.f9693b)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        if (this.f9694c == 0) {
            this.f9694c = Arrays.hashCode(this.f9693b);
        }
        return this.f9694c;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        int i11 = this.f9692a;
        parcel.writeInt(i11);
        for (int i12 = 0; i12 < i11; i12++) {
            parcel.writeParcelable(this.f9693b[i12], 0);
        }
    }
}
