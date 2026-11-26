package j7;

import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.cast.ApplicationMetadata;
import com.google.android.gms.common.ConnectionResult;

/* JADX INFO: loaded from: classes.dex */
public final class m0 extends com.google.android.gms.internal.cast.a implements o0 {
    @Override // j7.o0
    public final void B(boolean z10) throws RemoteException {
        Parcel parcelU0 = U0();
        int i10 = com.google.android.gms.internal.cast.c0.f10932a;
        parcelU0.writeInt(z10 ? 1 : 0);
        parcelU0.writeInt(0);
        t1(parcelU0, 6);
    }

    @Override // j7.o0
    public final void Q0(ConnectionResult connectionResult) throws RemoteException {
        Parcel parcelU0 = U0();
        com.google.android.gms.internal.cast.c0.b(parcelU0, connectionResult);
        t1(parcelU0, 3);
    }

    @Override // j7.o0
    public final void c(int i10) throws RemoteException {
        Parcel parcelU0 = U0();
        parcelU0.writeInt(i10);
        t1(parcelU0, 5);
    }

    @Override // j7.o0
    public final void i1(ApplicationMetadata applicationMetadata, String str, String str2, boolean z10) throws RemoteException {
        Parcel parcelU0 = U0();
        com.google.android.gms.internal.cast.c0.b(parcelU0, applicationMetadata);
        parcelU0.writeString(str);
        parcelU0.writeString(str2);
        parcelU0.writeInt(z10 ? 1 : 0);
        t1(parcelU0, 4);
    }

    @Override // j7.o0
    public final void l(int i10) throws RemoteException {
        Parcel parcelU0 = U0();
        parcelU0.writeInt(i10);
        t1(parcelU0, 2);
    }

    @Override // j7.o0
    public final void l1() throws RemoteException {
        Parcel parcelU0 = U0();
        int i10 = com.google.android.gms.internal.cast.c0.f10932a;
        parcelU0.writeInt(0);
        t1(parcelU0, 1);
    }
}
