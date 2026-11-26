package i7;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.cast.CredentialsData;
import com.google.android.gms.cast.LaunchOptions;

/* JADX INFO: loaded from: classes.dex */
public final class d0 implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        boolean zJ = false;
        String strE = null;
        CredentialsData credentialsData = null;
        boolean zJ2 = false;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            char c10 = (char) i10;
            if (c10 == 2) {
                zJ = u7.a.j(parcel, i10);
            } else if (c10 == 3) {
                strE = u7.a.e(parcel, i10);
            } else if (c10 == 4) {
                zJ2 = u7.a.j(parcel, i10);
            } else if (c10 != 5) {
                u7.a.p(parcel, i10);
            } else {
                credentialsData = (CredentialsData) u7.a.d(parcel, i10, CredentialsData.CREATOR);
            }
        }
        u7.a.i(parcel, iQ);
        return new LaunchOptions(zJ, strE, zJ2, credentialsData);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new LaunchOptions[i10];
    }
}
