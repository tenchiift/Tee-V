package com.google.android.exoplayer2.metadata.id3;

import android.os.Parcel;
import android.os.Parcelable;
import d7.j0;

/* JADX INFO: loaded from: classes.dex */
public final class InternalFrame extends Id3Frame {
    public static final Parcelable.Creator<InternalFrame> CREATOR = new a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f9611b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f9612c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f9613d;

    public class a implements Parcelable.Creator<InternalFrame> {
        @Override // android.os.Parcelable.Creator
        public final InternalFrame createFromParcel(Parcel parcel) {
            return new InternalFrame(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final InternalFrame[] newArray(int i10) {
            return new InternalFrame[i10];
        }
    }

    public InternalFrame(Parcel parcel) {
        super("----");
        String string = parcel.readString();
        int i10 = j0.f21513a;
        this.f9611b = string;
        this.f9612c = parcel.readString();
        this.f9613d = parcel.readString();
    }

    public InternalFrame(String str, String str2, String str3) {
        super("----");
        this.f9611b = str;
        this.f9612c = str2;
        this.f9613d = str3;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && InternalFrame.class == obj.getClass()) {
            InternalFrame internalFrame = (InternalFrame) obj;
            if (j0.a(this.f9612c, internalFrame.f9612c) && j0.a(this.f9611b, internalFrame.f9611b) && j0.a(this.f9613d, internalFrame.f9613d)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        String str = this.f9611b;
        int iHashCode = (527 + (str != null ? str.hashCode() : 0)) * 31;
        String str2 = this.f9612c;
        int iHashCode2 = (iHashCode + (str2 != null ? str2.hashCode() : 0)) * 31;
        String str3 = this.f9613d;
        return iHashCode2 + (str3 != null ? str3.hashCode() : 0);
    }

    @Override // com.google.android.exoplayer2.metadata.id3.Id3Frame
    public final String toString() {
        return this.f9610a + ": domain=" + this.f9611b + ", description=" + this.f9612c;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeString(this.f9610a);
        parcel.writeString(this.f9611b);
        parcel.writeString(this.f9613d);
    }
}
