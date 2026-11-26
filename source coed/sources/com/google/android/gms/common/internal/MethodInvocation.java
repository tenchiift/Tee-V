package com.google.android.gms.common.internal;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import t7.t;

/* JADX INFO: loaded from: classes.dex */
public class MethodInvocation extends AbstractSafeParcelable {
    public static final Parcelable.Creator<MethodInvocation> CREATOR = new t();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f10828a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f10829b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f10830c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f10831d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f10832e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f10833f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String f10834g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f10835h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f10836i;

    public MethodInvocation(int i10, int i11, int i12, long j, long j10, String str, String str2, int i13, int i14) {
        this.f10828a = i10;
        this.f10829b = i11;
        this.f10830c = i12;
        this.f10831d = j;
        this.f10832e = j10;
        this.f10833f = str;
        this.f10834g = str2;
        this.f10835h = i13;
        this.f10836i = i14;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.C(parcel, 1, 4);
        parcel.writeInt(this.f10828a);
        h.C(parcel, 2, 4);
        parcel.writeInt(this.f10829b);
        h.C(parcel, 3, 4);
        parcel.writeInt(this.f10830c);
        h.C(parcel, 4, 8);
        parcel.writeLong(this.f10831d);
        h.C(parcel, 5, 8);
        parcel.writeLong(this.f10832e);
        h.w(parcel, 6, this.f10833f);
        h.w(parcel, 7, this.f10834g);
        h.C(parcel, 8, 4);
        parcel.writeInt(this.f10835h);
        h.C(parcel, 9, 4);
        parcel.writeInt(this.f10836i);
        h.B(parcel, iA);
    }
}
