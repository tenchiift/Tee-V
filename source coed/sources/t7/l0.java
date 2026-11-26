package t7;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.ConnectionTelemetryConfiguration;
import com.google.android.gms.common.internal.RootTelemetryConfiguration;

/* JADX INFO: loaded from: classes.dex */
public final class l0 implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        RootTelemetryConfiguration rootTelemetryConfiguration = null;
        int[] iArrB = null;
        int[] iArrB2 = null;
        boolean zJ = false;
        boolean zJ2 = false;
        int iM = 0;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            switch ((char) i10) {
                case 1:
                    rootTelemetryConfiguration = (RootTelemetryConfiguration) u7.a.d(parcel, i10, RootTelemetryConfiguration.CREATOR);
                    break;
                case 2:
                    zJ = u7.a.j(parcel, i10);
                    break;
                case 3:
                    zJ2 = u7.a.j(parcel, i10);
                    break;
                case 4:
                    iArrB = u7.a.b(parcel, i10);
                    break;
                case 5:
                    iM = u7.a.m(parcel, i10);
                    break;
                case 6:
                    iArrB2 = u7.a.b(parcel, i10);
                    break;
                default:
                    u7.a.p(parcel, i10);
                    break;
            }
        }
        u7.a.i(parcel, iQ);
        return new ConnectionTelemetryConfiguration(rootTelemetryConfiguration, zJ, zJ2, iArrB, iM, iArrB2);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new ConnectionTelemetryConfiguration[i10];
    }
}
