package com.google.android.gms.cast;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import androidx.annotation.RecentlyNonNull;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import i7.j0;
import java.util.Arrays;
import o7.a;
import o7.b;

/* JADX INFO: loaded from: classes.dex */
public class AdBreakStatus extends AbstractSafeParcelable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f10351a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f10352b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f10353c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f10354d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f10355e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final b f10350f = new b("AdBreakStatus");

    @RecentlyNonNull
    public static final Parcelable.Creator<AdBreakStatus> CREATOR = new j0();

    public AdBreakStatus(long j, long j10, String str, String str2, long j11) {
        this.f10351a = j;
        this.f10352b = j10;
        this.f10353c = str;
        this.f10354d = str2;
        this.f10355e = j11;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof AdBreakStatus)) {
            return false;
        }
        AdBreakStatus adBreakStatus = (AdBreakStatus) obj;
        return this.f10351a == adBreakStatus.f10351a && this.f10352b == adBreakStatus.f10352b && a.d(this.f10353c, adBreakStatus.f10353c) && a.d(this.f10354d, adBreakStatus.f10354d) && this.f10355e == adBreakStatus.f10355e;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{Long.valueOf(this.f10351a), Long.valueOf(this.f10352b), this.f10353c, this.f10354d, Long.valueOf(this.f10355e)});
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(@RecentlyNonNull Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.C(parcel, 2, 8);
        parcel.writeLong(this.f10351a);
        h.C(parcel, 3, 8);
        parcel.writeLong(this.f10352b);
        h.w(parcel, 4, this.f10353c);
        h.w(parcel, 5, this.f10354d);
        h.C(parcel, 6, 8);
        parcel.writeLong(this.f10355e);
        h.B(parcel, iA);
    }
}
