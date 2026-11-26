package com.google.android.gms.cast.framework.media;

import a1.h;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.RemoteException;
import androidx.annotation.RecentlyNonNull;
import androidx.annotation.RecentlyNullable;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import k7.a;
import k7.f;
import k7.n0;
import k7.t;
import o7.b;

/* JADX INFO: loaded from: classes.dex */
public class CastMediaOptions extends AbstractSafeParcelable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f10540a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f10541b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final n0 f10542c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final NotificationOptions f10543d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f10544e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f10545f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final b f10539g = new b("CastMediaOptions");

    @RecentlyNonNull
    public static final Parcelable.Creator<CastMediaOptions> CREATOR = new f();

    public CastMediaOptions(String str, String str2, IBinder iBinder, NotificationOptions notificationOptions, boolean z10, boolean z11) {
        n0 tVar;
        this.f10540a = str;
        this.f10541b = str2;
        if (iBinder == null) {
            tVar = null;
        } else {
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.google.android.gms.cast.framework.media.IImagePicker");
            tVar = iInterfaceQueryLocalInterface instanceof n0 ? (n0) iInterfaceQueryLocalInterface : new t(iBinder, "com.google.android.gms.cast.framework.media.IImagePicker");
        }
        this.f10542c = tVar;
        this.f10543d = notificationOptions;
        this.f10544e = z10;
        this.f10545f = z11;
    }

    @RecentlyNullable
    public final a f() {
        n0 n0Var = this.f10542c;
        if (n0Var == null) {
            return null;
        }
        try {
            return (a) z7.b.t1(n0Var.g());
        } catch (RemoteException unused) {
            f10539g.b("Unable to call %s on %s.", "getWrappedClientObject", n0.class.getSimpleName());
            return null;
        }
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(@RecentlyNonNull Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.w(parcel, 2, this.f10540a);
        h.w(parcel, 3, this.f10541b);
        n0 n0Var = this.f10542c;
        h.s(parcel, 4, n0Var == null ? null : n0Var.asBinder());
        h.v(parcel, 5, this.f10543d, i10);
        h.C(parcel, 6, 4);
        parcel.writeInt(this.f10544e ? 1 : 0);
        h.C(parcel, 7, 4);
        parcel.writeInt(this.f10545f ? 1 : 0);
        h.B(parcel, iA);
    }
}
