package com.google.android.gms.cast;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import androidx.annotation.RecentlyNonNull;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import i7.d0;
import java.util.Arrays;
import java.util.Locale;
import java.util.regex.Pattern;
import o7.a;

/* JADX INFO: loaded from: classes.dex */
public class LaunchOptions extends AbstractSafeParcelable {

    @RecentlyNonNull
    public static final Parcelable.Creator<LaunchOptions> CREATOR = new d0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f10386a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f10387b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f10388c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final CredentialsData f10389d;

    public LaunchOptions() {
        Locale locale = Locale.getDefault();
        Pattern pattern = a.f29669a;
        StringBuilder sb2 = new StringBuilder(20);
        sb2.append(locale.getLanguage());
        String country = locale.getCountry();
        if (!TextUtils.isEmpty(country)) {
            sb2.append('-');
            sb2.append(country);
        }
        String variant = locale.getVariant();
        if (!TextUtils.isEmpty(variant)) {
            sb2.append('-');
            sb2.append(variant);
        }
        this(false, sb2.toString(), false, null);
    }

    public LaunchOptions(boolean z10, String str, boolean z11, CredentialsData credentialsData) {
        this.f10386a = z10;
        this.f10387b = str;
        this.f10388c = z11;
        this.f10389d = credentialsData;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof LaunchOptions)) {
            return false;
        }
        LaunchOptions launchOptions = (LaunchOptions) obj;
        return this.f10386a == launchOptions.f10386a && a.d(this.f10387b, launchOptions.f10387b) && this.f10388c == launchOptions.f10388c && a.d(this.f10389d, launchOptions.f10389d);
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{Boolean.valueOf(this.f10386a), this.f10387b, Boolean.valueOf(this.f10388c), this.f10389d});
    }

    @RecentlyNonNull
    public final String toString() {
        return "LaunchOptions(relaunchIfRunning=" + this.f10386a + ", language=" + this.f10387b + ", androidReceiverCompatible: " + this.f10388c + ")";
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(@RecentlyNonNull Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.C(parcel, 2, 4);
        parcel.writeInt(this.f10386a ? 1 : 0);
        h.w(parcel, 3, this.f10387b);
        h.C(parcel, 4, 4);
        parcel.writeInt(this.f10388c ? 1 : 0);
        h.v(parcel, 5, this.f10389d, i10);
        h.B(parcel, iA);
    }
}
