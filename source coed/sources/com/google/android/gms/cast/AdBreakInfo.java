package com.google.android.gms.cast;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import androidx.annotation.RecentlyNonNull;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import i7.p;
import java.util.Arrays;
import java.util.regex.Pattern;
import o7.a;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class AdBreakInfo extends AbstractSafeParcelable {

    @RecentlyNonNull
    public static final Parcelable.Creator<AdBreakInfo> CREATOR = new p();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f10343a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f10344b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f10345c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f10346d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String[] f10347e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f10348f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f10349g;

    public AdBreakInfo(long j, @RecentlyNonNull String str, long j10, boolean z10, @RecentlyNonNull String[] strArr, boolean z11, boolean z12) {
        this.f10343a = j;
        this.f10344b = str;
        this.f10345c = j10;
        this.f10346d = z10;
        this.f10347e = strArr;
        this.f10348f = z11;
        this.f10349g = z12;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof AdBreakInfo)) {
            return false;
        }
        AdBreakInfo adBreakInfo = (AdBreakInfo) obj;
        return a.d(this.f10344b, adBreakInfo.f10344b) && this.f10343a == adBreakInfo.f10343a && this.f10345c == adBreakInfo.f10345c && this.f10346d == adBreakInfo.f10346d && Arrays.equals(this.f10347e, adBreakInfo.f10347e) && this.f10348f == adBreakInfo.f10348f && this.f10349g == adBreakInfo.f10349g;
    }

    @RecentlyNonNull
    public final JSONObject f() {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("id", this.f10344b);
            long j = this.f10343a;
            Pattern pattern = a.f29669a;
            jSONObject.put("position", j / 1000.0d);
            jSONObject.put("isWatched", this.f10346d);
            jSONObject.put("isEmbedded", this.f10348f);
            jSONObject.put(fv.f15045o, this.f10345c / 1000.0d);
            jSONObject.put("expanded", this.f10349g);
            String[] strArr = this.f10347e;
            if (strArr != null) {
                JSONArray jSONArray = new JSONArray();
                for (String str : strArr) {
                    jSONArray.put(str);
                }
                jSONObject.put("breakClipIds", jSONArray);
            }
        } catch (JSONException unused) {
        }
        return jSONObject;
    }

    public final int hashCode() {
        return this.f10344b.hashCode();
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(@RecentlyNonNull Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.C(parcel, 2, 8);
        parcel.writeLong(this.f10343a);
        h.w(parcel, 3, this.f10344b);
        h.C(parcel, 4, 8);
        parcel.writeLong(this.f10345c);
        h.C(parcel, 5, 4);
        parcel.writeInt(this.f10346d ? 1 : 0);
        String[] strArr = this.f10347e;
        if (strArr != null) {
            int iA2 = h.A(parcel, 6);
            parcel.writeStringArray(strArr);
            h.B(parcel, iA2);
        }
        h.C(parcel, 7, 4);
        parcel.writeInt(this.f10348f ? 1 : 0);
        h.C(parcel, 8, 4);
        parcel.writeInt(this.f10349g ? 1 : 0);
        h.B(parcel, iA);
    }
}
