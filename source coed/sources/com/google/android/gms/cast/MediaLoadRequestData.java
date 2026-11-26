package com.google.android.gms.cast;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import androidx.annotation.RecentlyNonNull;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import i7.h0;
import java.util.Arrays;
import org.json.JSONObject;
import t7.f;
import t7.g;
import x7.b;

/* JADX INFO: loaded from: classes.dex */
public class MediaLoadRequestData extends AbstractSafeParcelable {

    @RecentlyNonNull
    public static final Parcelable.Creator<MediaLoadRequestData> CREATOR;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final MediaInfo f10421a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final MediaQueueData f10422b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Boolean f10423c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f10424d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final double f10425e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final long[] f10426f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public String f10427g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final JSONObject f10428h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f10429i;
    public final String j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f10430k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f10431l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final long f10432m;

    static {
        g.d("MediaLoadRequestData", "The log tag cannot be null or empty.");
        CREATOR = new h0();
    }

    public MediaLoadRequestData(MediaInfo mediaInfo, MediaQueueData mediaQueueData, Boolean bool, long j, double d10, long[] jArr, JSONObject jSONObject, String str, String str2, String str3, String str4, long j10) {
        this.f10421a = mediaInfo;
        this.f10422b = mediaQueueData;
        this.f10423c = bool;
        this.f10424d = j;
        this.f10425e = d10;
        this.f10426f = jArr;
        this.f10428h = jSONObject;
        this.f10429i = str;
        this.j = str2;
        this.f10430k = str3;
        this.f10431l = str4;
        this.f10432m = j10;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof MediaLoadRequestData)) {
            return false;
        }
        MediaLoadRequestData mediaLoadRequestData = (MediaLoadRequestData) obj;
        return b.a(this.f10428h, mediaLoadRequestData.f10428h) && f.a(this.f10421a, mediaLoadRequestData.f10421a) && f.a(this.f10422b, mediaLoadRequestData.f10422b) && f.a(this.f10423c, mediaLoadRequestData.f10423c) && this.f10424d == mediaLoadRequestData.f10424d && this.f10425e == mediaLoadRequestData.f10425e && Arrays.equals(this.f10426f, mediaLoadRequestData.f10426f) && f.a(this.f10429i, mediaLoadRequestData.f10429i) && f.a(this.j, mediaLoadRequestData.j) && f.a(this.f10430k, mediaLoadRequestData.f10430k) && f.a(this.f10431l, mediaLoadRequestData.f10431l) && this.f10432m == mediaLoadRequestData.f10432m;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.f10421a, this.f10422b, this.f10423c, Long.valueOf(this.f10424d), Double.valueOf(this.f10425e), this.f10426f, String.valueOf(this.f10428h), this.f10429i, this.j, this.f10430k, this.f10431l, Long.valueOf(this.f10432m)});
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(@RecentlyNonNull Parcel parcel, int i10) {
        JSONObject jSONObject = this.f10428h;
        this.f10427g = jSONObject == null ? null : jSONObject.toString();
        int iA = h.A(parcel, 20293);
        h.v(parcel, 2, this.f10421a, i10);
        h.v(parcel, 3, this.f10422b, i10);
        Boolean bool = this.f10423c;
        if (bool != null) {
            h.C(parcel, 4, 4);
            parcel.writeInt(bool.booleanValue() ? 1 : 0);
        }
        h.C(parcel, 5, 8);
        parcel.writeLong(this.f10424d);
        h.C(parcel, 6, 8);
        parcel.writeDouble(this.f10425e);
        h.u(parcel, 7, this.f10426f);
        h.w(parcel, 8, this.f10427g);
        h.w(parcel, 9, this.f10429i);
        h.w(parcel, 10, this.j);
        h.w(parcel, 11, this.f10430k);
        h.w(parcel, 12, this.f10431l);
        h.C(parcel, 13, 8);
        parcel.writeLong(this.f10432m);
        h.B(parcel, iA);
    }
}
