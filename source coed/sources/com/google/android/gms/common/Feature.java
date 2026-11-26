package com.google.android.gms.common;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import java.util.Arrays;
import q7.m;
import t7.f;

/* JADX INFO: loaded from: classes.dex */
public class Feature extends AbstractSafeParcelable {
    public static final Parcelable.Creator<Feature> CREATOR = new m();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f10648a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    @Deprecated
    public final int f10649b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f10650c;

    public Feature(int i10, long j, String str) {
        this.f10648a = str;
        this.f10649b = i10;
        this.f10650c = j;
    }

    public Feature(String str) {
        this.f10648a = str;
        this.f10650c = 1L;
        this.f10649b = -1;
    }

    public final boolean equals(Object obj) {
        if (obj instanceof Feature) {
            Feature feature = (Feature) obj;
            String str = feature.f10648a;
            String str2 = this.f10648a;
            if (((str2 != null && str2.equals(str)) || (str2 == null && str == null)) && f() == feature.f()) {
                return true;
            }
        }
        return false;
    }

    public final long f() {
        long j = this.f10650c;
        return j == -1 ? this.f10649b : j;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.f10648a, Long.valueOf(f())});
    }

    public final String toString() {
        f.a aVar = new f.a(this);
        aVar.a(this.f10648a, "name");
        aVar.a(Long.valueOf(f()), "version");
        return aVar.toString();
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.w(parcel, 1, this.f10648a);
        h.C(parcel, 2, 4);
        parcel.writeInt(this.f10649b);
        long jF = f();
        h.C(parcel, 3, 8);
        parcel.writeLong(jF);
        h.B(parcel, iA);
    }
}
