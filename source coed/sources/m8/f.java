package m8;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.signin.internal.zag;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class f implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        ArrayList<String> arrayListF = null;
        String strE = null;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            char c10 = (char) i10;
            if (c10 == 1) {
                arrayListF = u7.a.f(parcel, i10);
            } else if (c10 != 2) {
                u7.a.p(parcel, i10);
            } else {
                strE = u7.a.e(parcel, i10);
            }
        }
        u7.a.i(parcel, iQ);
        return new zag(strE, arrayListF);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new zag[i10];
    }
}
