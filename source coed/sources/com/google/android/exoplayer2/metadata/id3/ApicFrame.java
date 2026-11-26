package com.google.android.exoplayer2.metadata.id3;

import android.os.Parcel;
import android.os.Parcelable;
import c5.u0;
import d7.j0;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class ApicFrame extends Id3Frame {
    public static final Parcelable.Creator<ApicFrame> CREATOR = new a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f9587b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f9588c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f9589d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final byte[] f9590e;

    public class a implements Parcelable.Creator<ApicFrame> {
        @Override // android.os.Parcelable.Creator
        public final ApicFrame createFromParcel(Parcel parcel) {
            return new ApicFrame(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final ApicFrame[] newArray(int i10) {
            return new ApicFrame[i10];
        }
    }

    public ApicFrame(Parcel parcel) {
        super("APIC");
        String string = parcel.readString();
        int i10 = j0.f21513a;
        this.f9587b = string;
        this.f9588c = parcel.readString();
        this.f9589d = parcel.readInt();
        this.f9590e = parcel.createByteArray();
    }

    public ApicFrame(String str, String str2, int i10, byte[] bArr) {
        super("APIC");
        this.f9587b = str;
        this.f9588c = str2;
        this.f9589d = i10;
        this.f9590e = bArr;
    }

    @Override // com.google.android.exoplayer2.metadata.id3.Id3Frame, com.google.android.exoplayer2.metadata.Metadata.Entry
    public final void b(u0.a aVar) {
        aVar.a(this.f9589d, this.f9590e);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && ApicFrame.class == obj.getClass()) {
            ApicFrame apicFrame = (ApicFrame) obj;
            if (this.f9589d == apicFrame.f9589d && j0.a(this.f9587b, apicFrame.f9587b) && j0.a(this.f9588c, apicFrame.f9588c) && Arrays.equals(this.f9590e, apicFrame.f9590e)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        int i10 = (527 + this.f9589d) * 31;
        String str = this.f9587b;
        int iHashCode = (i10 + (str != null ? str.hashCode() : 0)) * 31;
        String str2 = this.f9588c;
        return Arrays.hashCode(this.f9590e) + ((iHashCode + (str2 != null ? str2.hashCode() : 0)) * 31);
    }

    @Override // com.google.android.exoplayer2.metadata.id3.Id3Frame
    public final String toString() {
        return this.f9610a + ": mimeType=" + this.f9587b + ", description=" + this.f9588c;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeString(this.f9587b);
        parcel.writeString(this.f9588c);
        parcel.writeInt(this.f9589d);
        parcel.writeByteArray(this.f9590e);
    }
}
