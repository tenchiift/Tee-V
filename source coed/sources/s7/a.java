package s7;

import android.net.Uri;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.images.WebImage;

/* JADX INFO: loaded from: classes.dex */
public final class a implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        int iM = 0;
        Uri uri = null;
        int iM2 = 0;
        int iM3 = 0;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            char c10 = (char) i10;
            if (c10 == 1) {
                iM = u7.a.m(parcel, i10);
            } else if (c10 == 2) {
                uri = (Uri) u7.a.d(parcel, i10, Uri.CREATOR);
            } else if (c10 == 3) {
                iM2 = u7.a.m(parcel, i10);
            } else if (c10 != 4) {
                u7.a.p(parcel, i10);
            } else {
                iM3 = u7.a.m(parcel, i10);
            }
        }
        u7.a.i(parcel, iQ);
        return new WebImage(iM, uri, iM2, iM3);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new WebImage[i10];
    }
}
