package com.google.android.gms.common.internal;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import java.util.List;
import javax.annotation.Nullable;
import t7.j;

/* JADX INFO: loaded from: classes.dex */
public class TelemetryData extends AbstractSafeParcelable {
    public static final Parcelable.Creator<TelemetryData> CREATOR = new j();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f10842a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    @Nullable
    public List<MethodInvocation> f10843b;

    public TelemetryData(int i10, @Nullable List<MethodInvocation> list) {
        this.f10842a = i10;
        this.f10843b = list;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.C(parcel, 1, 4);
        parcel.writeInt(this.f10842a);
        h.z(parcel, 2, this.f10843b);
        h.B(parcel, iA);
    }
}
