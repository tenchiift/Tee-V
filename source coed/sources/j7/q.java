package j7;

import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public final class q extends com.google.android.gms.internal.cast.a implements s {
    @Override // j7.s
    public final void J0(int i10) throws RemoteException {
        Parcel parcelU0 = U0();
        parcelU0.writeInt(i10);
        t1(parcelU0, 13);
    }

    @Override // j7.s
    public final z7.a g() throws RemoteException {
        Parcel parcelE1 = e1(U0(), 1);
        z7.a aVarE1 = z7.a.AbstractBinderC0405a.e1(parcelE1.readStrongBinder());
        parcelE1.recycle();
        return aVarE1;
    }

    @Override // j7.s
    public final int h() throws RemoteException {
        Parcel parcelE1 = e1(U0(), 17);
        int i10 = parcelE1.readInt();
        parcelE1.recycle();
        return i10;
    }

    @Override // j7.s
    public final int i() throws RemoteException {
        Parcel parcelE1 = e1(U0(), 18);
        int i10 = parcelE1.readInt();
        parcelE1.recycle();
        return i10;
    }

    @Override // j7.s
    public final void l(int i10) throws RemoteException {
        Parcel parcelU0 = U0();
        parcelU0.writeInt(2153);
        t1(parcelU0, 15);
    }

    @Override // j7.s
    public final boolean m() throws RemoteException {
        Parcel parcelE1 = e1(U0(), 6);
        int i10 = com.google.android.gms.internal.cast.c0.f10932a;
        boolean z10 = parcelE1.readInt() != 0;
        parcelE1.recycle();
        return z10;
    }

    @Override // j7.s
    public final boolean n0() throws RemoteException {
        Parcel parcelE1 = e1(U0(), 5);
        int i10 = com.google.android.gms.internal.cast.c0.f10932a;
        boolean z10 = parcelE1.readInt() != 0;
        parcelE1.recycle();
        return z10;
    }

    @Override // j7.s
    public final void o(int i10) throws RemoteException {
        Parcel parcelU0 = U0();
        parcelU0.writeInt(2151);
        t1(parcelU0, 12);
    }

    @Override // j7.s
    public final boolean s1() throws RemoteException {
        Parcel parcelE1 = e1(U0(), 9);
        int i10 = com.google.android.gms.internal.cast.c0.f10932a;
        boolean z10 = parcelE1.readInt() != 0;
        parcelE1.recycle();
        return z10;
    }
}
