package i7;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.cast.AdBreakInfo;

/* JADX INFO: loaded from: classes.dex */
public final class p implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        long jN = 0;
        long jN2 = 0;
        String strE = null;
        String[] strArr = null;
        boolean zJ = false;
        boolean zJ2 = false;
        boolean zJ3 = false;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            switch ((char) i10) {
                case 2:
                    jN = u7.a.n(parcel, i10);
                    break;
                case 3:
                    strE = u7.a.e(parcel, i10);
                    break;
                case 4:
                    jN2 = u7.a.n(parcel, i10);
                    break;
                case 5:
                    zJ = u7.a.j(parcel, i10);
                    break;
                case 6:
                    int iO = u7.a.o(parcel, i10);
                    int iDataPosition = parcel.dataPosition();
                    if (iO != 0) {
                        String[] strArrCreateStringArray = parcel.createStringArray();
                        parcel.setDataPosition(iDataPosition + iO);
                        strArr = strArrCreateStringArray;
                    } else {
                        strArr = null;
                    }
                    break;
                case 7:
                    zJ2 = u7.a.j(parcel, i10);
                    break;
                case '\b':
                    zJ3 = u7.a.j(parcel, i10);
                    break;
                default:
                    u7.a.p(parcel, i10);
                    break;
            }
        }
        u7.a.i(parcel, iQ);
        return new AdBreakInfo(jN, strE, jN2, zJ, strArr, zJ2, zJ3);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new AdBreakInfo[i10];
    }
}
