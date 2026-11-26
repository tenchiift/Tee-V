package com.google.android.gms.cast;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import androidx.annotation.RecentlyNonNull;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import com.huawei.openalliance.ad.constant.av;
import i7.n0;
import java.util.Arrays;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import x7.b;

/* JADX INFO: loaded from: classes.dex */
public class MediaQueueItem extends AbstractSafeParcelable {

    @RecentlyNonNull
    public static final Parcelable.Creator<MediaQueueItem> CREATOR = new n0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public MediaInfo f10453a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f10454b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f10455c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public double f10456d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public double f10457e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public double f10458f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long[] f10459g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f10460h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public JSONObject f10461i;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final MediaQueueItem f10462a;

        public a(@RecentlyNonNull MediaInfo mediaInfo) throws IllegalArgumentException {
            MediaQueueItem mediaQueueItem = new MediaQueueItem(mediaInfo, 0, true, Double.NaN, Double.POSITIVE_INFINITY, 0.0d, null, null);
            if (mediaInfo == null) {
                throw new IllegalArgumentException("media cannot be null.");
            }
            this.f10462a = mediaQueueItem;
        }

        public a(@RecentlyNonNull JSONObject jSONObject) throws JSONException {
            this.f10462a = new MediaQueueItem(jSONObject);
        }

