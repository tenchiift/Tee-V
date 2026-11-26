package com.google.android.gms.cast;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.Log;
import androidx.annotation.RecentlyNonNull;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import com.huawei.openalliance.ad.constant.av;
import com.huawei.openalliance.ad.constant.w;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import i7.f;
import java.util.Arrays;
import java.util.Locale;
import java.util.regex.Pattern;
import o7.a;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class AdBreakClipInfo extends AbstractSafeParcelable {

    @RecentlyNonNull
    public static final Parcelable.Creator<AdBreakClipInfo> CREATOR = new f();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f10331a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f10332b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f10333c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f10334d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f10335e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f10336f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String f10337g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f10338h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f10339i;
    public final long j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f10340k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final VastAdsRequest f10341l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final JSONObject f10342m;

    public AdBreakClipInfo(String str, String str2, long j, String str3, String str4, String str5, String str6, String str7, String str8, long j10, String str9, VastAdsRequest vastAdsRequest) {
        this.f10331a = str;
        this.f10332b = str2;
        this.f10333c = j;
        this.f10334d = str3;
        this.f10335e = str4;
        this.f10336f = str5;
        this.f10337g = str6;
        this.f10338h = str7;
        this.f10339i = str8;
        this.j = j10;
        this.f10340k = str9;
        this.f10341l = vastAdsRequest;
        if (TextUtils.isEmpty(str6)) {
            this.f10342m = new JSONObject();
            return;
        }
        try {
            this.f10342m = new JSONObject(str6);
        } catch (JSONException e10) {
            Locale locale = Locale.ROOT;
            Log.w("AdBreakClipInfo", "Error creating AdBreakClipInfo: " + e10.getMessage());
            this.f10337g = null;
            this.f10342m = new JSONObject();
        }
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof AdBreakClipInfo)) {
            return false;
        }
        AdBreakClipInfo adBreakClipInfo = (AdBreakClipInfo) obj;
        return a.d(this.f10331a, adBreakClipInfo.f10331a) && a.d(this.f10332b, adBreakClipInfo.f10332b) && this.f10333c == adBreakClipInfo.f10333c && a.d(this.f10334d, adBreakClipInfo.f10334d) && a.d(this.f10335e, adBreakClipInfo.f10335e) && a.d(this.f10336f, adBreakClipInfo.f10336f) && a.d(this.f10337g, adBreakClipInfo.f10337g) && a.d(this.f10338h, adBreakClipInfo.f10338h) && a.d(this.f10339i, adBreakClipInfo.f10339i) && this.j == adBreakClipInfo.j && a.d(this.f10340k, adBreakClipInfo.f10340k) && a.d(this.f10341l, adBreakClipInfo.f10341l);
    }

    @RecentlyNonNull
    public final JSONObject f() {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("id", this.f10331a);
            long j = this.f10333c;
            Pattern pattern = a.f29669a;
            jSONObject.put(fv.f15045o, j / 1000.0d);
            long j10 = this.j;
            if (j10 != -1) {
                jSONObject.put("whenSkippable", j10 / 1000.0d);
            }
            String str = this.f10338h;
            if (str != null) {
                jSONObject.put("contentId", str);
            }
            String str2 = this.f10335e;
            if (str2 != null) {
                jSONObject.put("contentType", str2);
            }
            String str3 = this.f10332b;
            if (str3 != null) {
                jSONObject.put(w.ck, str3);
            }
            String str4 = this.f10334d;
            if (str4 != null) {
                jSONObject.put("contentUrl", str4);
            }
            String str5 = this.f10336f;
            if (str5 != null) {
                jSONObject.put("clickThroughUrl", str5);
            }
            JSONObject jSONObject2 = this.f10342m;
            if (jSONObject2 != null) {
                jSONObject.put(av.f13216t, jSONObject2);
            }
            String str6 = this.f10339i;
            if (str6 != null) {
                jSONObject.put("posterUrl", str6);
            }
            String str7 = this.f10340k;
            if (str7 != null) {
                jSONObject.put("hlsSegmentFormat", str7);
            }
            VastAdsRequest vastAdsRequest = this.f10341l;
            if (vastAdsRequest != null) {
                jSONObject.put("vastAdsRequest", vastAdsRequest.f());
            }
        } catch (JSONException unused) {
        }
        return jSONObject;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.f10331a, this.f10332b, Long.valueOf(this.f10333c), this.f10334d, this.f10335e, this.f10336f, this.f10337g, this.f10338h, this.f10339i, Long.valueOf(this.j), this.f10340k, this.f10341l});
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(@RecentlyNonNull Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.w(parcel, 2, this.f10331a);
        h.w(parcel, 3, this.f10332b);
        h.C(parcel, 4, 8);
        parcel.writeLong(this.f10333c);
        h.w(parcel, 5, this.f10334d);
        h.w(parcel, 6, this.f10335e);
        h.w(parcel, 7, this.f10336f);
        h.w(parcel, 8, this.f10337g);
        h.w(parcel, 9, this.f10338h);
        h.w(parcel, 10, this.f10339i);
        h.C(parcel, 11, 8);
        parcel.writeLong(this.j);
        h.w(parcel, 12, this.f10340k);
        h.v(parcel, 13, this.f10341l, i10);
        h.B(parcel, iA);
    }
}
