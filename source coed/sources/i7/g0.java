package i7;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.cast.MediaLiveSeekableRange;

/* JADX INFO: loaded from: classes.dex */
public final class g0 implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        long jN = 0;
        long jN2 = 0;
        boolean zJ = false;
        boolean zJ2 = false;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            char c10 = (char) i10;
            if (c10 == 2) {
                jN = u7.a.n(parcel, i10);
            } else if (c10 == 3) {
                jN2 = u7.a.n(parcel, i10);
            } else if (c10 == 4) {
                zJ = u7.a.j(parcel, i10);
            } else if (c10 != 5) {
                u7.a.p(parcel, i10);
            } else {
                zJ2 = u7.a.j(parcel, i10);
            }
        }
        u7.a.i(parcel, iQ);
        return new MediaLiveSeekableRange(jN, jN2, zJ, zJ2);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new MediaLiveSeekableRange[i10];
    }
}
