package q7;

import android.app.PendingIntent;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.ConnectionResult;

/* JADX INFO: loaded from: classes.dex */
public final class l implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        int iM = 0;
        PendingIntent pendingIntent = null;
        String strE = null;
        int iM2 = 0;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            char c10 = (char) i10;
            if (c10 == 1) {
                iM = u7.a.m(parcel, i10);
            } else if (c10 == 2) {
                iM2 = u7.a.m(parcel, i10);
            } else if (c10 == 3) {
                pendingIntent = (PendingIntent) u7.a.d(parcel, i10, PendingIntent.CREATOR);
            } else if (c10 != 4) {
                u7.a.p(parcel, i10);
            } else {
                strE = u7.a.e(parcel, i10);
            }
        }
        u7.a.i(parcel, iQ);
        return new ConnectionResult(iM, iM2, pendingIntent, strE);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new ConnectionResult[i10];
    }
}
