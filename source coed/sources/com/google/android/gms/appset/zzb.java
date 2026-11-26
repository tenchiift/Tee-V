package com.google.android.gms.appset;

import android.os.Parcel;
import android.os.Parcelable;
import u7.a;

/* JADX INFO: loaded from: classes.dex */
public final class zzb implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = a.q(parcel);
        String strE = null;
        String strE2 = null;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            char c10 = (char) i10;
            if (c10 == 1) {
                strE = a.e(parcel, i10);
            } else if (c10 != 2) {
                a.p(parcel, i10);
            } else {
                strE2 = a.e(parcel, i10);
            }
        }
        a.i(parcel, iQ);
        return new zza(strE, strE2);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new zza[i10];
    }
}
