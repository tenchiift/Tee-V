package i7;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.cast.MediaMetadata;
import com.google.android.gms.cast.MediaQueueContainerMetadata;
import com.google.android.gms.common.images.WebImage;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class l0 implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        int iM = 0;
        String strE = null;
        double dK = 0.0d;
        ArrayList arrayListH = null;
        ArrayList arrayListH2 = null;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            char c10 = (char) i10;
            if (c10 == 2) {
                iM = u7.a.m(parcel, i10);
            } else if (c10 == 3) {
                strE = u7.a.e(parcel, i10);
            } else if (c10 == 4) {
                arrayListH = u7.a.h(parcel, i10, MediaMetadata.CREATOR);
            } else if (c10 == 5) {
                arrayListH2 = u7.a.h(parcel, i10, WebImage.CREATOR);
            } else if (c10 != 6) {
                u7.a.p(parcel, i10);
            } else {
                dK = u7.a.k(parcel, i10);
            }
        }
        u7.a.i(parcel, iQ);
        MediaQueueContainerMetadata mediaQueueContainerMetadata = new MediaQueueContainerMetadata();
        mediaQueueContainerMetadata.f10438a = iM;
        mediaQueueContainerMetadata.f10439b = strE;
        mediaQueueContainerMetadata.f10440c = arrayListH;
        mediaQueueContainerMetadata.f10441d = arrayListH2;
        mediaQueueContainerMetadata.f10442e = dK;
        return mediaQueueContainerMetadata;
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new MediaQueueContainerMetadata[i10];
    }
}
