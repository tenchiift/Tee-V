package t7;

import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.Feature;
import com.google.android.gms.common.internal.ConnectionTelemetryConfiguration;
import com.google.android.gms.common.internal.zzj;

/* JADX INFO: loaded from: classes.dex */
public final class k0 implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        Bundle bundleA = null;
        Feature[] featureArr = null;
        ConnectionTelemetryConfiguration connectionTelemetryConfiguration = null;
        int iM = 0;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            char c10 = (char) i10;
            if (c10 == 1) {
                bundleA = u7.a.a(parcel, i10);
            } else if (c10 == 2) {
                featureArr = (Feature[]) u7.a.g(parcel, i10, Feature.CREATOR);
            } else if (c10 == 3) {
                iM = u7.a.m(parcel, i10);
            } else if (c10 != 4) {
                u7.a.p(parcel, i10);
            } else {
                connectionTelemetryConfiguration = (ConnectionTelemetryConfiguration) u7.a.d(parcel, i10, ConnectionTelemetryConfiguration.CREATOR);
            }
        }
        u7.a.i(parcel, iQ);
        zzj zzjVar = new zzj();
        zzjVar.f10859a = bundleA;
        zzjVar.f10860b = featureArr;
        zzjVar.f10861c = iM;
        zzjVar.f10862d = connectionTelemetryConfiguration;
        return zzjVar;
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new zzj[i10];
    }
}
