package com.google.android.gms.common.internal;

import a1.h;
import android.accounts.Account;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.auth.api.signin.GoogleSignInAccount;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import t7.u;

/* JADX INFO: loaded from: classes.dex */
public final class zat extends AbstractSafeParcelable {
    public static final Parcelable.Creator<zat> CREATOR = new u();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f10846a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Account f10847b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f10848c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final GoogleSignInAccount f10849d;

    public zat(int i10, Account account, int i11, GoogleSignInAccount googleSignInAccount) {
        this.f10846a = i10;
        this.f10847b = account;
        this.f10848c = i11;
        this.f10849d = googleSignInAccount;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.C(parcel, 1, 4);
        parcel.writeInt(this.f10846a);
        h.v(parcel, 2, this.f10847b, i10);
        h.C(parcel, 3, 4);
        parcel.writeInt(this.f10848c);
        h.v(parcel, 4, this.f10849d, i10);
        h.B(parcel, iA);
    }
}
