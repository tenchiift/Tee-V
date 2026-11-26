package j7;

import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public final class l extends com.google.android.gms.internal.cast.a implements m {
    @Override // j7.m
    public final z7.a h() throws RemoteException {
        Parcel parcelE1 = e1(U0(), 5);
        z7.a aVarE1 = z7.a.AbstractBinderC0405a.e1(parcelE1.readStrongBinder());
        parcelE1.recycle();
        return aVarE1;
    }
}
