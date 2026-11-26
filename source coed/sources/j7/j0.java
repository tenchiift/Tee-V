package j7;

import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public final class j0 extends com.google.android.gms.internal.cast.a implements l0 {
    @Override // j7.l0
    public final boolean C() throws RemoteException {
        Parcel parcelE1 = e1(U0(), 12);
        int i10 = com.google.android.gms.internal.cast.c0.f10932a;
        boolean z10 = parcelE1.readInt() != 0;
        parcelE1.recycle();
        return z10;
    }

    @Override // j7.l0
    public final u g() throws RemoteException {
        u tVar;
        Parcel parcelE1 = e1(U0(), 5);
        IBinder strongBinder = parcelE1.readStrongBinder();
        if (strongBinder == null) {
            tVar = null;
        } else {
            IInterface iInterfaceQueryLocalInterface = strongBinder.queryLocalInterface("com.google.android.gms.cast.framework.ISessionManager");
            tVar = iInterfaceQueryLocalInterface instanceof u ? (u) iInterfaceQueryLocalInterface : new t(strongBinder, "com.google.android.gms.cast.framework.ISessionManager");
        }
        parcelE1.recycle();
        return tVar;
    }

    @Override // j7.l0
    public final Bundle h() throws RemoteException {
        Parcel parcelE1 = e1(U0(), 1);
        Bundle bundle = (Bundle) com.google.android.gms.internal.cast.c0.a(parcelE1, Bundle.CREATOR);
        parcelE1.recycle();
        return bundle;
    }

    @Override // j7.l0
    public final m i() throws RemoteException {
        m lVar;
        Parcel parcelE1 = e1(U0(), 6);
        IBinder strongBinder = parcelE1.readStrongBinder();
        if (strongBinder == null) {
            lVar = null;
        } else {
            IInterface iInterfaceQueryLocalInterface = strongBinder.queryLocalInterface("com.google.android.gms.cast.framework.IDiscoveryManager");
            lVar = iInterfaceQueryLocalInterface instanceof m ? (m) iInterfaceQueryLocalInterface : new l(strongBinder, "com.google.android.gms.cast.framework.IDiscoveryManager");
        }
        parcelE1.recycle();
        return lVar;
    }
}
