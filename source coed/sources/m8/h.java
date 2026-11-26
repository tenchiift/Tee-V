package m8;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.ConnectionResult;
import com.google.android.gms.common.internal.zav;
import com.google.android.gms.signin.internal.zak;

/* JADX INFO: loaded from: classes.dex */
public final class h implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        int iM = 0;
        ConnectionResult connectionResult = null;
        zav zavVar = null;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            char c10 = (char) i10;
            if (c10 == 1) {
                iM = u7.a.m(parcel, i10);
            } else if (c10 == 2) {
                connectionResult = (ConnectionResult) u7.a.d(parcel, i10, ConnectionResult.CREATOR);
            } else if (c10 != 3) {
                u7.a.p(parcel, i10);
            } else {
                zavVar = (zav) u7.a.d(parcel, i10, zav.CREATOR);
            }
        }
        u7.a.i(parcel, iQ);
        return new zak(iM, connectionResult, zavVar);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new zak[i10];
    }
}
