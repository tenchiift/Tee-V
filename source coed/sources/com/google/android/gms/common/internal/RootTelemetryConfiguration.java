package com.google.android.gms.common.internal;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import t7.c0;

/* JADX INFO: loaded from: classes.dex */
public class RootTelemetryConfiguration extends AbstractSafeParcelable {
    public static final Parcelable.Creator<RootTelemetryConfiguration> CREATOR = new c0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f10837a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f10838b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f10839c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f10840d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f10841e;

    public RootTelemetryConfiguration(int i10, boolean z10, boolean z11, int i11, int i12) {
        this.f10837a = i10;
        this.f10838b = z10;
        this.f10839c = z11;
        this.f10840d = i11;
        this.f10841e = i12;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.C(parcel, 1, 4);
        parcel.writeInt(this.f10837a);
        h.C(parcel, 2, 4);
        parcel.writeInt(this.f10838b ? 1 : 0);
        h.C(parcel, 3, 4);
        parcel.writeInt(this.f10839c ? 1 : 0);
        h.C(parcel, 4, 4);
        parcel.writeInt(this.f10840d);
        h.C(parcel, 5, 4);
        parcel.writeInt(this.f10841e);
        h.B(parcel, iA);
    }
}
