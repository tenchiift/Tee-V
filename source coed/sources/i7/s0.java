package i7;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.cast.TextTrackStyle;

/* JADX INFO: loaded from: classes.dex */
public final class s0 implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        String strE = null;
        String strE2 = null;
        float f10 = 0.0f;
        int iM = 0;
        int iM2 = 0;
        int iM3 = 0;
        int iM4 = 0;
        int iM5 = 0;
        int iM6 = 0;
        int iM7 = 0;
        int iM8 = 0;
        int iM9 = 0;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            switch ((char) i10) {
                case 2:
                    u7.a.s(parcel, i10, 4);
                    f10 = parcel.readFloat();
                    break;
                case 3:
                    iM = u7.a.m(parcel, i10);
                    break;
                case 4:
                    iM2 = u7.a.m(parcel, i10);
                    break;
                case 5:
                    iM3 = u7.a.m(parcel, i10);
                    break;
                case 6:
                    iM4 = u7.a.m(parcel, i10);
                    break;
                case 7:
                    iM5 = u7.a.m(parcel, i10);
                    break;
                case '\b':
                    iM6 = u7.a.m(parcel, i10);
                    break;
                case '\t':
                    iM7 = u7.a.m(parcel, i10);
                    break;
                case '\n':
                    strE = u7.a.e(parcel, i10);
                    break;
                case 11:
                    iM8 = u7.a.m(parcel, i10);
                    break;
                case '\f':
                    iM9 = u7.a.m(parcel, i10);
                    break;
                case '\r':
                    strE2 = u7.a.e(parcel, i10);
                    break;
                default:
                    u7.a.p(parcel, i10);
                    break;
            }
        }
        u7.a.i(parcel, iQ);
        return new TextTrackStyle(f10, iM, iM2, iM3, iM4, iM5, iM6, iM7, strE, iM8, iM9, strE2);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new TextTrackStyle[i10];
    }
}
