package t7;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.RootTelemetryConfiguration;

/* JADX INFO: loaded from: classes.dex */
public final class c0 implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        int iM = 0;
        boolean zJ = false;
        boolean zJ2 = false;
        int iM2 = 0;
        int iM3 = 0;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            char c10 = (char) i10;
            if (c10 == 1) {
                iM = u7.a.m(parcel, i10);
            } else if (c10 == 2) {
                zJ = u7.a.j(parcel, i10);
            } else if (c10 == 3) {
                zJ2 = u7.a.j(parcel, i10);
            } else if (c10 == 4) {
                iM2 = u7.a.m(parcel, i10);
            } else if (c10 != 5) {
                u7.a.p(parcel, i10);
            } else {
                iM3 = u7.a.m(parcel, i10);
            }
        }
        u7.a.i(parcel, iQ);
        return new RootTelemetryConfiguration(iM, zJ, zJ2, iM2, iM3);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new RootTelemetryConfiguration[i10];
    }
}
