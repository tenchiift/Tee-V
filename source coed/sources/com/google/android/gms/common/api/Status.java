package com.google.android.gms.common.api;

import android.app.PendingIntent;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.ConnectionResult;
import com.google.android.gms.common.internal.ReflectedParcelable;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import java.util.Arrays;
import r7.h;
import r7.l;
import t7.f;

/* JADX INFO: loaded from: classes.dex */
public final class Status extends AbstractSafeParcelable implements h, ReflectedParcelable {
    public static final Parcelable.Creator<Status> CREATOR;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final Status f10659f = new Status(0, null);

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final Status f10660g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final Status f10661h;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f10662a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f10663b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f10664c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final PendingIntent f10665d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ConnectionResult f10666e;

    static {
        new Status(14, null);
        new Status(8, null);
        f10660g = new Status(15, null);
        f10661h = new Status(16, null);
        new Status(17, null);
        new Status(18, null);
        CREATOR = new l();
    }

    public Status(int i10, int i11, String str, PendingIntent pendingIntent, ConnectionResult connectionResult) {
        this.f10662a = i10;
        this.f10663b = i11;
        this.f10664c = str;
        this.f10665d = pendingIntent;
        this.f10666e = connectionResult;
    }

    public Status(int i10, String str) {
        this(1, i10, str, null, null);
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof Status)) {
            return false;
        }
        Status status = (Status) obj;
        return this.f10662a == status.f10662a && this.f10663b == status.f10663b && f.a(this.f10664c, status.f10664c) && f.a(this.f10665d, status.f10665d) && f.a(this.f10666e, status.f10666e);
    }

    @Override // r7.h
    public final Status getStatus() {
        return this;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{Integer.valueOf(this.f10662a), Integer.valueOf(this.f10663b), this.f10664c, this.f10665d, this.f10666e});
    }

    public final String toString() {
        f.a aVar = new f.a(this);
        String strN = this.f10664c;
        if (strN == null) {
            strN = cd.f.n(this.f10663b);
        }
        aVar.a(strN, "statusCode");
        aVar.a(this.f10665d, "resolution");
        return aVar.toString();
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        int iA = a1.h.A(parcel, 20293);
        a1.h.C(parcel, 1, 4);
        parcel.writeInt(this.f10663b);
        a1.h.w(parcel, 2, this.f10664c);
        a1.h.v(parcel, 3, this.f10665d, i10);
        a1.h.v(parcel, 4, this.f10666e, i10);
        a1.h.C(parcel, 1000, 4);
        parcel.writeInt(this.f10662a);
        a1.h.B(parcel, iA);
    }
}
