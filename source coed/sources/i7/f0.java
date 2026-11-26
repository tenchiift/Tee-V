package i7;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.cast.AdBreakClipInfo;
import com.google.android.gms.cast.AdBreakInfo;
import com.google.android.gms.cast.MediaInfo;
import com.google.android.gms.cast.MediaMetadata;
import com.google.android.gms.cast.MediaTrack;
import com.google.android.gms.cast.TextTrackStyle;
import com.google.android.gms.cast.VastAdsRequest;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class f0 implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        String strE = null;
        String strE2 = null;
        MediaMetadata mediaMetadata = null;
        ArrayList arrayListH = null;
        TextTrackStyle textTrackStyle = null;
        String strE3 = null;
        ArrayList arrayListH2 = null;
        ArrayList arrayListH3 = null;
        String strE4 = null;
        VastAdsRequest vastAdsRequest = null;
        String strE5 = null;
        String strE6 = null;
        String strE7 = null;
        String strE8 = null;
        long jN = 0;
        long jN2 = 0;
        int iM = 0;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            switch ((char) i10) {
                case 2:
                    strE = u7.a.e(parcel, i10);
                    break;
                case 3:
                    iM = u7.a.m(parcel, i10);
                    break;
                case 4:
                    strE2 = u7.a.e(parcel, i10);
                    break;
                case 5:
                    mediaMetadata = (MediaMetadata) u7.a.d(parcel, i10, MediaMetadata.CREATOR);
                    break;
                case 6:
                    jN = u7.a.n(parcel, i10);
                    break;
                case 7:
                    arrayListH = u7.a.h(parcel, i10, MediaTrack.CREATOR);
                    break;
                case '\b':
                    textTrackStyle = (TextTrackStyle) u7.a.d(parcel, i10, TextTrackStyle.CREATOR);
                    break;
                case '\t':
                    strE3 = u7.a.e(parcel, i10);
                    break;
                case '\n':
                    arrayListH2 = u7.a.h(parcel, i10, AdBreakInfo.CREATOR);
                    break;
                case 11:
                    arrayListH3 = u7.a.h(parcel, i10, AdBreakClipInfo.CREATOR);
                    break;
                case '\f':
                    strE4 = u7.a.e(parcel, i10);
                    break;
                case '\r':
                    vastAdsRequest = (VastAdsRequest) u7.a.d(parcel, i10, VastAdsRequest.CREATOR);
                    break;
                case 14:
                    jN2 = u7.a.n(parcel, i10);
                    break;
                case 15:
                    strE5 = u7.a.e(parcel, i10);
                    break;
                case 16:
                    strE6 = u7.a.e(parcel, i10);
                    break;
                case 17:
                    strE7 = u7.a.e(parcel, i10);
                    break;
                case 18:
                    strE8 = u7.a.e(parcel, i10);
                    break;
                default:
                    u7.a.p(parcel, i10);
                    break;
            }
        }
        u7.a.i(parcel, iQ);
        return new MediaInfo(strE, iM, strE2, mediaMetadata, jN, arrayListH, textTrackStyle, strE3, arrayListH2, arrayListH3, strE4, vastAdsRequest, jN2, strE5, strE6, strE7, strE8);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new MediaInfo[i10];
    }
}
