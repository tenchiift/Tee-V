package com.google.android.gms.signin.internal;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import com.google.android.gms.common.internal.zat;
import m8.g;

/* JADX INFO: loaded from: classes.dex */
public final class zai extends AbstractSafeParcelable {
    public static final Parcelable.Creator<zai> CREATOR = new g();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f11264a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final zat f11265b;

    public zai(int i10, zat zatVar) {
        this.f11264a = i10;
        this.f11265b = zatVar;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.C(parcel, 1, 4);
        parcel.writeInt(this.f11264a);
        h.v(parcel, 2, this.f11265b, i10);
        h.B(parcel, iA);
    }
}
