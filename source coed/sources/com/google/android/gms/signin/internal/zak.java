package com.google.android.gms.signin.internal;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.ConnectionResult;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import com.google.android.gms.common.internal.zav;
import m8.h;

/* JADX INFO: loaded from: classes.dex */
public final class zak extends AbstractSafeParcelable {
    public static final Parcelable.Creator<zak> CREATOR = new h();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f11266a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ConnectionResult f11267b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final zav f11268c;

    public zak(int i10, ConnectionResult connectionResult, zav zavVar) {
        this.f11266a = i10;
        this.f11267b = connectionResult;
        this.f11268c = zavVar;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        int iA = a1.h.A(parcel, 20293);
        a1.h.C(parcel, 1, 4);
        parcel.writeInt(this.f11266a);
        a1.h.v(parcel, 2, this.f11267b, i10);
        a1.h.v(parcel, 3, this.f11268c, i10);
        a1.h.B(parcel, iA);
    }
}
