package j7;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.cast.LaunchOptions;
import com.google.android.gms.cast.framework.CastOptions;
import com.google.android.gms.cast.framework.media.CastMediaOptions;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class c0 implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        String strE = null;
        ArrayList<String> arrayListF = null;
        LaunchOptions launchOptions = null;
        CastMediaOptions castMediaOptions = null;
        double dK = 0.0d;
        boolean zJ = false;
        boolean zJ2 = false;
        boolean zJ3 = false;
        boolean zJ4 = false;
        boolean zJ5 = false;
        boolean zJ6 = false;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            switch ((char) i10) {
                case 2:
                    strE = u7.a.e(parcel, i10);
                    break;
                case 3:
                    arrayListF = u7.a.f(parcel, i10);
                    break;
                case 4:
                    zJ = u7.a.j(parcel, i10);
                    break;
                case 5:
                    launchOptions = (LaunchOptions) u7.a.d(parcel, i10, LaunchOptions.CREATOR);
                    break;
                case 6:
                    zJ2 = u7.a.j(parcel, i10);
                    break;
                case 7:
                    castMediaOptions = (CastMediaOptions) u7.a.d(parcel, i10, CastMediaOptions.CREATOR);
                    break;
                case '\b':
                    zJ3 = u7.a.j(parcel, i10);
                    break;
                case '\t':
                    dK = u7.a.k(parcel, i10);
                    break;
                case '\n':
                    zJ4 = u7.a.j(parcel, i10);
                    break;
                case 11:
                    zJ5 = u7.a.j(parcel, i10);
                    break;
                case '\f':
                    zJ6 = u7.a.j(parcel, i10);
                    break;
                default:
                    u7.a.p(parcel, i10);
                    break;
            }
        }
        u7.a.i(parcel, iQ);
        return new CastOptions(strE, arrayListF, zJ, launchOptions, zJ2, castMediaOptions, zJ3, dK, zJ4, zJ5, zJ6);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new CastOptions[i10];
    }
}
