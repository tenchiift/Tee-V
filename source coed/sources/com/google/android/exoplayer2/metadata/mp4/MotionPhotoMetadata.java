package com.google.android.exoplayer2.metadata.mp4;

import android.os.Parcel;
import android.os.Parcelable;
import c5.u0;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.metadata.Metadata;

/* JADX INFO: loaded from: classes.dex */
public final class MotionPhotoMetadata implements Metadata.Entry {
    public static final Parcelable.Creator<MotionPhotoMetadata> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f9629a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f9630b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f9631c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f9632d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f9633e;

    public class a implements Parcelable.Creator<MotionPhotoMetadata> {
        @Override // android.os.Parcelable.Creator
        public final MotionPhotoMetadata createFromParcel(Parcel parcel) {
            return new MotionPhotoMetadata(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final MotionPhotoMetadata[] newArray(int i10) {
            return new MotionPhotoMetadata[i10];
        }
    }

    public MotionPhotoMetadata(long j, long j10, long j11, long j12, long j13) {
        this.f9629a = j;
        this.f9630b = j10;
        this.f9631c = j11;
        this.f9632d = j12;
        this.f9633e = j13;
    }

    public MotionPhotoMetadata(Parcel parcel) {
        this.f9629a = parcel.readLong();
        this.f9630b = parcel.readLong();
        this.f9631c = parcel.readLong();
        this.f9632d = parcel.readLong();
        this.f9633e = parcel.readLong();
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
        if (obj != null && MotionPhotoMetadata.class == obj.getClass()) {
            MotionPhotoMetadata motionPhotoMetadata = (MotionPhotoMetadata) obj;
            if (this.f9629a == motionPhotoMetadata.f9629a && this.f9630b == motionPhotoMetadata.f9630b && this.f9631c == motionPhotoMetadata.f9631c && this.f9632d == motionPhotoMetadata.f9632d && this.f9633e == motionPhotoMetadata.f9633e) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        long j = this.f9629a;
        long j10 = this.f9630b;
        int i10 = (((int) (j10 ^ (j10 >>> 32))) + ((((int) (j ^ (j >>> 32))) + 527) * 31)) * 31;
        long j11 = this.f9631c;
        int i11 = (((int) (j11 ^ (j11 >>> 32))) + i10) * 31;
        long j12 = this.f9632d;
        int i12 = (((int) (j12 ^ (j12 >>> 32))) + i11) * 31;
        long j13 = this.f9633e;
        return ((int) ((j13 >>> 32) ^ j13)) + i12;
    }

    @Override // com.google.android.exoplayer2.metadata.Metadata.Entry
    public final /* synthetic */ Format p() {
        return null;
    }

    public final String toString() {
        return "Motion photo metadata: photoStartPosition=" + this.f9629a + ", photoSize=" + this.f9630b + ", photoPresentationTimestampUs=" + this.f9631c + ", videoStartPosition=" + this.f9632d + ", videoSize=" + this.f9633e;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeLong(this.f9629a);
        parcel.writeLong(this.f9630b);
        parcel.writeLong(this.f9631c);
        parcel.writeLong(this.f9632d);
        parcel.writeLong(this.f9633e);
    }
}
