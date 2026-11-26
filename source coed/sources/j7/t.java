package j7;

import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public final class t extends com.google.android.gms.internal.cast.a implements u {
    @Override // j7.u
    public final void I(z zVar) throws RemoteException {
        Parcel parcelU0 = U0();
        com.google.android.gms.internal.cast.c0.c(parcelU0, zVar);
        t1(parcelU0, 3);
    }

    @Override // j7.u
    public final void b1(z zVar) throws RemoteException {
        Parcel parcelU0 = U0();
        com.google.android.gms.internal.cast.c0.c(parcelU0, zVar);
        t1(parcelU0, 2);
    }

    @Override // j7.u
    public final z7.a g() throws RemoteException {
        Parcel parcelE1 = e1(U0(), 7);
        z7.a aVarE1 = z7.a.AbstractBinderC0405a.e1(parcelE1.readStrongBinder());
        parcelE1.recycle();
        return aVarE1;
    }

    @Override // j7.u
    public final int h() throws RemoteException {
        Parcel parcelE1 = e1(U0(), 8);
        int i10 = parcelE1.readInt();
        parcelE1.recycle();
        return i10;
    }

    @Override // j7.u
    public final z7.a i() throws RemoteException {
        Parcel parcelE1 = e1(U0(), 1);
        z7.a aVarE1 = z7.a.AbstractBinderC0405a.e1(parcelE1.readStrongBinder());
        parcelE1.recycle();
        return aVarE1;
    }

    @Override // j7.u
    public final void v0(g0 g0Var) throws RemoteException {
        Parcel parcelU0 = U0();
        com.google.android.gms.internal.cast.c0.c(parcelU0, g0Var);
        t1(parcelU0, 4);
    }

    @Override // j7.u
    public final void z0(boolean z10) throws RemoteException {
        Parcel parcelU0 = U0();
        int i10 = com.google.android.gms.internal.cast.c0.f10932a;
        parcelU0.writeInt(1);
        parcelU0.writeInt(z10 ? 1 : 0);
        t1(parcelU0, 6);
    }
}
