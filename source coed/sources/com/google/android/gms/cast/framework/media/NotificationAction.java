package com.google.android.gms.cast.framework.media;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import androidx.annotation.RecentlyNonNull;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import k7.b1;

/* JADX INFO: loaded from: classes.dex */
public class NotificationAction extends AbstractSafeParcelable {

    @RecentlyNonNull
    public static final Parcelable.Creator<NotificationAction> CREATOR = new b1();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f10566a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f10567b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f10568c;

    public NotificationAction(String str, int i10, String str2) {
        this.f10566a = str;
        this.f10567b = i10;
        this.f10568c = str2;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(@RecentlyNonNull Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.w(parcel, 2, this.f10566a);
        h.C(parcel, 3, 4);
        parcel.writeInt(this.f10567b);
        h.w(parcel, 4, this.f10568c);
        h.B(parcel, iA);
    }
}
