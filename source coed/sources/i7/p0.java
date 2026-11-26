package i7;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.cast.MediaTrack;
import java.util.ArrayList;
import java.util.regex.Pattern;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class p0 implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        JSONObject jSONObject;
        int iQ = u7.a.q(parcel);
        long jN = 0;
        String strE = null;
        String strE2 = null;
        String strE3 = null;
        String strE4 = null;
        String strE5 = null;
        ArrayList<String> arrayListF = null;
        int iM = 0;
        int iM2 = 0;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            switch ((char) i10) {
                case 2:
                    jN = u7.a.n(parcel, i10);
                    break;
                case 3:
                    iM = u7.a.m(parcel, i10);
                    break;
                case 4:
                    strE2 = u7.a.e(parcel, i10);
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
                    iM2 = u7.a.m(parcel, i10);
                    break;
                case '\t':
                    arrayListF = u7.a.f(parcel, i10);
                    break;
                case '\n':
                    strE = u7.a.e(parcel, i10);
                    break;
                default:
                    u7.a.p(parcel, i10);
                    break;
            }
        }
        u7.a.i(parcel, iQ);
        Pattern pattern = o7.a.f29669a;
        if (strE == null) {
            jSONObject = null;
        } else {
            try {
                jSONObject = new JSONObject(strE);
            } catch (JSONException unused) {
                jSONObject = null;
            }
        }
        return new MediaTrack(jN, iM, strE2, strE3, strE4, strE5, iM2, arrayListF, jSONObject);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new MediaTrack[i10];
    }
}
