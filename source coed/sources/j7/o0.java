package j7;

import android.os.IInterface;
import android.os.RemoteException;
import com.google.android.gms.cast.ApplicationMetadata;
import com.google.android.gms.common.ConnectionResult;

/* JADX INFO: loaded from: classes.dex */
public interface o0 extends IInterface {
    void B(boolean z10) throws RemoteException;

    void Q0(ConnectionResult connectionResult) throws RemoteException;

    void c(int i10) throws RemoteException;

    void i1(ApplicationMetadata applicationMetadata, String str, String str2, boolean z10) throws RemoteException;

    void l(int i10) throws RemoteException;

    void l1() throws RemoteException;
}
