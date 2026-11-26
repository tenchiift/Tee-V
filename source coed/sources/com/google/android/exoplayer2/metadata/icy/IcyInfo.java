package com.google.android.exoplayer2.metadata.icy;

import a0.g;
import android.os.Parcel;
import android.os.Parcelable;
import c5.u0;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.metadata.Metadata;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class IcyInfo implements Metadata.Entry {
    public static final Parcelable.Creator<IcyInfo> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final byte[] f9584a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f9585b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f9586c;

    public class a implements Parcelable.Creator<IcyInfo> {
        @Override // android.os.Parcelable.Creator
        public final IcyInfo createFromParcel(Parcel parcel) {
            return new IcyInfo(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final IcyInfo[] newArray(int i10) {
            return new IcyInfo[i10];
        }
    }

    public IcyInfo(Parcel parcel) {
        byte[] bArrCreateByteArray = parcel.createByteArray();
        bArrCreateByteArray.getClass();
        this.f9584a = bArrCreateByteArray;
        this.f9585b = parcel.readString();
        this.f9586c = parcel.readString();
    }

    public IcyInfo(byte[] bArr, String str, String str2) {
        this.f9584a = bArr;
        this.f9585b = str;
        this.f9586c = str2;
    }

    @Override // com.google.android.exoplayer2.metadata.Metadata.Entry
    public final /* synthetic */ byte[] F() {
        return null;
    }

    @Override // com.google.android.exoplayer2.metadata.Metadata.Entry
    public final void b(u0.a aVar) {
        String str = this.f9585b;
        if (str != null) {
            aVar.f5291a = str;
        }
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || IcyInfo.class != obj.getClass()) {
            return false;
        }
        return Arrays.equals(this.f9584a, ((IcyInfo) obj).f9584a);
    }

    public final int hashCode() {
        return Arrays.hashCode(this.f9584a);
    }

    @Override // com.google.android.exoplayer2.metadata.Metadata.Entry
    public final /* synthetic */ Format p() {
        return null;
    }

    public final String toString() {
        return g.c(g.f("ICY: title=\"", this.f9585b, "\", url=\"", this.f9586c, "\", rawMetadata.length=\""), this.f9584a.length, "\"");
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeByteArray(this.f9584a);
        parcel.writeString(this.f9585b);
        parcel.writeString(this.f9586c);
    }
}
