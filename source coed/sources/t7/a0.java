package t7;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.common.internal.GetServiceRequest;

/* JADX INFO: loaded from: classes.dex */
public final class a0 implements e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final IBinder f34316a;

    public a0(IBinder iBinder) {
        this.f34316a = iBinder;
    }

    @Override // t7.e
    public final void X0(f0 f0Var, GetServiceRequest getServiceRequest) throws RemoteException {
        Parcel parcelObtain = Parcel.obtain();
        Parcel parcelObtain2 = Parcel.obtain();
        try {
            parcelObtain.writeInterfaceToken("com.google.android.gms.common.internal.IGmsServiceBroker");
            parcelObtain.writeStrongBinder(f0Var);
            parcelObtain.writeInt(1);
            m0.a(getServiceRequest, parcelObtain, 0);
            this.f34316a.transact(46, parcelObtain, parcelObtain2, 0);
            parcelObtain2.readException();
        } finally {
            parcelObtain2.recycle();
            parcelObtain.recycle();
        }
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.f34316a;
    }
}
