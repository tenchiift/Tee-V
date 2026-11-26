package com.google.android.gms.signin.internal;

import android.content.Intent;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import m8.b;
import r7.h;

/* JADX INFO: loaded from: classes.dex */
public final class zaa extends AbstractSafeParcelable implements h {
    public static final Parcelable.Creator<zaa> CREATOR = new b();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f11259a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f11260b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Intent f11261c;

    public zaa() {
        this(2, 0, null);
    }

    public zaa(int i10, int i11, Intent intent) {
        this.f11259a = i10;
        this.f11260b = i11;
        this.f11261c = intent;
    }

    @Override // r7.h
    public final Status getStatus() {
        return this.f11260b == 0 ? Status.f10659f : Status.f10661h;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        int iA = a1.h.A(parcel, 20293);
        a1.h.C(parcel, 1, 4);
        parcel.writeInt(this.f11259a);
        a1.h.C(parcel, 2, 4);
        parcel.writeInt(this.f11260b);
        a1.h.v(parcel, 3, this.f11261c, i10);
        a1.h.B(parcel, iA);
    }
}
