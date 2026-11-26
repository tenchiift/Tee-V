package t7;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.MethodInvocation;

/* JADX INFO: loaded from: classes.dex */
public final class t implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        long jN = 0;
        long jN2 = 0;
        String strE = null;
        String strE2 = null;
        int iM = 0;
        int iM2 = 0;
        int iM3 = 0;
        int iM4 = 0;
        int iM5 = -1;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            switch ((char) i10) {
                case 1:
                    iM = u7.a.m(parcel, i10);
                    break;
                case 2:
                    iM2 = u7.a.m(parcel, i10);
                    break;
                case 3:
                    iM3 = u7.a.m(parcel, i10);
                    break;
                case 4:
                    jN = u7.a.n(parcel, i10);
                    break;
                case 5:
                    jN2 = u7.a.n(parcel, i10);
                    break;
                case 6:
                    strE = u7.a.e(parcel, i10);
                    break;
                case 7:
                    strE2 = u7.a.e(parcel, i10);
                    break;
                case '\b':
                    iM4 = u7.a.m(parcel, i10);
                    break;
                case '\t':
                    iM5 = u7.a.m(parcel, i10);
                    break;
                default:
                    u7.a.p(parcel, i10);
                    break;
            }
        }
        u7.a.i(parcel, iQ);
        return new MethodInvocation(iM, iM2, iM3, jN, jN2, strE, strE2, iM4, iM5);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new MethodInvocation[i10];
    }
}
