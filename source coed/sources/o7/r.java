package o7;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.cast.internal.zza;

/* JADX INFO: loaded from: classes.dex */
public final class r implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        String strE = null;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            if (((char) i10) != 2) {
                u7.a.p(parcel, i10);
            } else {
                strE = u7.a.e(parcel, i10);
            }
        }
        u7.a.i(parcel, iQ);
        return new zza(strE);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new zza[i10];
    }
}
