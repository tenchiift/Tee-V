package i7;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.cast.MediaQueueContainerMetadata;
import com.google.android.gms.cast.MediaQueueData;
import com.google.android.gms.cast.MediaQueueItem;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class m0 implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        String strE = null;
        String strE2 = null;
        ArrayList arrayListH = null;
        long jN = 0;
        int iM = 0;
        int iM2 = 0;
        int iM3 = 0;
        String strE3 = null;
        MediaQueueContainerMetadata mediaQueueContainerMetadata = null;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            switch ((char) i10) {
                case 2:
                    strE = u7.a.e(parcel, i10);
                    break;
                case 3:
                    strE2 = u7.a.e(parcel, i10);
                    break;
                case 4:
                    iM = u7.a.m(parcel, i10);
                    break;
                case 5:
                    strE3 = u7.a.e(parcel, i10);
                    break;
                case 6:
                    mediaQueueContainerMetadata = (MediaQueueContainerMetadata) u7.a.d(parcel, i10, MediaQueueContainerMetadata.CREATOR);
                    break;
                case 7:
                    iM2 = u7.a.m(parcel, i10);
                    break;
                case '\b':
                    arrayListH = u7.a.h(parcel, i10, MediaQueueItem.CREATOR);
                    break;
                case '\t':
                    iM3 = u7.a.m(parcel, i10);
                    break;
                case '\n':
                    jN = u7.a.n(parcel, i10);
                    break;
                default:
                    u7.a.p(parcel, i10);
                    break;
            }
        }
        u7.a.i(parcel, iQ);
        MediaQueueData mediaQueueData = new MediaQueueData();
        mediaQueueData.f10443a = strE;
        mediaQueueData.f10444b = strE2;
        mediaQueueData.f10445c = iM;
        mediaQueueData.f10446d = strE3;
        mediaQueueData.f10447e = mediaQueueContainerMetadata;
        mediaQueueData.f10448f = iM2;
        mediaQueueData.f10449g = arrayListH;
        mediaQueueData.f10450h = iM3;
        mediaQueueData.f10451i = jN;
        return mediaQueueData;
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new MediaQueueData[i10];
    }
}
