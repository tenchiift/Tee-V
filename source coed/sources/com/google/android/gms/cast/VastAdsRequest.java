package com.google.android.gms.cast;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import androidx.annotation.RecentlyNonNull;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import i7.t0;
import java.util.Arrays;
import o7.a;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class VastAdsRequest extends AbstractSafeParcelable {

    @RecentlyNonNull
    public static final Parcelable.Creator<VastAdsRequest> CREATOR = new t0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f10508a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f10509b;

    public VastAdsRequest(String str, String str2) {
        this.f10508a = str;
        this.f10509b = str2;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof VastAdsRequest)) {
            return false;
        }
        VastAdsRequest vastAdsRequest = (VastAdsRequest) obj;
        return a.d(this.f10508a, vastAdsRequest.f10508a) && a.d(this.f10509b, vastAdsRequest.f10509b);
    }

    @RecentlyNonNull
    public final JSONObject f() {
        JSONObject jSONObject = new JSONObject();
        try {
            String str = this.f10508a;
            if (str != null) {
                jSONObject.put("adTagUrl", str);
            }
            String str2 = this.f10509b;
            if (str2 != null) {
                jSONObject.put("adsResponse", str2);
            }
        } catch (JSONException unused) {
        }
        return jSONObject;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.f10508a, this.f10509b});
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(@RecentlyNonNull Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.w(parcel, 2, this.f10508a);
        h.w(parcel, 3, this.f10509b);
        h.B(parcel, iA);
    }
}
