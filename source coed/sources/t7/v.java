package t7;

import android.os.IBinder;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.ConnectionResult;
import com.google.android.gms.common.internal.zav;

/* JADX INFO: loaded from: classes.dex */
public final class v implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        IBinder iBinderL = null;
        ConnectionResult connectionResult = null;
        int iM = 0;
        boolean zJ = false;
        boolean zJ2 = false;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            char c10 = (char) i10;
            if (c10 == 1) {
                iM = u7.a.m(parcel, i10);
            } else if (c10 == 2) {
                iBinderL = u7.a.l(parcel, i10);
            } else if (c10 == 3) {
                connectionResult = (ConnectionResult) u7.a.d(parcel, i10, ConnectionResult.CREATOR);
            } else if (c10 == 4) {
                zJ = u7.a.j(parcel, i10);
            } else if (c10 != 5) {
                u7.a.p(parcel, i10);
            } else {
                zJ2 = u7.a.j(parcel, i10);
            }
        }
        u7.a.i(parcel, iQ);
        return new zav(iM, iBinderL, connectionResult, zJ, zJ2);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new zav[i10];
    }
}
