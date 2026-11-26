package o7;

import android.os.Bundle;
import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public abstract class c extends com.google.android.gms.internal.cast.o implements d {
    public c() {
        super("com.google.android.gms.cast.internal.IBundleCallback");
    }

    @Override // com.google.android.gms.internal.cast.o
    public final boolean U0(int i10, Parcel parcel, Parcel parcel2) throws RemoteException {
        if (i10 != 1) {
            return false;
        }
        W0((Bundle) com.google.android.gms.internal.cast.c0.a(parcel, Bundle.CREATOR));
        return true;
    }
}
