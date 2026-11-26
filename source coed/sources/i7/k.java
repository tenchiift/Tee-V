package i7;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.cast.zzap;

/* JADX INFO: loaded from: classes.dex */
public final class k implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        float f10 = 0.0f;
        float f11 = 0.0f;
        float f12 = 0.0f;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            char c10 = (char) i10;
            if (c10 == 2) {
                u7.a.s(parcel, i10, 4);
                f10 = parcel.readFloat();
            } else if (c10 == 3) {
                u7.a.s(parcel, i10, 4);
                f11 = parcel.readFloat();
            } else if (c10 != 4) {
                u7.a.p(parcel, i10);
            } else {
                u7.a.s(parcel, i10, 4);
                f12 = parcel.readFloat();
            }
        }
        u7.a.i(parcel, iQ);
        return new zzap(f10, f11, f12);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new zzap[i10];
    }
}
