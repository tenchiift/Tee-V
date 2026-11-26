package q7;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.Feature;

/* JADX INFO: loaded from: classes.dex */
public final class m implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        String strE = null;
        int iM = 0;
        long jN = -1;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            char c10 = (char) i10;
            if (c10 == 1) {
                strE = u7.a.e(parcel, i10);
            } else if (c10 == 2) {
                iM = u7.a.m(parcel, i10);
            } else if (c10 != 3) {
                u7.a.p(parcel, i10);
            } else {
                jN = u7.a.n(parcel, i10);
            }
        }
        u7.a.i(parcel, iQ);
        return new Feature(iM, jN, strE);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new Feature[i10];
    }
}
