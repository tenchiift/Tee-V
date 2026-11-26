package com.google.android.gms.common.internal;

import a1.h;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.ConnectionResult;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import t7.f;
import t7.v;

/* JADX INFO: loaded from: classes.dex */
public final class zav extends AbstractSafeParcelable {
    public static final Parcelable.Creator<zav> CREATOR = new v();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f10850a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final IBinder f10851b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ConnectionResult f10852c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f10853d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f10854e;

    public zav(int i10, IBinder iBinder, ConnectionResult connectionResult, boolean z10, boolean z11) {
        this.f10850a = i10;
        this.f10851b = iBinder;
        this.f10852c = connectionResult;
        this.f10853d = z10;
        this.f10854e = z11;
    }

    public final boolean equals(Object obj) {
        Object cVar;
        if (obj == null) {
            return false;
        }
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof zav)) {
            return false;
        }
        zav zavVar = (zav) obj;
        if (!this.f10852c.equals(zavVar.f10852c)) {
            return false;
        }
        Object cVar2 = null;
        IBinder iBinder = this.f10851b;
        if (iBinder == null) {
            cVar = null;
        } else {
            int i10 = b.a.f10845a;
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.google.android.gms.common.internal.IAccountAccessor");
            cVar = iInterfaceQueryLocalInterface instanceof b ? (b) iInterfaceQueryLocalInterface : new c(iBinder, "com.google.android.gms.common.internal.IAccountAccessor");
        }
        IBinder iBinder2 = zavVar.f10851b;
        if (iBinder2 != null) {
            int i11 = b.a.f10845a;
            IInterface iInterfaceQueryLocalInterface2 = iBinder2.queryLocalInterface("com.google.android.gms.common.internal.IAccountAccessor");
            cVar2 = iInterfaceQueryLocalInterface2 instanceof b ? (b) iInterfaceQueryLocalInterface2 : new c(iBinder2, "com.google.android.gms.common.internal.IAccountAccessor");
        }
        return f.a(cVar, cVar2);
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.C(parcel, 1, 4);
        parcel.writeInt(this.f10850a);
        h.s(parcel, 2, this.f10851b);
        h.v(parcel, 3, this.f10852c, i10);
        h.C(parcel, 4, 4);
        parcel.writeInt(this.f10853d ? 1 : 0);
        h.C(parcel, 5, 4);
        parcel.writeInt(this.f10854e ? 1 : 0);
        h.B(parcel, iA);
    }
}
