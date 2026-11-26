package com.google.android.gms.cast;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import androidx.annotation.RecentlyNonNull;
import com.google.android.gms.common.images.WebImage;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import i7.l0;
import j$.util.DesugarCollections;
import java.util.Arrays;
import java.util.List;
import t7.f;

/* JADX INFO: loaded from: classes.dex */
public class MediaQueueContainerMetadata extends AbstractSafeParcelable {

    @RecentlyNonNull
    public static final Parcelable.Creator<MediaQueueContainerMetadata> CREATOR = new l0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f10438a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f10439b = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public List<MediaMetadata> f10440c = null;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public List<WebImage> f10441d = null;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public double f10442e = 0.0d;

    private MediaQueueContainerMetadata() {
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof MediaQueueContainerMetadata)) {
            return false;
        }
        MediaQueueContainerMetadata mediaQueueContainerMetadata = (MediaQueueContainerMetadata) obj;
        return this.f10438a == mediaQueueContainerMetadata.f10438a && TextUtils.equals(this.f10439b, mediaQueueContainerMetadata.f10439b) && f.a(this.f10440c, mediaQueueContainerMetadata.f10440c) && f.a(this.f10441d, mediaQueueContainerMetadata.f10441d) && this.f10442e == mediaQueueContainerMetadata.f10442e;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{Integer.valueOf(this.f10438a), this.f10439b, this.f10440c, this.f10441d, Double.valueOf(this.f10442e)});
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(@RecentlyNonNull Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        int i11 = this.f10438a;
        h.C(parcel, 2, 4);
        parcel.writeInt(i11);
        h.w(parcel, 3, this.f10439b);
        List<MediaMetadata> list = this.f10440c;
        h.z(parcel, 4, list == null ? null : DesugarCollections.unmodifiableList(list));
        List<WebImage> list2 = this.f10441d;
        h.z(parcel, 5, list2 != null ? DesugarCollections.unmodifiableList(list2) : null);
        double d10 = this.f10442e;
        h.C(parcel, 6, 8);
        parcel.writeDouble(d10);
        h.B(parcel, iA);
    }
}
