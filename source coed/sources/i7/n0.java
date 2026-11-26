package i7;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.cast.MediaInfo;
import com.google.android.gms.cast.MediaQueueItem;

/* JADX INFO: loaded from: classes.dex */
public final class n0 implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        MediaInfo mediaInfo = null;
        long[] jArrC = null;
        String strE = null;
        double dK = 0.0d;
        double dK2 = 0.0d;
        double dK3 = 0.0d;
        int iM = 0;
        boolean zJ = false;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            switch ((char) i10) {
                case 2:
                    mediaInfo = (MediaInfo) u7.a.d(parcel, i10, MediaInfo.CREATOR);
                    break;
                case 3:
                    iM = u7.a.m(parcel, i10);
                    break;
                case 4:
                    zJ = u7.a.j(parcel, i10);
                    break;
                case 5:
                    dK = u7.a.k(parcel, i10);
                    break;
                case 6:
                    dK2 = u7.a.k(parcel, i10);
                    break;
                case 7:
                    dK3 = u7.a.k(parcel, i10);
                    break;
                case '\b':
                    jArrC = u7.a.c(parcel, i10);
                    break;
                case '\t':
                    strE = u7.a.e(parcel, i10);
                    break;
                default:
                    u7.a.p(parcel, i10);
                    break;
            }
        }
        u7.a.i(parcel, iQ);
        return new MediaQueueItem(mediaInfo, iM, zJ, dK, dK2, dK3, jArrC, strE);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new MediaQueueItem[i10];
    }
}
