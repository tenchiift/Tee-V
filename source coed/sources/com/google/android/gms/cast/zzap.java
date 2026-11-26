package com.google.android.gms.cast;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import i7.k;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class zzap extends AbstractSafeParcelable {
    public static final Parcelable.Creator<zzap> CREATOR = new k();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final float f10638a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final float f10639b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final float f10640c;

    public zzap(float f10, float f11, float f12) {
        this.f10638a = f10;
        this.f10639b = f11;
        this.f10640c = f12;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof zzap)) {
            return false;
        }
        zzap zzapVar = (zzap) obj;
        return this.f10638a == zzapVar.f10638a && this.f10639b == zzapVar.f10639b && this.f10640c == zzapVar.f10640c;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{Float.valueOf(this.f10638a), Float.valueOf(this.f10639b), Float.valueOf(this.f10640c)});
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.C(parcel, 2, 4);
        parcel.writeFloat(this.f10638a);
        h.C(parcel, 3, 4);
        parcel.writeFloat(this.f10639b);
        h.C(parcel, 4, 4);
        parcel.writeFloat(this.f10640c);
        h.B(parcel, iA);
    }
}
