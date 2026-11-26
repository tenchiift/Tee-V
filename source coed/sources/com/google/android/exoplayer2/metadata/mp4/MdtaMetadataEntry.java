package com.google.android.exoplayer2.metadata.mp4;

import android.os.Parcel;
import android.os.Parcelable;
import c5.u0;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.metadata.Metadata;
import d7.j0;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class MdtaMetadataEntry implements Metadata.Entry {
    public static final Parcelable.Creator<MdtaMetadataEntry> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f9625a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final byte[] f9626b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f9627c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f9628d;

    public class a implements Parcelable.Creator<MdtaMetadataEntry> {
        @Override // android.os.Parcelable.Creator
        public final MdtaMetadataEntry createFromParcel(Parcel parcel) {
            return new MdtaMetadataEntry(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final MdtaMetadataEntry[] newArray(int i10) {
            return new MdtaMetadataEntry[i10];
        }
    }

    public MdtaMetadataEntry(int i10, int i11, String str, byte[] bArr) {
        this.f9625a = str;
        this.f9626b = bArr;
        this.f9627c = i10;
        this.f9628d = i11;
    }

    public MdtaMetadataEntry(Parcel parcel) {
        String string = parcel.readString();
        int i10 = j0.f21513a;
        this.f9625a = string;
        this.f9626b = parcel.createByteArray();
        this.f9627c = parcel.readInt();
        this.f9628d = parcel.readInt();
    }

    @Override // com.google.android.exoplayer2.metadata.Metadata.Entry
    public final /* synthetic */ byte[] F() {
        return null;
    }

    @Override // com.google.android.exoplayer2.metadata.Metadata.Entry
    public final /* synthetic */ void b(u0.a aVar) {
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && MdtaMetadataEntry.class == obj.getClass()) {
            MdtaMetadataEntry mdtaMetadataEntry = (MdtaMetadataEntry) obj;
            if (this.f9625a.equals(mdtaMetadataEntry.f9625a) && Arrays.equals(this.f9626b, mdtaMetadataEntry.f9626b) && this.f9627c == mdtaMetadataEntry.f9627c && this.f9628d == mdtaMetadataEntry.f9628d) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return ((((Arrays.hashCode(this.f9626b) + a0.a.a(527, 31, this.f9625a)) * 31) + this.f9627c) * 31) + this.f9628d;
    }

    @Override // com.google.android.exoplayer2.metadata.Metadata.Entry
    public final /* synthetic */ Format p() {
        return null;
    }

    public final String toString() {
        return "mdta: key=" + this.f9625a;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeString(this.f9625a);
        parcel.writeByteArray(this.f9626b);
        parcel.writeInt(this.f9627c);
        parcel.writeInt(this.f9628d);
    }
}
