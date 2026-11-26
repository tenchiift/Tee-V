package k7;

import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public final class t extends com.google.android.gms.internal.cast.a implements n0 {
    @Override // k7.n0
    public final z7.a g() throws RemoteException {
        Parcel parcelE1 = e1(U0(), 2);
        z7.a aVarE1 = z7.a.AbstractBinderC0405a.e1(parcelE1.readStrongBinder());
        parcelE1.recycle();
        return aVarE1;
    }
}
