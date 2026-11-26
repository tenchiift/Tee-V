package com.google.android.exoplayer2.metadata.id3;

import android.os.Parcel;
import android.os.Parcelable;
import d7.j0;

/* JADX INFO: loaded from: classes.dex */
public final class CommentFrame extends Id3Frame {
    public static final Parcelable.Creator<CommentFrame> CREATOR = new a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f9603b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f9604c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f9605d;

    public class a implements Parcelable.Creator<CommentFrame> {
        @Override // android.os.Parcelable.Creator
        public final CommentFrame createFromParcel(Parcel parcel) {
            return new CommentFrame(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final CommentFrame[] newArray(int i10) {
            return new CommentFrame[i10];
        }
    }

    public CommentFrame(Parcel parcel) {
        super("COMM");
        String string = parcel.readString();
        int i10 = j0.f21513a;
        this.f9603b = string;
        this.f9604c = parcel.readString();
        this.f9605d = parcel.readString();
    }

    public CommentFrame(String str, String str2, String str3) {
        super("COMM");
        this.f9603b = str;
        this.f9604c = str2;
        this.f9605d = str3;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && CommentFrame.class == obj.getClass()) {
            CommentFrame commentFrame = (CommentFrame) obj;
            if (j0.a(this.f9604c, commentFrame.f9604c) && j0.a(this.f9603b, commentFrame.f9603b) && j0.a(this.f9605d, commentFrame.f9605d)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        String str = this.f9603b;
        int iHashCode = (527 + (str != null ? str.hashCode() : 0)) * 31;
        String str2 = this.f9604c;
        int iHashCode2 = (iHashCode + (str2 != null ? str2.hashCode() : 0)) * 31;
        String str3 = this.f9605d;
        return iHashCode2 + (str3 != null ? str3.hashCode() : 0);
    }

    @Override // com.google.android.exoplayer2.metadata.id3.Id3Frame
    public final String toString() {
        return this.f9610a + ": language=" + this.f9603b + ", description=" + this.f9604c;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeString(this.f9610a);
        parcel.writeString(this.f9603b);
        parcel.writeString(this.f9605d);
    }
}
