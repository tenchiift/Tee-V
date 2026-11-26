package a8;

import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public final class h extends g8.a {
    public final z7.a t1(z7.b bVar, String str, int i10) throws RemoteException {
        Parcel parcelE1 = e1();
        g8.c.b(parcelE1, bVar);
        parcelE1.writeString(str);
        parcelE1.writeInt(i10);
        Parcel parcelU0 = U0(parcelE1, 2);
        z7.a aVarE1 = z7.a.AbstractBinderC0405a.e1(parcelU0.readStrongBinder());
        parcelU0.recycle();
        return aVarE1;
    }

    public final z7.a u1(z7.b bVar, String str, int i10, z7.b bVar2) throws RemoteException {
        Parcel parcelE1 = e1();
        g8.c.b(parcelE1, bVar);
        parcelE1.writeString(str);
        parcelE1.writeInt(i10);
        g8.c.b(parcelE1, bVar2);
        Parcel parcelU0 = U0(parcelE1, 8);
        z7.a aVarE1 = z7.a.AbstractBinderC0405a.e1(parcelU0.readStrongBinder());
        parcelU0.recycle();
        return aVarE1;
    }

    public final z7.a v1(z7.b bVar, String str, int i10) throws RemoteException {
        Parcel parcelE1 = e1();
        g8.c.b(parcelE1, bVar);
        parcelE1.writeString(str);
        parcelE1.writeInt(i10);
        Parcel parcelU0 = U0(parcelE1, 4);
        z7.a aVarE1 = z7.a.AbstractBinderC0405a.e1(parcelU0.readStrongBinder());
        parcelU0.recycle();
        return aVarE1;
    }

    public final z7.a w1(z7.b bVar, String str, boolean z10, long j) throws RemoteException {
        Parcel parcelE1 = e1();
        g8.c.b(parcelE1, bVar);
        parcelE1.writeString(str);
        parcelE1.writeInt(z10 ? 1 : 0);
        parcelE1.writeLong(j);
        Parcel parcelU0 = U0(parcelE1, 7);
        z7.a aVarE1 = z7.a.AbstractBinderC0405a.e1(parcelU0.readStrongBinder());
        parcelU0.recycle();
        return aVarE1;
    }
}
