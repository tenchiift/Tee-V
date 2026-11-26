package com.google.android.gms.internal.cast;

import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.cast.framework.CastOptions;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class k6 extends a implements e7 {
    @Override // com.google.android.gms.internal.cast.e7
    public final j7.o0 A0(CastOptions castOptions, z7.a aVar, j7.d0 d0Var) throws RemoteException {
        j7.o0 m0Var;
        Parcel parcelU0 = U0();
        c0.b(parcelU0, castOptions);
        c0.c(parcelU0, aVar);
        c0.c(parcelU0, d0Var);
        Parcel parcelE1 = e1(parcelU0, 3);
        IBinder strongBinder = parcelE1.readStrongBinder();
        int i10 = j7.n0.f25609a;
        if (strongBinder == null) {
            m0Var = null;
        } else {
            IInterface iInterfaceQueryLocalInterface = strongBinder.queryLocalInterface("com.google.android.gms.cast.framework.ICastSession");
            m0Var = iInterfaceQueryLocalInterface instanceof j7.o0 ? (j7.o0) iInterfaceQueryLocalInterface : new j7.m0(strongBinder, "com.google.android.gms.cast.framework.ICastSession");
        }
        parcelE1.recycle();
        return m0Var;
    }

    @Override // com.google.android.gms.internal.cast.e7
    public final j7.l0 D(z7.b bVar, CastOptions castOptions, g gVar, HashMap map) throws RemoteException {
        j7.l0 j0Var;
        Parcel parcelU0 = U0();
        c0.c(parcelU0, bVar);
        c0.b(parcelU0, castOptions);
        c0.c(parcelU0, gVar);
        parcelU0.writeMap(map);
        Parcel parcelE1 = e1(parcelU0, 1);
        IBinder strongBinder = parcelE1.readStrongBinder();
        int i10 = j7.k0.f25608a;
        if (strongBinder == null) {
            j0Var = null;
        } else {
            IInterface iInterfaceQueryLocalInterface = strongBinder.queryLocalInterface("com.google.android.gms.cast.framework.ICastContext");
            j0Var = iInterfaceQueryLocalInterface instanceof j7.l0 ? (j7.l0) iInterfaceQueryLocalInterface : new j7.j0(strongBinder, "com.google.android.gms.cast.framework.ICastContext");
        }
        parcelE1.recycle();
        return j0Var;
    }

    @Override // com.google.android.gms.internal.cast.e7
    public final l7.g L(z7.b bVar, l7.c cVar, int i10, int i11) throws RemoteException {
        l7.g eVar;
        Parcel parcelU0 = U0();
        c0.c(parcelU0, bVar);
        c0.c(parcelU0, cVar);
        parcelU0.writeInt(i10);
        parcelU0.writeInt(i11);
        parcelU0.writeInt(0);
        parcelU0.writeLong(2097152L);
        parcelU0.writeInt(5);
        parcelU0.writeInt(333);
        parcelU0.writeInt(10000);
        Parcel parcelE1 = e1(parcelU0, 6);
        IBinder strongBinder = parcelE1.readStrongBinder();
        int i12 = l7.f.f27509a;
        if (strongBinder == null) {
            eVar = null;
        } else {
            IInterface iInterfaceQueryLocalInterface = strongBinder.queryLocalInterface("com.google.android.gms.cast.framework.media.internal.IFetchBitmapTask");
            eVar = iInterfaceQueryLocalInterface instanceof l7.g ? (l7.g) iInterfaceQueryLocalInterface : new l7.e(strongBinder, "com.google.android.gms.cast.framework.media.internal.IFetchBitmapTask");
        }
        parcelE1.recycle();
        return eVar;
    }

    @Override // com.google.android.gms.internal.cast.e7
    public final j7.p g0(z7.b bVar, z7.a aVar, z7.a aVar2) throws RemoteException {
        j7.p nVar;
        Parcel parcelU0 = U0();
        c0.c(parcelU0, bVar);
        c0.c(parcelU0, aVar);
        c0.c(parcelU0, aVar2);
        Parcel parcelE1 = e1(parcelU0, 5);
        IBinder strongBinder = parcelE1.readStrongBinder();
        int i10 = j7.o.f25610a;
        if (strongBinder == null) {
            nVar = null;
        } else {
            IInterface iInterfaceQueryLocalInterface = strongBinder.queryLocalInterface("com.google.android.gms.cast.framework.IReconnectionService");
            nVar = iInterfaceQueryLocalInterface instanceof j7.p ? (j7.p) iInterfaceQueryLocalInterface : new j7.n(strongBinder, "com.google.android.gms.cast.framework.IReconnectionService");
        }
        parcelE1.recycle();
        return nVar;
    }

    @Override // com.google.android.gms.internal.cast.e7
    public final j7.s p0(String str, String str2, j7.y yVar) throws RemoteException {
        j7.s qVar;
        Parcel parcelU0 = U0();
        parcelU0.writeString(str);
        parcelU0.writeString(str2);
        c0.c(parcelU0, yVar);
        Parcel parcelE1 = e1(parcelU0, 2);
        IBinder strongBinder = parcelE1.readStrongBinder();
        int i10 = j7.r.f25611a;
        if (strongBinder == null) {
            qVar = null;
        } else {
            IInterface iInterfaceQueryLocalInterface = strongBinder.queryLocalInterface("com.google.android.gms.cast.framework.ISession");
            qVar = iInterfaceQueryLocalInterface instanceof j7.s ? (j7.s) iInterfaceQueryLocalInterface : new j7.q(strongBinder, "com.google.android.gms.cast.framework.ISession");
        }
        parcelE1.recycle();
        return qVar;
    }
}
