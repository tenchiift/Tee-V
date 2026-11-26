package com.google.android.exoplayer2.metadata.flac;

import android.os.Parcel;
import android.os.Parcelable;
import c5.u0;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.metadata.Metadata;
import d7.j0;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class PictureFrame implements Metadata.Entry {
    public static final Parcelable.Creator<PictureFrame> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f9568a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f9569b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f9570c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f9571d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f9572e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f9573f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f9574g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final byte[] f9575h;

    public class a implements Parcelable.Creator<PictureFrame> {
        @Override // android.os.Parcelable.Creator
        public final PictureFrame createFromParcel(Parcel parcel) {
            return new PictureFrame(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final PictureFrame[] newArray(int i10) {
            return new PictureFrame[i10];
        }
    }

    public PictureFrame(int i10, String str, String str2, int i11, int i12, int i13, int i14, byte[] bArr) {
        this.f9568a = i10;
        this.f9569b = str;
        this.f9570c = str2;
        this.f9571d = i11;
        this.f9572e = i12;
        this.f9573f = i13;
        this.f9574g = i14;
        this.f9575h = bArr;
    }

    public PictureFrame(Parcel parcel) {
        this.f9568a = parcel.readInt();
        String string = parcel.readString();
        int i10 = j0.f21513a;
        this.f9569b = string;
        this.f9570c = parcel.readString();
        this.f9571d = parcel.readInt();
        this.f9572e = parcel.readInt();
        this.f9573f = parcel.readInt();
        this.f9574g = parcel.readInt();
        this.f9575h = parcel.createByteArray();
    }

    @Override // com.google.android.exoplayer2.metadata.Metadata.Entry
    public final /* synthetic */ byte[] F() {
        return null;
    }

    @Override // com.google.android.exoplayer2.metadata.Metadata.Entry
    public final void b(u0.a aVar) {
        aVar.a(this.f9568a, this.f9575h);
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && PictureFrame.class == obj.getClass()) {
            PictureFrame pictureFrame = (PictureFrame) obj;
            if (this.f9568a == pictureFrame.f9568a && this.f9569b.equals(pictureFrame.f9569b) && this.f9570c.equals(pictureFrame.f9570c) && this.f9571d == pictureFrame.f9571d && this.f9572e == pictureFrame.f9572e && this.f9573f == pictureFrame.f9573f && this.f9574g == pictureFrame.f9574g && Arrays.equals(this.f9575h, pictureFrame.f9575h)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return Arrays.hashCode(this.f9575h) + ((((((((a0.a.a(a0.a.a((527 + this.f9568a) * 31, 31, this.f9569b), 31, this.f9570c) + this.f9571d) * 31) + this.f9572e) * 31) + this.f9573f) * 31) + this.f9574g) * 31);
    }

    @Override // com.google.android.exoplayer2.metadata.Metadata.Entry
    public final /* synthetic */ Format p() {
        return null;
    }

    public final String toString() {
        return "Picture: mimeType=" + this.f9569b + ", description=" + this.f9570c;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeInt(this.f9568a);
        parcel.writeString(this.f9569b);
        parcel.writeString(this.f9570c);
        parcel.writeInt(this.f9571d);
        parcel.writeInt(this.f9572e);
        parcel.writeInt(this.f9573f);
        parcel.writeInt(this.f9574g);
        parcel.writeByteArray(this.f9575h);
    }
}
