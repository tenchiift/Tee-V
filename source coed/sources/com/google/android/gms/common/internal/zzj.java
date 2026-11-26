package com.google.android.gms.common.internal;

import a1.h;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.Feature;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import t7.k0;

/* JADX INFO: loaded from: classes.dex */
public final class zzj extends AbstractSafeParcelable {
    public static final Parcelable.Creator<zzj> CREATOR = new k0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Bundle f10859a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Feature[] f10860b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f10861c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public ConnectionTelemetryConfiguration f10862d;

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.r(parcel, 1, this.f10859a);
        h.y(parcel, 2, this.f10860b, i10);
        int i11 = this.f10861c;
        h.C(parcel, 3, 4);
        parcel.writeInt(i11);
        h.v(parcel, 4, this.f10862d, i10);
        h.B(parcel, iA);
    }
}
