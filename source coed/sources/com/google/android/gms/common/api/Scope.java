package com.google.android.gms.common.api;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.ReflectedParcelable;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import r7.k;
import t7.g;

/* JADX INFO: loaded from: classes.dex */
public final class Scope extends AbstractSafeParcelable implements ReflectedParcelable {
    public static final Parcelable.Creator<Scope> CREATOR = new k();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f10657a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f10658b;

    public Scope(int i10, String str) {
        g.d(str, "scopeUri must not be null or empty");
        this.f10657a = i10;
        this.f10658b = str;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof Scope)) {
            return false;
        }
        return this.f10658b.equals(((Scope) obj).f10658b);
    }

    public final int hashCode() {
        return this.f10658b.hashCode();
    }

    public final String toString() {
        return this.f10658b;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.C(parcel, 1, 4);
        parcel.writeInt(this.f10657a);
        h.w(parcel, 2, this.f10658b);
        h.B(parcel, iA);
    }
}
