package com.google.android.gms.cast;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import androidx.annotation.RecentlyNonNull;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import i7.j;
import java.util.Arrays;
import t7.f;

/* JADX INFO: loaded from: classes.dex */
public class CredentialsData extends AbstractSafeParcelable {

    @RecentlyNonNull
    public static final Parcelable.Creator<CredentialsData> CREATOR = new j();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f10384a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f10385b;

    public CredentialsData(String str, String str2) {
        this.f10384a = str;
        this.f10385b = str2;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof CredentialsData)) {
            return false;
        }
        CredentialsData credentialsData = (CredentialsData) obj;
        return f.a(this.f10384a, credentialsData.f10384a) && f.a(this.f10385b, credentialsData.f10385b);
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.f10384a, this.f10385b});
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(@RecentlyNonNull Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.w(parcel, 1, this.f10384a);
        h.w(parcel, 2, this.f10385b);
        h.B(parcel, iA);
    }
}
