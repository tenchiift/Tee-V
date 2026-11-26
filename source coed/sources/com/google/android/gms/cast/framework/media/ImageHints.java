package com.google.android.gms.cast.framework.media;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import androidx.annotation.RecentlyNonNull;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import k7.q0;

/* JADX INFO: loaded from: classes.dex */
public class ImageHints extends AbstractSafeParcelable {

    @RecentlyNonNull
    public static final Parcelable.Creator<ImageHints> CREATOR = new q0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f10546a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f10547b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f10548c;

    public ImageHints(int i10, int i11, int i12) {
        this.f10546a = i10;
        this.f10547b = i11;
        this.f10548c = i12;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(@RecentlyNonNull Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.C(parcel, 2, 4);
        parcel.writeInt(this.f10546a);
        h.C(parcel, 3, 4);
        parcel.writeInt(this.f10547b);
        h.C(parcel, 4, 4);
        parcel.writeInt(this.f10548c);
        h.B(parcel, iA);
    }
}
