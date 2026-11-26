package com.google.android.exoplayer2.metadata.id3;

import android.os.Parcel;
import android.os.Parcelable;
import d7.j0;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class ChapterFrame extends Id3Frame {
    public static final Parcelable.Creator<ChapterFrame> CREATOR = new a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f9592b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f9593c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f9594d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f9595e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final long f9596f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Id3Frame[] f9597g;

    public class a implements Parcelable.Creator<ChapterFrame> {
        @Override // android.os.Parcelable.Creator
        public final ChapterFrame createFromParcel(Parcel parcel) {
            return new ChapterFrame(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final ChapterFrame[] newArray(int i10) {
            return new ChapterFrame[i10];
        }
    }

    public ChapterFrame(Parcel parcel) {
        super("CHAP");
        String string = parcel.readString();
        int i10 = j0.f21513a;
        this.f9592b = string;
        this.f9593c = parcel.readInt();
        this.f9594d = parcel.readInt();
        this.f9595e = parcel.readLong();
        this.f9596f = parcel.readLong();
        int i11 = parcel.readInt();
        this.f9597g = new Id3Frame[i11];
        for (int i12 = 0; i12 < i11; i12++) {
            this.f9597g[i12] = (Id3Frame) parcel.readParcelable(Id3Frame.class.getClassLoader());
        }
    }

    public ChapterFrame(String str, int i10, int i11, long j, long j10, Id3Frame[] id3FrameArr) {
        super("CHAP");
        this.f9592b = str;
        this.f9593c = i10;
        this.f9594d = i11;
        this.f9595e = j;
        this.f9596f = j10;
        this.f9597g = id3FrameArr;
    }

    @Override // com.google.android.exoplayer2.metadata.id3.Id3Frame, android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && ChapterFrame.class == obj.getClass()) {
            ChapterFrame chapterFrame = (ChapterFrame) obj;
            if (this.f9593c == chapterFrame.f9593c && this.f9594d == chapterFrame.f9594d && this.f9595e == chapterFrame.f9595e && this.f9596f == chapterFrame.f9596f && j0.a(this.f9592b, chapterFrame.f9592b) && Arrays.equals(this.f9597g, chapterFrame.f9597g)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        int i10 = (((((((527 + this.f9593c) * 31) + this.f9594d) * 31) + ((int) this.f9595e)) * 31) + ((int) this.f9596f)) * 31;
        String str = this.f9592b;
        return i10 + (str != null ? str.hashCode() : 0);
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeString(this.f9592b);
        parcel.writeInt(this.f9593c);
        parcel.writeInt(this.f9594d);
        parcel.writeLong(this.f9595e);
        parcel.writeLong(this.f9596f);
        Id3Frame[] id3FrameArr = this.f9597g;
        parcel.writeInt(id3FrameArr.length);
        for (Id3Frame id3Frame : id3FrameArr) {
            parcel.writeParcelable(id3Frame, 0);
        }
    }
}
