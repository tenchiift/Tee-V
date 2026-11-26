package j7;

import android.content.Intent;
import android.os.IBinder;
import android.os.IInterface;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public interface p extends IInterface {
    IBinder J(Intent intent) throws RemoteException;

    void g() throws RemoteException;

    void q() throws RemoteException;

    int t0(int i10, int i11, Intent intent) throws RemoteException;
}
