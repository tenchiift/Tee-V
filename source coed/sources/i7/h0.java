package i7;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.cast.MediaInfo;
import com.google.android.gms.cast.MediaLoadRequestData;
import com.google.android.gms.cast.MediaQueueData;
import java.util.regex.Pattern;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class h0 implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        JSONObject jSONObject;
        int iQ = u7.a.q(parcel);
        MediaInfo mediaInfo = null;
        MediaQueueData mediaQueueData = null;
        Boolean boolValueOf = null;
        long[] jArrC = null;
        String strE = null;
        String strE2 = null;
        String strE3 = null;
        String strE4 = null;
        long jN = 0;
        long jN2 = 0;
        double dK = 0.0d;
        String strE5 = null;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            switch ((char) i10) {
                case 2:
                    mediaInfo = (MediaInfo) u7.a.d(parcel, i10, MediaInfo.CREATOR);
                    break;
                case 3:
                    mediaQueueData = (MediaQueueData) u7.a.d(parcel, i10, MediaQueueData.CREATOR);
                    break;
                case 4:
                    int iO = u7.a.o(parcel, i10);
                    if (iO != 0) {
                        u7.a.r(parcel, iO);
                        boolValueOf = Boolean.valueOf(parcel.readInt() != 0);
                    } else {
                        boolValueOf = null;
                    }
                    break;
                case 5:
                    jN = u7.a.n(parcel, i10);
                    break;
                case 6:
                    dK = u7.a.k(parcel, i10);
                    break;
                case 7:
                    jArrC = u7.a.c(parcel, i10);
                    break;
                case '\b':
                    strE5 = u7.a.e(parcel, i10);
                    break;
                case '\t':
                    strE = u7.a.e(parcel, i10);
                    break;
                case '\n':
                    strE2 = u7.a.e(parcel, i10);
                    break;
                case 11:
                    strE3 = u7.a.e(parcel, i10);
                    break;
                case '\f':
                    strE4 = u7.a.e(parcel, i10);
                    break;
                case '\r':
                    jN2 = u7.a.n(parcel, i10);
                    break;
                default:
                    u7.a.p(parcel, i10);
                    break;
            }
        }
        u7.a.i(parcel, iQ);
        Pattern pattern = o7.a.f29669a;
        if (strE5 == null) {
            jSONObject = null;
        } else {
            try {
                jSONObject = new JSONObject(strE5);
            } catch (JSONException unused) {
                jSONObject = null;
            }
        }
        return new MediaLoadRequestData(mediaInfo, mediaQueueData, boolValueOf, jN, dK, jArrC, jSONObject, strE, strE2, strE3, strE4, jN2);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new MediaLoadRequestData[i10];
    }
}
