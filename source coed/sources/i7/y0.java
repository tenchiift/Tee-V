package i7;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.cast.CastDevice;
import com.google.android.gms.common.images.WebImage;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class y0 implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        String strE = null;
        String strE2 = null;
        String strE3 = null;
        String strE4 = null;
        String strE5 = null;
        ArrayList arrayListH = null;
        String strE6 = null;
        String strE7 = null;
        String strE8 = null;
        byte[] bArr = null;
        String strE9 = null;
        int iM = 0;
        int iM2 = 0;
        int iM3 = -1;
        int iM4 = 0;
        boolean zJ = false;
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
                    strE3 = u7.a.e(parcel, i10);
                    break;
                case 5:
                    strE4 = u7.a.e(parcel, i10);
                    break;
                case 6:
                    strE5 = u7.a.e(parcel, i10);
                    break;
                case 7:
                    iM = u7.a.m(parcel, i10);
                    break;
                case '\b':
                    arrayListH = u7.a.h(parcel, i10, WebImage.CREATOR);
                    break;
                case '\t':
                    iM2 = u7.a.m(parcel, i10);
                    break;
                case '\n':
                    iM3 = u7.a.m(parcel, i10);
                    break;
                case 11:
                    strE6 = u7.a.e(parcel, i10);
                    break;
                case '\f':
                    strE7 = u7.a.e(parcel, i10);
                    break;
                case '\r':
                    iM4 = u7.a.m(parcel, i10);
                    break;
                case 14:
                    strE8 = u7.a.e(parcel, i10);
                    break;
                case 15:
                    int iO = u7.a.o(parcel, i10);
                    int iDataPosition = parcel.dataPosition();
                    if (iO != 0) {
                        byte[] bArrCreateByteArray = parcel.createByteArray();
                        parcel.setDataPosition(iDataPosition + iO);
                        bArr = bArrCreateByteArray;
                    } else {
                        bArr = null;
                    }
                    break;
                case 16:
                    strE9 = u7.a.e(parcel, i10);
                    break;
                case 17:
                    zJ = u7.a.j(parcel, i10);
                    break;
                default:
                    u7.a.p(parcel, i10);
                    break;
            }
        }
        u7.a.i(parcel, iQ);
        return new CastDevice(strE, strE2, strE3, strE4, strE5, iM, arrayListH, iM2, iM3, strE6, strE7, iM4, strE8, bArr, strE9, zJ);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new CastDevice[i10];
    }
}
