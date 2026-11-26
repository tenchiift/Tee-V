package t7;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.api.Scope;
import com.google.android.gms.common.internal.zax;

/* JADX INFO: loaded from: classes.dex */
public final class w implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        int iM = 0;
        Scope[] scopeArr = null;
        int iM2 = 0;
        int iM3 = 0;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            char c10 = (char) i10;
            if (c10 == 1) {
                iM = u7.a.m(parcel, i10);
            } else if (c10 == 2) {
                iM2 = u7.a.m(parcel, i10);
            } else if (c10 == 3) {
                iM3 = u7.a.m(parcel, i10);
            } else if (c10 != 4) {
                u7.a.p(parcel, i10);
            } else {
                scopeArr = (Scope[]) u7.a.g(parcel, i10, Scope.CREATOR);
            }
        }
        u7.a.i(parcel, iQ);
        return new zax(iM, iM2, iM3, scopeArr);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new zax[i10];
    }
}
