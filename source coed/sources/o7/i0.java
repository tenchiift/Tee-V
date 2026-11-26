package o7;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.cast.ApplicationMetadata;
import com.google.android.gms.cast.internal.zzy;
import com.google.android.gms.cast.zzar;

/* JADX INFO: loaded from: classes.dex */
public final class i0 implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        double dK = 0.0d;
        double dK2 = 0.0d;
        ApplicationMetadata applicationMetadata = null;
        zzar zzarVar = null;
        boolean zJ = false;
        int iM = 0;
        int iM2 = 0;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            switch ((char) i10) {
                case 2:
                    dK = u7.a.k(parcel, i10);
                    break;
                case 3:
                    zJ = u7.a.j(parcel, i10);
                    break;
                case 4:
                    iM = u7.a.m(parcel, i10);
                    break;
                case 5:
                    applicationMetadata = (ApplicationMetadata) u7.a.d(parcel, i10, ApplicationMetadata.CREATOR);
                    break;
                case 6:
                    iM2 = u7.a.m(parcel, i10);
                    break;
                case 7:
                    zzarVar = (zzar) u7.a.d(parcel, i10, zzar.CREATOR);
                    break;
                case '\b':
                    dK2 = u7.a.k(parcel, i10);
                    break;
                default:
                    u7.a.p(parcel, i10);
                    break;
            }
        }
        u7.a.i(parcel, iQ);
        return new zzy(dK, zJ, iM, applicationMetadata, iM2, zzarVar, dK2);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new zzy[i10];
    }
}
