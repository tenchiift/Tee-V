package d8;

import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public final class c extends a implements e {
    @Override // d8.e
    public final boolean h() throws RemoteException {
        Parcel parcelObtain = Parcel.obtain();
        parcelObtain.writeInterfaceToken("com.google.android.gms.ads.identifier.internal.IAdvertisingIdService");
        int i10 = b.f21586a;
        parcelObtain.writeInt(1);
        Parcel parcelU0 = U0(parcelObtain, 2);
        boolean z10 = parcelU0.readInt() != 0;
        parcelU0.recycle();
        return z10;
    }

    @Override // d8.e
    public final boolean p() throws RemoteException {
        Parcel parcelObtain = Parcel.obtain();
        parcelObtain.writeInterfaceToken("com.google.android.gms.ads.identifier.internal.IAdvertisingIdService");
        Parcel parcelU0 = U0(parcelObtain, 6);
        int i10 = b.f21586a;
        boolean z10 = parcelU0.readInt() != 0;
        parcelU0.recycle();
        return z10;
    }

    @Override // d8.e
    public final String zzc() throws RemoteException {
        Parcel parcelObtain = Parcel.obtain();
        parcelObtain.writeInterfaceToken("com.google.android.gms.ads.identifier.internal.IAdvertisingIdService");
        Parcel parcelU0 = U0(parcelObtain, 1);
        String string = parcelU0.readString();
        parcelU0.recycle();
        return string;
    }
}
