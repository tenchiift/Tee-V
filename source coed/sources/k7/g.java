package k7;

import android.os.IBinder;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.cast.framework.media.NotificationOptions;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class g implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        ArrayList<String> arrayListF = null;
        int[] iArrB = null;
        String strE = null;
        IBinder iBinderL = null;
        long jN = 0;
        int iM = 0;
        int iM2 = 0;
        int iM3 = 0;
        int iM4 = 0;
        int iM5 = 0;
        int iM6 = 0;
        int iM7 = 0;
        int iM8 = 0;
        int iM9 = 0;
        int iM10 = 0;
        int iM11 = 0;
        int iM12 = 0;
        int iM13 = 0;
        int iM14 = 0;
        int iM15 = 0;
        int iM16 = 0;
        int iM17 = 0;
        int iM18 = 0;
        int iM19 = 0;
        int iM20 = 0;
        int iM21 = 0;
        int iM22 = 0;
        int iM23 = 0;
        int iM24 = 0;
        int iM25 = 0;
        int iM26 = 0;
        int iM27 = 0;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            switch ((char) i10) {
                case 2:
                    arrayListF = u7.a.f(parcel, i10);
                    break;
                case 3:
                    iArrB = u7.a.b(parcel, i10);
                    break;
                case 4:
                    jN = u7.a.n(parcel, i10);
                    break;
                case 5:
                    strE = u7.a.e(parcel, i10);
                    break;
                case 6:
                    iM = u7.a.m(parcel, i10);
                    break;
                case 7:
                    iM2 = u7.a.m(parcel, i10);
                    break;
                case '\b':
                    iM3 = u7.a.m(parcel, i10);
                    break;
                case '\t':
                    iM4 = u7.a.m(parcel, i10);
                    break;
                case '\n':
                    iM5 = u7.a.m(parcel, i10);
                    break;
                case 11:
                    iM6 = u7.a.m(parcel, i10);
                    break;
                case '\f':
                    iM7 = u7.a.m(parcel, i10);
                    break;
                case '\r':
                    iM8 = u7.a.m(parcel, i10);
                    break;
                case 14:
                    iM9 = u7.a.m(parcel, i10);
                    break;
                case 15:
                    iM10 = u7.a.m(parcel, i10);
                    break;
                case 16:
                    iM11 = u7.a.m(parcel, i10);
                    break;
                case 17:
                    iM12 = u7.a.m(parcel, i10);
                    break;
                case 18:
                    iM13 = u7.a.m(parcel, i10);
                    break;
                case 19:
                    iM14 = u7.a.m(parcel, i10);
                    break;
                case 20:
                    iM15 = u7.a.m(parcel, i10);
                    break;
                case 21:
                    iM16 = u7.a.m(parcel, i10);
                    break;
                case 22:
                    iM17 = u7.a.m(parcel, i10);
                    break;
                case 23:
                    iM18 = u7.a.m(parcel, i10);
                    break;
                case 24:
                    iM19 = u7.a.m(parcel, i10);
                    break;
                case 25:
                    iM20 = u7.a.m(parcel, i10);
                    break;
                case 26:
                    iM21 = u7.a.m(parcel, i10);
                    break;
                case 27:
                    iM22 = u7.a.m(parcel, i10);
                    break;
                case 28:
                    iM23 = u7.a.m(parcel, i10);
                    break;
                case 29:
                    iM24 = u7.a.m(parcel, i10);
                    break;
                case 30:
                    iM25 = u7.a.m(parcel, i10);
                    break;
                case 31:
                    iM26 = u7.a.m(parcel, i10);
                    break;
                case ' ':
                    iM27 = u7.a.m(parcel, i10);
                    break;
                case '!':
                    iBinderL = u7.a.l(parcel, i10);
                    break;
                default:
                    u7.a.p(parcel, i10);
                    break;
            }
        }
        u7.a.i(parcel, iQ);
        return new NotificationOptions(arrayListF, iArrB, jN, strE, iM, iM2, iM3, iM4, iM5, iM6, iM7, iM8, iM9, iM10, iM11, iM12, iM13, iM14, iM15, iM16, iM17, iM18, iM19, iM20, iM21, iM22, iM23, iM24, iM25, iM26, iM27, iBinderL);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new NotificationOptions[i10];
    }
}
