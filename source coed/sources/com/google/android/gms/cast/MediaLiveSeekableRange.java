package com.google.android.gms.cast;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import androidx.annotation.RecentlyNonNull;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import i7.g0;
import java.util.Arrays;
import o7.b;

/* JADX INFO: loaded from: classes.dex */
public class MediaLiveSeekableRange extends AbstractSafeParcelable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f10417a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f10418b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f10419c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f10420d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final b f10416e = new b("MediaLiveSeekableRange");

    @RecentlyNonNull
    public static final Parcelable.Creator<MediaLiveSeekableRange> CREATOR = new g0();

    public MediaLiveSeekableRange(long j, long j10, boolean z10, boolean z11) {
        this.f10417a = Math.max(j, 0L);
        this.f10418b = Math.max(j10, 0L);
        this.f10419c = z10;
        this.f10420d = z11;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof MediaLiveSeekableRange)) {
            return false;
        }
        MediaLiveSeekableRange mediaLiveSeekableRange = (MediaLiveSeekableRange) obj;
        return this.f10417a == mediaLiveSeekableRange.f10417a && this.f10418b == mediaLiveSeekableRange.f10418b && this.f10419c == mediaLiveSeekableRange.f10419c && this.f10420d == mediaLiveSeekableRange.f10420d;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{Long.valueOf(this.f10417a), Long.valueOf(this.f10418b), Boolean.valueOf(this.f10419c), Boolean.valueOf(this.f10420d)});
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(@RecentlyNonNull Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.C(parcel, 2, 8);
        parcel.writeLong(this.f10417a);
        h.C(parcel, 3, 8);
        parcel.writeLong(this.f10418b);
        h.C(parcel, 4, 4);
        parcel.writeInt(this.f10419c ? 1 : 0);
        h.C(parcel, 5, 4);
        parcel.writeInt(this.f10420d ? 1 : 0);
        h.B(parcel, iA);
    }
}
