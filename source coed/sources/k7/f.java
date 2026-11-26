package k7;

import android.os.IBinder;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.cast.framework.media.CastMediaOptions;
import com.google.android.gms.cast.framework.media.NotificationOptions;

/* JADX INFO: loaded from: classes.dex */
public final class f implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        String strE = null;
        String strE2 = null;
        IBinder iBinderL = null;
        NotificationOptions notificationOptions = null;
        boolean zJ = false;
        boolean zJ2 = false;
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
                    iBinderL = u7.a.l(parcel, i10);
                    break;
                case 5:
                    notificationOptions = (NotificationOptions) u7.a.d(parcel, i10, NotificationOptions.CREATOR);
                    break;
                case 6:
                    zJ = u7.a.j(parcel, i10);
                    break;
                case 7:
                    zJ2 = u7.a.j(parcel, i10);
                    break;
                default:
                    u7.a.p(parcel, i10);
                    break;
            }
        }
        u7.a.i(parcel, iQ);
        return new CastMediaOptions(strE, strE2, iBinderL, notificationOptions, zJ, zJ2);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new CastMediaOptions[i10];
    }
}
