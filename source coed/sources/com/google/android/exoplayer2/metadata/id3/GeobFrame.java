package com.google.android.exoplayer2.metadata.id3;

import android.os.Parcel;
import android.os.Parcelable;
import d7.j0;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class GeobFrame extends Id3Frame {
    public static final Parcelable.Creator<GeobFrame> CREATOR = new a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f9606b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f9607c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f9608d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final byte[] f9609e;

    public class a implements Parcelable.Creator<GeobFrame> {
        @Override // android.os.Parcelable.Creator
        public final GeobFrame createFromParcel(Parcel parcel) {
            return new GeobFrame(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final GeobFrame[] newArray(int i10) {
            return new GeobFrame[i10];
        }
    }

    public GeobFrame(Parcel parcel) {
        super("GEOB");
        String string = parcel.readString();
        int i10 = j0.f21513a;
        this.f9606b = string;
        this.f9607c = parcel.readString();
        this.f9608d = parcel.readString();
        this.f9609e = parcel.createByteArray();
    }

    public GeobFrame(String str, String str2, String str3, byte[] bArr) {
        super("GEOB");
        this.f9606b = str;
        this.f9607c = str2;
        this.f9608d = str3;
        this.f9609e = bArr;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && GeobFrame.class == obj.getClass()) {
            GeobFrame geobFrame = (GeobFrame) obj;
            if (j0.a(this.f9606b, geobFrame.f9606b) && j0.a(this.f9607c, geobFrame.f9607c) && j0.a(this.f9608d, geobFrame.f9608d) && Arrays.equals(this.f9609e, geobFrame.f9609e)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        String str = this.f9606b;
        int iHashCode = (527 + (str != null ? str.hashCode() : 0)) * 31;
        String str2 = this.f9607c;
        int iHashCode2 = (iHashCode + (str2 != null ? str2.hashCode() : 0)) * 31;
        String str3 = this.f9608d;
        return Arrays.hashCode(this.f9609e) + ((iHashCode2 + (str3 != null ? str3.hashCode() : 0)) * 31);
    }

    @Override // com.google.android.exoplayer2.metadata.id3.Id3Frame
    public final String toString() {
        return this.f9610a + ": mimeType=" + this.f9606b + ", filename=" + this.f9607c + ", description=" + this.f9608d;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeString(this.f9606b);
        parcel.writeString(this.f9607c);
        parcel.writeString(this.f9608d);
        parcel.writeByteArray(this.f9609e);
    }
}
