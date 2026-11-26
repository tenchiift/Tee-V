package com.google.android.gms.cast;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import androidx.annotation.RecentlyNonNull;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import i7.u0;
import java.util.Arrays;
import o7.b;

/* JADX INFO: loaded from: classes.dex */
public final class VideoInfo extends AbstractSafeParcelable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f10511a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f10512b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f10513c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final b f10510d = new b("VideoInfo");

    @RecentlyNonNull
    public static final Parcelable.Creator<VideoInfo> CREATOR = new u0();

    public VideoInfo(int i10, int i11, int i12) {
        this.f10511a = i10;
        this.f10512b = i11;
        this.f10513c = i12;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof VideoInfo)) {
            return false;
        }
        VideoInfo videoInfo = (VideoInfo) obj;
        return this.f10512b == videoInfo.f10512b && this.f10511a == videoInfo.f10511a && this.f10513c == videoInfo.f10513c;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{Integer.valueOf(this.f10512b), Integer.valueOf(this.f10511a), Integer.valueOf(this.f10513c)});
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(@RecentlyNonNull Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.C(parcel, 2, 4);
        parcel.writeInt(this.f10511a);
        h.C(parcel, 3, 4);
        parcel.writeInt(this.f10512b);
        h.C(parcel, 4, 4);
        parcel.writeInt(this.f10513c);
        h.B(parcel, iA);
    }
}
