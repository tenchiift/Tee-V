package com.google.android.gms.common.internal;

import android.accounts.Account;
import android.os.Binder;
import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.RemoteException;
import android.util.Log;
import com.google.android.gms.common.Feature;
import com.google.android.gms.common.api.Scope;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import q7.d;
import t7.m0;

/* JADX INFO: loaded from: classes.dex */
public class GetServiceRequest extends AbstractSafeParcelable {
    public static final Parcelable.Creator<GetServiceRequest> CREATOR = new m0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f10815a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f10816b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f10817c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public String f10818d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public IBinder f10819e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Scope[] f10820f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public Bundle f10821g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Account f10822h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Feature[] f10823i;
    public Feature[] j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f10824k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f10825l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f10826m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f10827n;

    public GetServiceRequest(int i10, int i11, int i12, String str, IBinder iBinder, Scope[] scopeArr, Bundle bundle, Account account, Feature[] featureArr, Feature[] featureArr2, boolean z10, int i13, boolean z11, String str2) {
        this.f10815a = i10;
        this.f10816b = i11;
        this.f10817c = i12;
        if (aw.gJ.equals(str)) {
            this.f10818d = aw.gJ;
        } else {
            this.f10818d = str;
        }
        if (i10 < 2) {
            Account accountA0 = null;
            if (iBinder != null) {
                int i14 = b.a.f10845a;
                IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.google.android.gms.common.internal.IAccountAccessor");
                b cVar = iInterfaceQueryLocalInterface instanceof b ? (b) iInterfaceQueryLocalInterface : new c(iBinder, "com.google.android.gms.common.internal.IAccountAccessor");
                int i15 = a.f10844b;
                long jClearCallingIdentity = Binder.clearCallingIdentity();
                try {
                    try {
                        accountA0 = cVar.a0();
                    } catch (RemoteException unused) {
                        Log.w("AccountAccessor", "Remote account accessor probably died");
                    }
                    Binder.restoreCallingIdentity(jClearCallingIdentity);
                } catch (Throwable th2) {
                    Binder.restoreCallingIdentity(jClearCallingIdentity);
                    throw th2;
                }
            }
            this.f10822h = accountA0;
        } else {
            this.f10819e = iBinder;
            this.f10822h = account;
        }
        this.f10820f = scopeArr;
        this.f10821g = bundle;
        this.f10823i = featureArr;
        this.j = featureArr2;
        this.f10824k = z10;
        this.f10825l = i13;
        this.f10826m = z11;
        this.f10827n = str2;
    }

    public GetServiceRequest(int i10, String str) {
        this.f10815a = 6;
        this.f10817c = d.f31440a;
        this.f10816b = i10;
        this.f10824k = true;
        this.f10827n = str;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        m0.a(this, parcel, i10);
    }
}
