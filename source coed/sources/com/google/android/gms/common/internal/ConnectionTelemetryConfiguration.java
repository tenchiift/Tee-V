package com.google.android.gms.common.internal;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import t7.l0;

/* JADX INFO: loaded from: classes.dex */
public class ConnectionTelemetryConfiguration extends AbstractSafeParcelable {
    public static final Parcelable.Creator<ConnectionTelemetryConfiguration> CREATOR = new l0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final RootTelemetryConfiguration f10809a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f10810b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f10811c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int[] f10812d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f10813e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int[] f10814f;

    public ConnectionTelemetryConfiguration(RootTelemetryConfiguration rootTelemetryConfiguration, boolean z10, boolean z11, int[] iArr, int i10, int[] iArr2) {
        this.f10809a = rootTelemetryConfiguration;
        this.f10810b = z10;
        this.f10811c = z11;
        this.f10812d = iArr;
        this.f10813e = i10;
        this.f10814f = iArr2;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.v(parcel, 1, this.f10809a, i10);
        h.C(parcel, 2, 4);
        parcel.writeInt(this.f10810b ? 1 : 0);
        h.C(parcel, 3, 4);
        parcel.writeInt(this.f10811c ? 1 : 0);
        h.t(parcel, 4, this.f10812d);
        h.C(parcel, 5, 4);
        parcel.writeInt(this.f10813e);
        h.t(parcel, 6, this.f10814f);
        h.B(parcel, iA);
    }
}
