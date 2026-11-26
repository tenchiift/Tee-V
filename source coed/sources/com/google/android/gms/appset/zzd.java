package com.google.android.gms.appset;

import android.os.Parcel;
import android.os.Parcelable;
import u7.a;

/* JADX INFO: loaded from: classes.dex */
public final class zzd implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = a.q(parcel);
        String strE = null;
        int iM = 0;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            char c10 = (char) i10;
            if (c10 == 1) {
                strE = a.e(parcel, i10);
            } else if (c10 != 2) {
                a.p(parcel, i10);
            } else {
                iM = a.m(parcel, i10);
            }
        }
        a.i(parcel, iQ);
        return new zzc(strE, iM);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new zzc[i10];
    }
}
