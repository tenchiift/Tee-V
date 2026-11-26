package m8;

import android.content.Intent;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.signin.internal.zaa;

/* JADX INFO: loaded from: classes.dex */
public final class b implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        int iM = 0;
        Intent intent = null;
        int iM2 = 0;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            char c10 = (char) i10;
            if (c10 == 1) {
                iM = u7.a.m(parcel, i10);
            } else if (c10 == 2) {
                iM2 = u7.a.m(parcel, i10);
            } else if (c10 != 3) {
                u7.a.p(parcel, i10);
            } else {
                intent = (Intent) u7.a.d(parcel, i10, Intent.CREATOR);
            }
        }
        u7.a.i(parcel, iQ);
        return new zaa(iM, iM2, intent);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new zaa[i10];
    }
}
