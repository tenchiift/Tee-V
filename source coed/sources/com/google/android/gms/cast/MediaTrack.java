package com.google.android.gms.cast;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import androidx.annotation.RecentlyNonNull;
import com.google.android.gms.common.internal.ReflectedParcelable;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import com.huawei.openalliance.ad.constant.av;
import i7.p0;
import java.util.Arrays;
import java.util.Collection;
import java.util.List;
import o7.a;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import x7.b;

/* JADX INFO: loaded from: classes.dex */
public final class MediaTrack extends AbstractSafeParcelable implements ReflectedParcelable {

    @RecentlyNonNull
    public static final Parcelable.Creator<MediaTrack> CREATOR = new p0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f10484a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f10485b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f10486c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f10487d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f10488e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f10489f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f10490g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final List<String> f10491h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public String f10492i;
    public final JSONObject j;

    public MediaTrack(long j, int i10, String str, String str2, String str3, String str4, int i11, List<String> list, JSONObject jSONObject) {
        this.f10484a = j;
        this.f10485b = i10;
        this.f10486c = str;
        this.f10487d = str2;
        this.f10488e = str3;
        this.f10489f = str4;
        this.f10490g = i11;
        this.f10491h = list;
        this.j = jSONObject;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof MediaTrack)) {
            return false;
        }
        MediaTrack mediaTrack = (MediaTrack) obj;
        JSONObject jSONObject = this.j;
        boolean z10 = jSONObject == null;
        JSONObject jSONObject2 = mediaTrack.j;
        if (z10 != (jSONObject2 == null)) {
            return false;
        }
        return (jSONObject == null || jSONObject2 == null || b.a(jSONObject, jSONObject2)) && this.f10484a == mediaTrack.f10484a && this.f10485b == mediaTrack.f10485b && a.d(this.f10486c, mediaTrack.f10486c) && a.d(this.f10487d, mediaTrack.f10487d) && a.d(this.f10488e, mediaTrack.f10488e) && a.d(this.f10489f, mediaTrack.f10489f) && this.f10490g == mediaTrack.f10490g && a.d(this.f10491h, mediaTrack.f10491h);
    }

    @RecentlyNonNull
    public final JSONObject f() {
        String str = this.f10489f;
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("trackId", this.f10484a);
            int i10 = this.f10485b;
            if (i10 == 1) {
                jSONObject.put("type", com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15248a);
            } else if (i10 == 2) {
                jSONObject.put("type", "AUDIO");
            } else if (i10 == 3) {
                jSONObject.put("type", "VIDEO");
            }
            String str2 = this.f10486c;
            if (str2 != null) {
                jSONObject.put("trackContentId", str2);
            }
            String str3 = this.f10487d;
            if (str3 != null) {
                jSONObject.put("trackContentType", str3);
            }
            String str4 = this.f10488e;
            if (str4 != null) {
                jSONObject.put("name", str4);
            }
            if (!TextUtils.isEmpty(str)) {
                jSONObject.put("language", str);
            }
            int i11 = this.f10490g;
            if (i11 == 1) {
                jSONObject.put("subtype", "SUBTITLES");
            } else if (i11 == 2) {
                jSONObject.put("subtype", "CAPTIONS");
            } else if (i11 == 3) {
                jSONObject.put("subtype", "DESCRIPTIONS");
            } else if (i11 == 4) {
                jSONObject.put("subtype", "CHAPTERS");
            } else if (i11 == 5) {
                jSONObject.put("subtype", "METADATA");
            }
            List<String> list = this.f10491h;
            if (list != null) {
                jSONObject.put("roles", new JSONArray((Collection) list));
            }
            JSONObject jSONObject2 = this.j;
            if (jSONObject2 != null) {
                jSONObject.put(av.f13216t, jSONObject2);
            }
        } catch (JSONException unused) {
        }
        return jSONObject;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{Long.valueOf(this.f10484a), Integer.valueOf(this.f10485b), this.f10486c, this.f10487d, this.f10488e, this.f10489f, Integer.valueOf(this.f10490g), this.f10491h, String.valueOf(this.j)});
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(@RecentlyNonNull Parcel parcel, int i10) {
        JSONObject jSONObject = this.j;
        this.f10492i = jSONObject == null ? null : jSONObject.toString();
        int iA = h.A(parcel, 20293);
        h.C(parcel, 2, 8);
        parcel.writeLong(this.f10484a);
        h.C(parcel, 3, 4);
        parcel.writeInt(this.f10485b);
        h.w(parcel, 4, this.f10486c);
        h.w(parcel, 5, this.f10487d);
        h.w(parcel, 6, this.f10488e);
        h.w(parcel, 7, this.f10489f);
        h.C(parcel, 8, 4);
        parcel.writeInt(this.f10490g);
        h.x(parcel, 9, this.f10491h);
        h.w(parcel, 10, this.f10492i);
        h.B(parcel, iA);
    }
}
