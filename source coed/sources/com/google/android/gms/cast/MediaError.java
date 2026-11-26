package com.google.android.gms.cast;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import androidx.annotation.RecentlyNonNull;
import com.google.android.gms.common.internal.ReflectedParcelable;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import com.huawei.openalliance.ad.constant.av;
import i7.e0;
import o7.a;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class MediaError extends AbstractSafeParcelable implements ReflectedParcelable {

    @RecentlyNonNull
    public static final Parcelable.Creator<MediaError> CREATOR = new e0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f10390a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f10391b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Integer f10392c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f10393d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f10394e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final JSONObject f10395f;

    public MediaError(String str, long j, Integer num, String str2, JSONObject jSONObject) {
        this.f10390a = str;
        this.f10391b = j;
        this.f10392c = num;
        this.f10393d = str2;
        this.f10395f = jSONObject;
    }

    @RecentlyNonNull
    public static MediaError f(@RecentlyNonNull JSONObject jSONObject) {
        return new MediaError(jSONObject.optString("type", "ERROR"), jSONObject.optLong("requestId"), jSONObject.has("detailedErrorCode") ? Integer.valueOf(jSONObject.optInt("detailedErrorCode")) : null, a.a(jSONObject, "reason"), jSONObject.has(av.f13216t) ? jSONObject.optJSONObject(av.f13216t) : null);
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(@RecentlyNonNull Parcel parcel, int i10) {
        JSONObject jSONObject = this.f10395f;
        this.f10394e = jSONObject == null ? null : jSONObject.toString();
        int iA = h.A(parcel, 20293);
        h.w(parcel, 2, this.f10390a);
        h.C(parcel, 3, 8);
        parcel.writeLong(this.f10391b);
        Integer num = this.f10392c;
        if (num != null) {
            h.C(parcel, 4, 4);
            parcel.writeInt(num.intValue());
        }
        h.w(parcel, 5, this.f10393d);
        h.w(parcel, 6, this.f10394e);
        h.B(parcel, iA);
    }
}
