package i7;

import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.cast.MediaMetadata;
import com.google.android.gms.common.images.WebImage;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class k0 implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        ArrayList arrayListH = null;
        Bundle bundleA = null;
        int iM = 0;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            char c10 = (char) i10;
            if (c10 == 2) {
                arrayListH = u7.a.h(parcel, i10, WebImage.CREATOR);
            } else if (c10 == 3) {
                bundleA = u7.a.a(parcel, i10);
            } else if (c10 != 4) {
                u7.a.p(parcel, i10);
            } else {
                iM = u7.a.m(parcel, i10);
            }
        }
        u7.a.i(parcel, iQ);
        return new MediaMetadata(arrayListH, bundleA, iM);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new MediaMetadata[i10];
    }
}
