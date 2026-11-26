package com.google.android.gms.cast.internal;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.cast.ApplicationMetadata;
import com.google.android.gms.cast.zzar;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import java.util.Arrays;
import o7.a;
import o7.i0;

/* JADX INFO: loaded from: classes.dex */
public final class zzy extends AbstractSafeParcelable {
    public static final Parcelable.Creator<zzy> CREATOR = new i0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final double f10631a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f10632b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f10633c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ApplicationMetadata f10634d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f10635e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final zzar f10636f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final double f10637g;

    public zzy() {
        this(Double.NaN, false, -1, null, -1, null, Double.NaN);
    }

    public zzy(double d10, boolean z10, int i10, ApplicationMetadata applicationMetadata, int i11, zzar zzarVar, double d11) {
        this.f10631a = d10;
        this.f10632b = z10;
        this.f10633c = i10;
        this.f10634d = applicationMetadata;
        this.f10635e = i11;
        this.f10636f = zzarVar;
        this.f10637g = d11;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof zzy)) {
            return false;
        }
        zzy zzyVar = (zzy) obj;
        if (this.f10631a == zzyVar.f10631a && this.f10632b == zzyVar.f10632b && this.f10633c == zzyVar.f10633c && a.d(this.f10634d, zzyVar.f10634d) && this.f10635e == zzyVar.f10635e) {
            zzar zzarVar = this.f10636f;
            if (a.d(zzarVar, zzarVar) && this.f10637g == zzyVar.f10637g) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{Double.valueOf(this.f10631a), Boolean.valueOf(this.f10632b), Integer.valueOf(this.f10633c), this.f10634d, Integer.valueOf(this.f10635e), this.f10636f, Double.valueOf(this.f10637g)});
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.C(parcel, 2, 8);
        parcel.writeDouble(this.f10631a);
        h.C(parcel, 3, 4);
        parcel.writeInt(this.f10632b ? 1 : 0);
        h.C(parcel, 4, 4);
        parcel.writeInt(this.f10633c);
        h.v(parcel, 5, this.f10634d, i10);
        h.C(parcel, 6, 4);
        parcel.writeInt(this.f10635e);
        h.v(parcel, 7, this.f10636f, i10);
        h.C(parcel, 8, 8);
        parcel.writeDouble(this.f10637g);
        h.B(parcel, iA);
    }
}
