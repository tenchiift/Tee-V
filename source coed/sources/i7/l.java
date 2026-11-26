package i7;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.cast.zzap;
import com.google.android.gms.cast.zzar;

/* JADX INFO: loaded from: classes.dex */
public final class l implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        zzap zzapVar = null;
        zzap zzapVar2 = null;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            char c10 = (char) i10;
            if (c10 == 2) {
                zzapVar = (zzap) u7.a.d(parcel, i10, zzap.CREATOR);
            } else if (c10 != 3) {
                u7.a.p(parcel, i10);
            } else {
                zzapVar2 = (zzap) u7.a.d(parcel, i10, zzap.CREATOR);
            }
        }
        u7.a.i(parcel, iQ);
        return new zzar(zzapVar, zzapVar2);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new zzar[i10];
    }
}
