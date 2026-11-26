package i7;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.cast.AdBreakClipInfo;
import com.google.android.gms.cast.VastAdsRequest;

/* JADX INFO: loaded from: classes.dex */
public final class f implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        String strE = null;
        String strE2 = null;
        String strE3 = null;
        String strE4 = null;
        String strE5 = null;
        String strE6 = null;
        String strE7 = null;
        String strE8 = null;
        String strE9 = null;
        VastAdsRequest vastAdsRequest = null;
        long jN = 0;
        long jN2 = 0;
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
                    jN = u7.a.n(parcel, i10);
                    break;
                case 5:
                    strE3 = u7.a.e(parcel, i10);
                    break;
                case 6:
                    strE4 = u7.a.e(parcel, i10);
                    break;
                case 7:
                    strE5 = u7.a.e(parcel, i10);
                    break;
                case '\b':
                    strE6 = u7.a.e(parcel, i10);
                    break;
                case '\t':
                    strE7 = u7.a.e(parcel, i10);
                    break;
                case '\n':
                    strE8 = u7.a.e(parcel, i10);
                    break;
                case 11:
                    jN2 = u7.a.n(parcel, i10);
                    break;
                case '\f':
                    strE9 = u7.a.e(parcel, i10);
                    break;
                case '\r':
                    vastAdsRequest = (VastAdsRequest) u7.a.d(parcel, i10, VastAdsRequest.CREATOR);
                    break;
                default:
                    u7.a.p(parcel, i10);
                    break;
            }
        }
        u7.a.i(parcel, iQ);
        return new AdBreakClipInfo(strE, strE2, jN, strE3, strE4, strE5, strE6, strE7, strE8, jN2, strE9, vastAdsRequest);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new AdBreakClipInfo[i10];
    }
}
