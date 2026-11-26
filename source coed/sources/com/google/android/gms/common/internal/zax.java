package com.google.android.gms.common.internal;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.api.Scope;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import t7.w;

/* JADX INFO: loaded from: classes.dex */
public final class zax extends AbstractSafeParcelable {
    public static final Parcelable.Creator<zax> CREATOR = new w();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f10855a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f10856b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f10857c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    @Deprecated
    public final Scope[] f10858d;

    public zax(int i10, int i11, int i12, Scope[] scopeArr) {
        this.f10855a = i10;
        this.f10856b = i11;
        this.f10857c = i12;
        this.f10858d = scopeArr;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.C(parcel, 1, 4);
        parcel.writeInt(this.f10855a);
        h.C(parcel, 2, 4);
        parcel.writeInt(this.f10856b);
        h.C(parcel, 3, 4);
        parcel.writeInt(this.f10857c);
        h.y(parcel, 4, this.f10858d, i10);
        h.B(parcel, iA);
    }
}
