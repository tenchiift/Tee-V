package com.google.android.gms.internal.cast;

import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public final class b0 extends o {
    @Override // com.google.android.gms.internal.cast.o
    public final boolean U0(int i10, Parcel parcel, Parcel parcel2) throws RemoteException {
        if (i10 != 1) {
            return false;
        }
        parcel.readInt();
        d0.f10974a.a("onRemoteDisplayEnded", new Object[0]);
        return true;
    }
}
