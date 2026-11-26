package t7;

import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.common.internal.zax;

/* JADX INFO: loaded from: classes.dex */
public final class s extends f8.a {
    public final z7.a U0(z7.b bVar, zax zaxVar) throws RemoteException {
        Parcel parcelObtain = Parcel.obtain();
        parcelObtain.writeInterfaceToken(this.f22777b);
        int i10 = f8.c.f22778a;
        parcelObtain.writeStrongBinder(bVar);
        parcelObtain.writeInt(1);
        zaxVar.writeToParcel(parcelObtain, 0);
        Parcel parcelObtain2 = Parcel.obtain();
        try {
            try {
                this.f22776a.transact(2, parcelObtain, parcelObtain2, 0);
                parcelObtain2.readException();
                parcelObtain.recycle();
                z7.a aVarE1 = z7.a.AbstractBinderC0405a.e1(parcelObtain2.readStrongBinder());
                parcelObtain2.recycle();
                return aVarE1;
            } catch (RuntimeException e10) {
                parcelObtain2.recycle();
                throw e10;
            }
        } catch (Throwable th2) {
            parcelObtain.recycle();
            throw th2;
        }
    }
}
