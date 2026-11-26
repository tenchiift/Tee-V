package k7;

import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.cast.framework.media.NotificationAction;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class o0 extends com.google.android.gms.internal.cast.a implements p0 {
    @Override // k7.p0
    public final int[] g() throws RemoteException {
        Parcel parcelE1 = e1(U0(), 4);
        int[] iArrCreateIntArray = parcelE1.createIntArray();
        parcelE1.recycle();
        return iArrCreateIntArray;
    }

    @Override // k7.p0
    public final ArrayList i() throws RemoteException {
        Parcel parcelE1 = e1(U0(), 3);
        ArrayList arrayListCreateTypedArrayList = parcelE1.createTypedArrayList(NotificationAction.CREATOR);
        parcelE1.recycle();
        return arrayListCreateTypedArrayList;
    }
}
