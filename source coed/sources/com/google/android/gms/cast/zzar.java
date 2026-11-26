package com.google.android.gms.cast;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import i7.l;
import java.util.Arrays;
import o7.a;

/* JADX INFO: loaded from: classes.dex */
public final class zzar extends AbstractSafeParcelable {
    public static final Parcelable.Creator<zzar> CREATOR = new l();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final zzap f10641a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final zzap f10642b;

    public zzar(zzap zzapVar, zzap zzapVar2) {
        this.f10641a = zzapVar;
        this.f10642b = zzapVar2;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof zzar)) {
            return false;
        }
        zzar zzarVar = (zzar) obj;
        return a.d(this.f10641a, zzarVar.f10641a) && a.d(this.f10642b, zzarVar.f10642b);
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.f10641a, this.f10642b});
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.v(parcel, 2, this.f10641a, i10);
        h.v(parcel, 3, this.f10642b, i10);
        h.B(parcel, iA);
    }
}