        @RecentlyNonNull
        public final MediaQueueItem a() {
            MediaQueueItem mediaQueueItem = this.f10462a;
            if (mediaQueueItem.f10453a == null) {
                throw new IllegalArgumentException("media cannot be null.");
            }
            if (!Double.isNaN(mediaQueueItem.f10456d) && mediaQueueItem.f10456d < 0.0d) {
                throw new IllegalArgumentException("startTime cannot be negative or NaN.");
            }
            if (Double.isNaN(mediaQueueItem.f10457e)) {
                throw new IllegalArgumentException("playbackDuration cannot be NaN.");
            }
            if (Double.isNaN(mediaQueueItem.f10458f) || mediaQueueItem.f10458f < 0.0d) {
                throw new IllegalArgumentException("preloadTime cannot be negative or Nan.");
            }
            return mediaQueueItem;
        }
    }

    public MediaQueueItem(MediaInfo mediaInfo, int i10, boolean z10, double d10, double d11, double d12, long[] jArr, String str) {
        this.f10453a = mediaInfo;
        this.f10454b = i10;
        this.f10455c = z10;
        this.f10456d = d10;
        this.f10457e = d11;
        this.f10458f = d12;
        this.f10459g = jArr;
        this.f10460h = str;
        if (str == null) {
            this.f10461i = null;
            return;
        }
        try {
            this.f10461i = new JSONObject(str);
        } catch (JSONException unused) {
            this.f10461i = null;
            this.f10460h = null;
        }
    }

    public MediaQueueItem(@RecentlyNonNull JSONObject jSONObject) throws JSONException {
        this(null, 0, true, Double.NaN, Double.POSITIVE_INFINITY, 0.0d, null, null);
        f(jSONObject);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof MediaQueueItem)) {
            return false;
        }
        MediaQueueItem mediaQueueItem = (MediaQueueItem) obj;
        JSONObject jSONObject = this.f10461i;
        boolean z10 = jSONObject == null;
        JSONObject jSONObject2 = mediaQueueItem.f10461i;
        if (z10 != (jSONObject2 == null)) {
            return false;
        }
        return (jSONObject == null || jSONObject2 == null || b.a(jSONObject, jSONObject2)) && o7.a.d(this.f10453a, mediaQueueItem.f10453a) && this.f10454b == mediaQueueItem.f10454b && this.f10455c == mediaQueueItem.f10455c && ((Double.isNaN(this.f10456d) && Double.isNaN(mediaQueueItem.f10456d)) || this.f10456d == mediaQueueItem.f10456d) && this.f10457e == mediaQueueItem.f10457e && this.f10458f == mediaQueueItem.f10458f && Arrays.equals(this.f10459g, mediaQueueItem.f10459g);
    }

    public final boolean f(@RecentlyNonNull JSONObject jSONObject) throws JSONException {
        boolean z10;
        long[] jArr;
        boolean z11;
        int i10;
        boolean z12 = false;
        if (jSONObject.has("media")) {
            this.f10453a = new MediaInfo(jSONObject.getJSONObject("media"));
            z10 = true;
        } else {
            z10 = false;
        }
        if (jSONObject.has("itemId") && this.f10454b != (i10 = jSONObject.getInt("itemId"))) {
            this.f10454b = i10;
            z10 = true;
        }
        if (jSONObject.has("autoplay") && this.f10455c != (z11 = jSONObject.getBoolean("autoplay"))) {
            this.f10455c = z11;
            z10 = true;
        }
        double dOptDouble = jSONObject.optDouble("startTime");
        if (Double.isNaN(dOptDouble) != Double.isNaN(this.f10456d) || (!Double.isNaN(dOptDouble) && Math.abs(dOptDouble - this.f10456d) > 1.0E-7d)) {
            this.f10456d = dOptDouble;
            z10 = true;
        }
        if (jSONObject.has("playbackDuration")) {
            double d10 = jSONObject.getDouble("playbackDuration");
            if (Math.abs(d10 - this.f10457e) > 1.0E-7d) {
                this.f10457e = d10;
                z10 = true;
            }
        }
        if (jSONObject.has("preloadTime")) {
            double d11 = jSONObject.getDouble("preloadTime");
            if (Math.abs(d11 - this.f10458f) > 1.0E-7d) {
                this.f10458f = d11;
                z10 = true;
            }
        }
        if (jSONObject.has("activeTrackIds")) {
            JSONArray jSONArray = jSONObject.getJSONArray("activeTrackIds");
            int length = jSONArray.length();
            jArr = new long[length];
            for (int i11 = 0; i11 < length; i11++) {
                jArr[i11] = jSONArray.getLong(i11);
            }
            long[] jArr2 = this.f10459g;
            if (jArr2 == null || jArr2.length != length) {
                z12 = true;
                break;
            }
            for (int i12 = 0; i12 < length; i12++) {
                if (this.f10459g[i12] != jArr[i12]) {
                    z12 = true;
                    break;
                }
            }
        } else {
            jArr = null;
        }
        if (z12) {
            this.f10459g = jArr;
            z10 = true;
        }
        if (!jSONObject.has(av.f13216t)) {
            return z10;
        }
        this.f10461i = jSONObject.getJSONObject(av.f13216t);
        return true;
    }

    @RecentlyNonNull
    public final JSONObject g() {
        JSONObject jSONObject = new JSONObject();
        try {
            MediaInfo mediaInfo = this.f10453a;
            if (mediaInfo != null) {
                jSONObject.put("media", mediaInfo.f());
            }
            int i10 = this.f10454b;
            if (i10 != 0) {
                jSONObject.put("itemId", i10);
            }
            jSONObject.put("autoplay", this.f10455c);
            if (!Double.isNaN(this.f10456d)) {
                jSONObject.put("startTime", this.f10456d);
            }
            double d10 = this.f10457e;
            if (d10 != Double.POSITIVE_INFINITY) {
                jSONObject.put("playbackDuration", d10);
            }
            jSONObject.put("preloadTime", this.f10458f);
            if (this.f10459g != null) {
                JSONArray jSONArray = new JSONArray();
                for (long j : this.f10459g) {
                    jSONArray.put(j);
                }
                jSONObject.put("activeTrackIds", jSONArray);
            }
            JSONObject jSONObject2 = this.f10461i;
            if (jSONObject2 != null) {
                jSONObject.put(av.f13216t, jSONObject2);
            }
        } catch (JSONException unused) {
        }
        return jSONObject;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.f10453a, Integer.valueOf(this.f10454b), Boolean.valueOf(this.f10455c), Double.valueOf(this.f10456d), Double.valueOf(this.f10457e), Double.valueOf(this.f10458f), Integer.valueOf(Arrays.hashCode(this.f10459g)), String.valueOf(this.f10461i)});
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(@RecentlyNonNull Parcel parcel, int i10) {
        JSONObject jSONObject = this.f10461i;
        this.f10460h = jSONObject == null ? null : jSONObject.toString();
        int iA = h.A(parcel, 20293);
        h.v(parcel, 2, this.f10453a, i10);
        int i11 = this.f10454b;
        h.C(parcel, 3, 4);
        parcel.writeInt(i11);
        boolean z10 = this.f10455c;
        h.C(parcel, 4, 4);
        parcel.writeInt(z10 ? 1 : 0);
        double d10 = this.f10456d;
        h.C(parcel, 5, 8);
        parcel.writeDouble(d10);
        double d11 = this.f10457e;
        h.C(parcel, 6, 8);
        parcel.writeDouble(d11);
        double d12 = this.f10458f;
        h.C(parcel, 7, 8);
        parcel.writeDouble(d12);
        h.u(parcel, 8, this.f10459g);
        h.w(parcel, 9, this.f10460h);
        h.B(parcel, iA);
    }
}
