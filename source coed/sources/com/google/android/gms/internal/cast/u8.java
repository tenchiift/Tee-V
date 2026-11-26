package com.google.android.gms.internal.cast;

import android.os.Bundle;
import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public final class u8 extends a implements v8 {
    @Override // com.google.android.gms.internal.cast.v8
    public final void K0(Bundle bundle, String str) throws RemoteException {
        Parcel parcelU0 = U0();
        parcelU0.writeString(str);
        c0.b(parcelU0, bundle);
        t1(parcelU0, 1);
    }

    @Override // com.google.android.gms.internal.cast.v8
    public final void T0(Bundle bundle, String str) throws RemoteException {
        Parcel parcelU0 = U0();
        parcelU0.writeString(str);
        c0.b(parcelU0, bundle);
        t1(parcelU0, 2);
    }

    @Override // com.google.android.gms.internal.cast.v8
    public final void Y0(Bundle bundle, String str) throws RemoteException {
        Parcel parcelU0 = U0();
        parcelU0.writeString(str);
        c0.b(parcelU0, bundle);
        t1(parcelU0, 3);
    }

    @Override // com.google.android.gms.internal.cast.v8
    public final void h1(Bundle bundle, String str) throws RemoteException {
        Parcel parcelU0 = U0();
        parcelU0.writeString(str);
        c0.b(parcelU0, bundle);
        t1(parcelU0, 4);
    }

    @Override // com.google.android.gms.internal.cast.v8
    public final void i0(String str, int i10, Bundle bundle) throws RemoteException {
        Parcel parcelU0 = U0();
        parcelU0.writeString(str);
        c0.b(parcelU0, bundle);
        parcelU0.writeInt(i10);
        t1(parcelU0, 6);
    }
}
