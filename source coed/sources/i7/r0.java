package i7;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.cast.MediaLoadRequestData;
import com.google.android.gms.cast.SessionState;
import java.util.regex.Pattern;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class r0 implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        JSONObject jSONObject = null;
        MediaLoadRequestData mediaLoadRequestData = null;
        String strE = null;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            char c10 = (char) i10;
            if (c10 == 2) {
                mediaLoadRequestData = (MediaLoadRequestData) u7.a.d(parcel, i10, MediaLoadRequestData.CREATOR);
            } else if (c10 != 3) {
                u7.a.p(parcel, i10);
            } else {
                strE = u7.a.e(parcel, i10);
            }
        }
        u7.a.i(parcel, iQ);
        Pattern pattern = o7.a.f29669a;
        if (strE != null) {
            try {
                jSONObject = new JSONObject(strE);
            } catch (JSONException unused) {
            }
        }
        return new SessionState(mediaLoadRequestData, jSONObject);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new SessionState[i10];
    }
}
