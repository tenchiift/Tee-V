package g7;

import android.net.Uri;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.auth.api.signin.GoogleSignInAccount;
import com.google.android.gms.common.api.Scope;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class a implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        String strE = null;
        String strE2 = null;
        String strE3 = null;
        String strE4 = null;
        Uri uri = null;
        String strE5 = null;
        String strE6 = null;
        ArrayList arrayListH = null;
        String strE7 = null;
        String strE8 = null;
        long jN = 0;
        int iM = 0;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            switch ((char) i10) {
                case 1:
                    iM = u7.a.m(parcel, i10);
                    break;
                case 2:
                    strE = u7.a.e(parcel, i10);
                    break;
                case 3:
                    strE2 = u7.a.e(parcel, i10);
                    break;
                case 4:
                    strE3 = u7.a.e(parcel, i10);
                    break;
                case 5:
                    strE4 = u7.a.e(parcel, i10);
                    break;
                case 6:
                    uri = (Uri) u7.a.d(parcel, i10, Uri.CREATOR);
                    break;
                case 7:
                    strE5 = u7.a.e(parcel, i10);
                    break;
                case '\b':
                    jN = u7.a.n(parcel, i10);
                    break;
                case '\t':
                    strE6 = u7.a.e(parcel, i10);
                    break;
                case '\n':
                    arrayListH = u7.a.h(parcel, i10, Scope.CREATOR);
                    break;
                case 11:
                    strE7 = u7.a.e(parcel, i10);
                    break;
                case '\f':
                    strE8 = u7.a.e(parcel, i10);
                    break;
                default:
                    u7.a.p(parcel, i10);
                    break;
            }
        }
        u7.a.i(parcel, iQ);
        return new GoogleSignInAccount(iM, strE, strE2, strE3, strE4, uri, strE5, jN, strE6, arrayListH, strE7, strE8);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new GoogleSignInAccount[i10];
    }
}
