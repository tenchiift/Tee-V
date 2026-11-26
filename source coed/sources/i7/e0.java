package i7;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.cast.MediaError;
import java.util.regex.Pattern;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class e0 implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        JSONObject jSONObject;
        int iQ = u7.a.q(parcel);
        String strE = null;
        Integer numValueOf = null;
        String strE2 = null;
        long jN = 0;
        String strE3 = null;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            char c10 = (char) i10;
            if (c10 == 2) {
                strE = u7.a.e(parcel, i10);
            } else if (c10 == 3) {
                jN = u7.a.n(parcel, i10);
            } else if (c10 == 4) {
                int iO = u7.a.o(parcel, i10);
                if (iO == 0) {
                    numValueOf = null;
                } else {
                    u7.a.r(parcel, iO);
                    numValueOf = Integer.valueOf(parcel.readInt());
                }
            } else if (c10 == 5) {
                strE2 = u7.a.e(parcel, i10);
            } else if (c10 != 6) {
                u7.a.p(parcel, i10);
            } else {
                strE3 = u7.a.e(parcel, i10);
            }
        }
        u7.a.i(parcel, iQ);
        Pattern pattern = o7.a.f29669a;
        if (strE3 == null) {
            jSONObject = null;
        } else {
            try {
                jSONObject = new JSONObject(strE3);
            } catch (JSONException unused) {
                jSONObject = null;
            }
        }
        return new MediaError(strE, jN, numValueOf, strE2, jSONObject);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new MediaError[i10];
    }
}
