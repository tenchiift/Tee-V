package j7;

import android.os.Bundle;
import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public abstract class w extends com.google.android.gms.internal.cast.o {
    @Override // com.google.android.gms.internal.cast.o
    public final boolean U0(int i10, Parcel parcel, Parcel parcel2) throws RemoteException {
        switch (i10) {
            case 1:
                z7.b bVar = new z7.b(((y) this).f25612a);
                parcel2.writeNoException();
                com.google.android.gms.internal.cast.c0.c(parcel2, bVar);
                return true;
            case 2:
                ((y) this).f25612a.g((Bundle) com.google.android.gms.internal.cast.c0.a(parcel, Bundle.CREATOR));
                parcel2.writeNoException();
                return true;
            case 3:
                ((y) this).f25612a.f((Bundle) com.google.android.gms.internal.cast.c0.a(parcel, Bundle.CREATOR));
                parcel2.writeNoException();
                return true;
            case 4:
                int i11 = com.google.android.gms.internal.cast.c0.f10932a;
                ((y) this).f25612a.a(parcel.readInt() != 0);
                parcel2.writeNoException();
                return true;
            case 5:
                long jB = ((y) this).f25612a.b();
                parcel2.writeNoException();
                parcel2.writeLong(jB);
                return true;
            case 6:
                parcel2.writeNoException();
                parcel2.writeInt(12451000);
                return true;
            case 7:
                ((y) this).f25612a.e((Bundle) com.google.android.gms.internal.cast.c0.a(parcel, Bundle.CREATOR));
                parcel2.writeNoException();
                return true;
            case 8:
                ((y) this).f25612a.d((Bundle) com.google.android.gms.internal.cast.c0.a(parcel, Bundle.CREATOR));
                parcel2.writeNoException();
                return true;
            case 9:
                ((y) this).f25612a.h((Bundle) com.google.android.gms.internal.cast.c0.a(parcel, Bundle.CREATOR));
                parcel2.writeNoException();
                return true;
            default:
                return false;
        }
    }
}
