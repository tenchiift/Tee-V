package i7;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.cast.AdBreakStatus;

/* JADX INFO: loaded from: classes.dex */
public final class j0 implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        long jN = 0;
        long jN2 = 0;
        long jN3 = 0;
        String strE = null;
        String strE2 = null;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            char c10 = (char) i10;
            if (c10 == 2) {
                jN = u7.a.n(parcel, i10);
            } else if (c10 == 3) {
                jN2 = u7.a.n(parcel, i10);
            } else if (c10 == 4) {
                strE = u7.a.e(parcel, i10);
            } else if (c10 == 5) {
                strE2 = u7.a.e(parcel, i10);
            } else if (c10 != 6) {
                u7.a.p(parcel, i10);
            } else {
                jN3 = u7.a.n(parcel, i10);
            }
        }
        u7.a.i(parcel, iQ);
        return new AdBreakStatus(jN, jN2, strE, strE2, jN3);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new AdBreakStatus[i10];
    }
}
