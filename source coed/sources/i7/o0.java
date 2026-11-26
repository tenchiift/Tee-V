package i7;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.cast.AdBreakStatus;
import com.google.android.gms.cast.MediaInfo;
import com.google.android.gms.cast.MediaLiveSeekableRange;
import com.google.android.gms.cast.MediaQueueData;
import com.google.android.gms.cast.MediaQueueItem;
import com.google.android.gms.cast.MediaStatus;
import com.google.android.gms.cast.VideoInfo;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class o0 implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        MediaInfo mediaInfo = null;
        long[] jArrC = null;
        String strE = null;
        ArrayList arrayListH = null;
        AdBreakStatus adBreakStatus = null;
        VideoInfo videoInfo = null;
        MediaLiveSeekableRange mediaLiveSeekableRange = null;
        MediaQueueData mediaQueueData = null;
        long jN = 0;
        long jN2 = 0;
        long jN3 = 0;
        double dK = 0.0d;
        double dK2 = 0.0d;
        int iM = 0;
        int iM2 = 0;
        int iM3 = 0;
        boolean zJ = false;
        int iM4 = 0;
        int iM5 = 0;
        int iM6 = 0;
        boolean zJ2 = false;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            switch ((char) i10) {
                case 2:
                    mediaInfo = (MediaInfo) u7.a.d(parcel, i10, MediaInfo.CREATOR);
                    break;
                case 3:
                    jN = u7.a.n(parcel, i10);
                    break;
                case 4:
                    iM = u7.a.m(parcel, i10);
                    break;
                case 5:
                    dK = u7.a.k(parcel, i10);
                    break;
                case 6:
                    iM2 = u7.a.m(parcel, i10);
                    break;
                case 7:
                    iM3 = u7.a.m(parcel, i10);
                    break;
                case '\b':
                    jN2 = u7.a.n(parcel, i10);
                    break;
                case '\t':
                    jN3 = u7.a.n(parcel, i10);
                    break;
                case '\n':
                    dK2 = u7.a.k(parcel, i10);
                    break;
                case 11:
                    zJ = u7.a.j(parcel, i10);
                    break;
                case '\f':
                    jArrC = u7.a.c(parcel, i10);
                    break;
                case '\r':
                    iM4 = u7.a.m(parcel, i10);
                    break;
                case 14:
                    iM5 = u7.a.m(parcel, i10);
                    break;
                case 15:
                    strE = u7.a.e(parcel, i10);
                    break;
                case 16:
                    iM6 = u7.a.m(parcel, i10);
                    break;
                case 17:
                    arrayListH = u7.a.h(parcel, i10, MediaQueueItem.CREATOR);
                    break;
                case 18:
                    zJ2 = u7.a.j(parcel, i10);
                    break;
                case 19:
                    adBreakStatus = (AdBreakStatus) u7.a.d(parcel, i10, AdBreakStatus.CREATOR);
                    break;
                case 20:
                    videoInfo = (VideoInfo) u7.a.d(parcel, i10, VideoInfo.CREATOR);
                    break;
                case 21:
                    mediaLiveSeekableRange = (MediaLiveSeekableRange) u7.a.d(parcel, i10, MediaLiveSeekableRange.CREATOR);
                    break;
                case 22:
                    mediaQueueData = (MediaQueueData) u7.a.d(parcel, i10, MediaQueueData.CREATOR);
                    break;
                default:
                    u7.a.p(parcel, i10);
                    break;
            }
        }
        u7.a.i(parcel, iQ);
        return new MediaStatus(mediaInfo, jN, iM, dK, iM2, iM3, jN2, jN3, dK2, zJ, jArrC, iM4, iM5, strE, iM6, arrayListH, zJ2, adBreakStatus, videoInfo, mediaLiveSeekableRange, mediaQueueData);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new MediaStatus[i10];
    }
}
