package com.google.android.exoplayer2.metadata.id3;

import android.os.Parcel;
import android.os.Parcelable;
import d7.j0;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class MlltFrame extends Id3Frame {
    public static final Parcelable.Creator<MlltFrame> CREATOR = new a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f9614b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f9615c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f9616d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int[] f9617e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int[] f9618f;

    public class a implements Parcelable.Creator<MlltFrame> {
        @Override // android.os.Parcelable.Creator
        public final MlltFrame createFromParcel(Parcel parcel) {
            return new MlltFrame(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final MlltFrame[] newArray(int i10) {
            return new MlltFrame[i10];
        }
    }

    public MlltFrame(int i10, int i11, int i12, int[] iArr, int[] iArr2) {
        super("MLLT");
        this.f9614b = i10;
        this.f9615c = i11;
        this.f9616d = i12;
        this.f9617e = iArr;
        this.f9618f = iArr2;
    }

    public MlltFrame(Parcel parcel) {
        super("MLLT");
        this.f9614b = parcel.readInt();
        this.f9615c = parcel.readInt();
        this.f9616d = parcel.readInt();
        int[] iArrCreateIntArray = parcel.createIntArray();
        int i10 = j0.f21513a;
        this.f9617e = iArrCreateIntArray;
        this.f9618f = parcel.createIntArray();
    }

    @Override // com.google.android.exoplayer2.metadata.id3.Id3Frame, android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && MlltFrame.class == obj.getClass()) {
            MlltFrame mlltFrame = (MlltFrame) obj;
            if (this.f9614b == mlltFrame.f9614b && this.f9615c == mlltFrame.f9615c && this.f9616d == mlltFrame.f9616d && Arrays.equals(this.f9617e, mlltFrame.f9617e) && Arrays.equals(this.f9618f, mlltFrame.f9618f)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return Arrays.hashCode(this.f9618f) + ((Arrays.hashCode(this.f9617e) + ((((((527 + this.f9614b) * 31) + this.f9615c) * 31) + this.f9616d) * 31)) * 31);
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeInt(this.f9614b);
        parcel.writeInt(this.f9615c);
        parcel.writeInt(this.f9616d);
        parcel.writeIntArray(this.f9617e);
        parcel.writeIntArray(this.f9618f);
    }
}
