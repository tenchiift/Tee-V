package j7;

import android.content.Intent;
import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public final class n extends com.google.android.gms.internal.cast.a implements p {
    @Override // j7.p
    public final IBinder J(Intent intent) throws RemoteException {
        Parcel parcelU0 = U0();
        com.google.android.gms.internal.cast.c0.b(parcelU0, intent);
        Parcel parcelE1 = e1(parcelU0, 3);
        IBinder strongBinder = parcelE1.readStrongBinder();
        parcelE1.recycle();
        return strongBinder;
    }

    @Override // j7.p
    public final void g() throws RemoteException {
        t1(U0(), 1);
    }

    @Override // j7.p
    public final void q() throws RemoteException {
        t1(U0(), 4);
    }

    @Override // j7.p
    public final int t0(int i10, int i11, Intent intent) throws RemoteException {
        Parcel parcelU0 = U0();
        com.google.android.gms.internal.cast.c0.b(parcelU0, intent);
        parcelU0.writeInt(i10);
        parcelU0.writeInt(i11);
        Parcel parcelE1 = e1(parcelU0, 2);
        int i12 = parcelE1.readInt();
        parcelE1.recycle();
        return i12;
    }
}
