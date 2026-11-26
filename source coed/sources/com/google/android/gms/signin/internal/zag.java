package com.google.android.gms.signin.internal;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import java.util.ArrayList;
import java.util.List;
import m8.f;
import r7.h;

/* JADX INFO: loaded from: classes.dex */
public final class zag extends AbstractSafeParcelable implements h {
    public static final Parcelable.Creator<zag> CREATOR = new f();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List<String> f11262a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f11263b;

    public zag(String str, ArrayList arrayList) {
        this.f11262a = arrayList;
        this.f11263b = str;
    }

    @Override // r7.h
    public final Status getStatus() {
        return this.f11263b != null ? Status.f10659f : Status.f10661h;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        int iA = a1.h.A(parcel, 20293);
        a1.h.x(parcel, 1, this.f11262a);
        a1.h.w(parcel, 2, this.f11263b);
        a1.h.B(parcel, iA);
    }
}
