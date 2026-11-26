package i7;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.cast.CredentialsData;

/* JADX INFO: loaded from: classes.dex */
public final class j implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        String strE = null;
        String strE2 = null;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            char c10 = (char) i10;
            if (c10 == 1) {
                strE = u7.a.e(parcel, i10);
            } else if (c10 != 2) {
                u7.a.p(parcel, i10);
            } else {
                strE2 = u7.a.e(parcel, i10);
            }
        }
        u7.a.i(parcel, iQ);
        return new CredentialsData(strE, strE2);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new CredentialsData[i10];
    }
}
