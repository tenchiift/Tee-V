package com.google.android.exoplayer2.metadata.id3;

import android.os.Parcel;
import android.os.Parcelable;
import d7.j0;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class ChapterTocFrame extends Id3Frame {
    public static final Parcelable.Creator<ChapterTocFrame> CREATOR = new a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f9598b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f9599c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f9600d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String[] f9601e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Id3Frame[] f9602f;

    public class a implements Parcelable.Creator<ChapterTocFrame> {
        @Override // android.os.Parcelable.Creator
        public final ChapterTocFrame createFromParcel(Parcel parcel) {
            return new ChapterTocFrame(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final ChapterTocFrame[] newArray(int i10) {
            return new ChapterTocFrame[i10];
        }
    }

    public ChapterTocFrame(Parcel parcel) {
        super("CTOC");
        String string = parcel.readString();
        int i10 = j0.f21513a;
        this.f9598b = string;
        this.f9599c = parcel.readByte() != 0;
        this.f9600d = parcel.readByte() != 0;
        this.f9601e = parcel.createStringArray();
        int i11 = parcel.readInt();
        this.f9602f = new Id3Frame[i11];
        for (int i12 = 0; i12 < i11; i12++) {
            this.f9602f[i12] = (Id3Frame) parcel.readParcelable(Id3Frame.class.getClassLoader());
        }
    }

    public ChapterTocFrame(String str, boolean z10, boolean z11, String[] strArr, Id3Frame[] id3FrameArr) {
        super("CTOC");
        this.f9598b = str;
        this.f9599c = z10;
        this.f9600d = z11;
        this.f9601e = strArr;
        this.f9602f = id3FrameArr;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && ChapterTocFrame.class == obj.getClass()) {
            ChapterTocFrame chapterTocFrame = (ChapterTocFrame) obj;
            if (this.f9599c == chapterTocFrame.f9599c && this.f9600d == chapterTocFrame.f9600d && j0.a(this.f9598b, chapterTocFrame.f9598b) && Arrays.equals(this.f9601e, chapterTocFrame.f9601e) && Arrays.equals(this.f9602f, chapterTocFrame.f9602f)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        int i10 = (((527 + (this.f9599c ? 1 : 0)) * 31) + (this.f9600d ? 1 : 0)) * 31;
        String str = this.f9598b;
        return i10 + (str != null ? str.hashCode() : 0);
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeString(this.f9598b);
        parcel.writeByte(this.f9599c ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.f9600d ? (byte) 1 : (byte) 0);
        parcel.writeStringArray(this.f9601e);
        Id3Frame[] id3FrameArr = this.f9602f;
        parcel.writeInt(id3FrameArr.length);
        for (Id3Frame id3Frame : id3FrameArr) {
            parcel.writeParcelable(id3Frame, 0);
        }
    }
}
