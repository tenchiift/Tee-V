package com.google.android.gms.cast;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import androidx.annotation.RecentlyNonNull;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import com.huawei.openalliance.ad.constant.av;
import i7.r0;
import java.util.Arrays;
import java.util.regex.Pattern;
import o7.a;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import t7.f;
import x7.b;

/* JADX INFO: loaded from: classes.dex */
public class SessionState extends AbstractSafeParcelable {

    @RecentlyNonNull
    public static final Parcelable.Creator<SessionState> CREATOR = new r0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final MediaLoadRequestData f10493a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f10494b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final JSONObject f10495c;

    public SessionState(MediaLoadRequestData mediaLoadRequestData, JSONObject jSONObject) {
        this.f10493a = mediaLoadRequestData;
        this.f10495c = jSONObject;
    }

    @RecentlyNonNull
    public static SessionState f(@RecentlyNonNull JSONObject jSONObject) {
        MediaInfo mediaInfo;
        MediaQueueData mediaQueueDataA;
        long[] jArr;
        JSONObject jSONObject2;
        String strA;
        String str;
        String str2;
        String str3;
        Boolean boolValueOf;
        long j;
        double d10;
        long[] jArr2;
        double d11;
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("loadRequestData");
        MediaLoadRequestData mediaLoadRequestData = null;
        if (jSONObjectOptJSONObject != null) {
            Parcelable.Creator<MediaLoadRequestData> creator = MediaLoadRequestData.CREATOR;
            Boolean bool = Boolean.TRUE;
            long j10 = 0;
            long j11 = -1;
            try {
                mediaInfo = jSONObjectOptJSONObject.has("media") ? new MediaInfo(jSONObjectOptJSONObject.getJSONObject("media")) : null;
                try {
                    if (jSONObjectOptJSONObject.has("queueData")) {
                        MediaQueueData.a aVar = new MediaQueueData.a();
                        aVar.b(jSONObjectOptJSONObject.getJSONObject("queueData"));
                        mediaQueueDataA = aVar.a();
                    } else {
                        mediaQueueDataA = null;
                    }
                    try {
                        boolValueOf = jSONObjectOptJSONObject.has("autoplay") ? Boolean.valueOf(jSONObjectOptJSONObject.getBoolean("autoplay")) : null;
                        try {
                            if (jSONObjectOptJSONObject.has("currentTime")) {
                                double d12 = jSONObjectOptJSONObject.getDouble("currentTime");
                                Pattern pattern = a.f29669a;
                                j11 = (long) (d12 * 1000.0d);
                            }
                            long j12 = j11;
                            try {
                                double dOptDouble = jSONObjectOptJSONObject.optDouble("playbackRate", 1.0d);
                                if (Double.compare(dOptDouble, 2.0d) > 0 || Double.compare(dOptDouble, 0.5d) < 0) {
                                    throw new IllegalArgumentException("playbackRate must be between PLAYBACK_RATE_MIN and PLAYBACK_RATE_MAX");
                                }
                                try {
                                    strA = a.a(jSONObjectOptJSONObject, "credentials");
                                    try {
                                        String strA2 = a.a(jSONObjectOptJSONObject, "credentialsType");
                                        try {
                                            String strA3 = a.a(jSONObjectOptJSONObject, "atvCredentials");
                                            try {
                                                String strA4 = a.a(jSONObjectOptJSONObject, "atvCredentialsType");
                                                try {
                                                    long jOptLong = jSONObjectOptJSONObject.optLong("requestId");
                                                    try {
                                                        JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("activeTrackIds");
                                                        if (jSONArrayOptJSONArray != null) {
                                                            try {
                                                                long[] jArr3 = new long[jSONArrayOptJSONArray.length()];
                                                                for (int i10 = 0; i10 < jSONArrayOptJSONArray.length(); i10++) {
                                                                    jArr3[i10] = jSONArrayOptJSONArray.getLong(i10);
                                                                }
                                                                jArr2 = jArr3;
                                                            } catch (JSONException unused) {
                                                                mediaQueueDataA = mediaQueueDataA;
                                                                boolValueOf = boolValueOf;
                                                                strA = strA;
                                                                str = strA2;
                                                                str2 = strA3;
                                                                str3 = strA4;
                                                                j10 = jOptLong;
                                                                jArr = null;
                                                                jSONObject2 = null;
                                                                d10 = dOptDouble;
                                                                j = j12;
                                                                mediaLoadRequestData = new MediaLoadRequestData(mediaInfo, mediaQueueDataA, boolValueOf, j, d10, jArr, jSONObject2, strA, str, str2, str3, j10);
                                                            }
                                                        } else {
                                                            jArr2 = null;
                                                        }
                                                        try {
                                                            JSONObject jSONObjectOptJSONObject2 = jSONObjectOptJSONObject.optJSONObject(av.f13216t);
                                                            try {
                                                                d11 = dOptDouble;
                                                                try {
                                                                    mediaLoadRequestData = new MediaLoadRequestData(mediaInfo, mediaQueueDataA, boolValueOf, j12, d11, jArr2, jSONObjectOptJSONObject2, strA, strA2, strA3, strA4, jOptLong);
                                                                } catch (JSONException unused2) {
                                                                    strA = strA;
                                                                    str = strA2;
                                                                    str2 = strA3;
                                                                    str3 = strA4;
                                                                    j10 = jOptLong;
                                                                    j = j12;
                                                                    d10 = d11;
                                                                    jArr = jArr2;
                                                                    jSONObject2 = jSONObjectOptJSONObject2;
                                                                    mediaInfo = mediaInfo;
                                                                    mediaQueueDataA = mediaQueueDataA;
                                                                    boolValueOf = boolValueOf;
                                                                    mediaLoadRequestData = new MediaLoadRequestData(mediaInfo, mediaQueueDataA, boolValueOf, j, d10, jArr, jSONObject2, strA, str, str2, str3, j10);
                                                                }
                                                            } catch (JSONException unused3) {
                                                                d11 = dOptDouble;
                                                            }
                                                        } catch (JSONException unused4) {
                                                            boolValueOf = boolValueOf;
                                                            strA = strA;
                                                            str = strA2;
                                                            str2 = strA3;
                                                            str3 = strA4;
                                                            j10 = jOptLong;
                                                            jSONObject2 = null;
                                                            j = j12;
                                                            d10 = dOptDouble;
                                                            jArr = jArr2;
                                                            mediaInfo = mediaInfo;
                                                            mediaQueueDataA = mediaQueueDataA;
                                                            mediaLoadRequestData = new MediaLoadRequestData(mediaInfo, mediaQueueDataA, boolValueOf, j, d10, jArr, jSONObject2, strA, str, str2, str3, j10);
                                                        }
                                                    } catch (JSONException unused5) {
                                                        strA = strA;
                                                        str = strA2;
                                                        str2 = strA3;
                                                        str3 = strA4;
                                                        j10 = jOptLong;
                                                        jArr = null;
                                                        jSONObject2 = null;
                                                        j = j12;
                                                        d10 = dOptDouble;
                                                        mediaInfo = mediaInfo;
                                                        mediaLoadRequestData = new MediaLoadRequestData(mediaInfo, mediaQueueDataA, boolValueOf, j, d10, jArr, jSONObject2, strA, str, str2, str3, j10);
                                                    }
                                                } catch (JSONException unused6) {
                                                    jArr = null;
                                                    jSONObject2 = null;
                                                    j10 = 0;
                                                    strA = strA;
                                                    str = strA2;
                                                    str2 = strA3;
                                                    str3 = strA4;
                                                }
                                            } catch (JSONException unused7) {
                                                jArr = null;
                                                jSONObject2 = null;
                                                str3 = null;
                                                j10 = 0;
                                                strA = strA;
                                                str = strA2;
                                                str2 = strA3;
                                            }
                                        } catch (JSONException unused8) {
                                            jArr = null;
                                            jSONObject2 = null;
                                            str2 = null;
                                            str3 = null;
                                            d10 = dOptDouble;
                                            str = strA2;
                                        }
                                    } catch (JSONException unused9) {
                                        jArr = null;
                                        jSONObject2 = null;
                                        str = null;
                                        str2 = null;
                                        str3 = null;
                                        d10 = dOptDouble;
                                    }
                                } catch (JSONException unused10) {
                                    jArr = null;
                                    jSONObject2 = null;
                                    strA = null;
                                    str = null;
                                    str2 = null;
                                    str3 = null;
                                    j10 = 0;
                                }
                            } catch (JSONException unused11) {
                                jArr = null;
                                jSONObject2 = null;
                                strA = null;
                                str = null;
                                str2 = null;
                                str3 = null;
                                j10 = 0;
                                d10 = 1.0d;
                                mediaQueueDataA = mediaQueueDataA;
                                boolValueOf = boolValueOf;
                            }
                            j = j12;
                        } catch (JSONException unused12) {
                            jArr = null;
                            jSONObject2 = null;
                            strA = null;
                            str = null;
                            str2 = null;
                            str3 = null;
                            j10 = 0;
                            j = -1;
                            d10 = 1.0d;
                        }
                    } catch (JSONException unused13) {
                        jArr = null;
                        jSONObject2 = null;
                        strA = null;
                        str = null;
                        str2 = null;
                        str3 = null;
                        boolValueOf = bool;
                        j10 = 0;
                        j = -1;
                        d10 = 1.0d;
                    }
                } catch (JSONException unused14) {
                    mediaQueueDataA = null;
                    jArr = null;
                    jSONObject2 = null;
                    strA = null;
                    str = null;
                    str2 = null;
                    str3 = null;
                    boolValueOf = bool;
                    j10 = 0;
                    j = -1;
                    d10 = 1.0d;
                }
            } catch (JSONException unused15) {
                mediaInfo = null;
                mediaQueueDataA = null;
                jArr = null;
                jSONObject2 = null;
                strA = null;
                str = null;
                str2 = null;
                str3 = null;
                boolValueOf = bool;
                j10 = 0;
                j = -1;
                d10 = 1.0d;
            }
            mediaLoadRequestData = new MediaLoadRequestData(mediaInfo, mediaQueueDataA, boolValueOf, j, d10, jArr, jSONObject2, strA, str, str2, str3, j10);
        }
        return new SessionState(mediaLoadRequestData, jSONObject.optJSONObject(av.f13216t));
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof SessionState)) {
            return false;
        }
        SessionState sessionState = (SessionState) obj;
        if (b.a(this.f10495c, sessionState.f10495c)) {
            return f.a(this.f10493a, sessionState.f10493a);
        }
        return false;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.f10493a, String.valueOf(this.f10495c)});
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(@RecentlyNonNull Parcel parcel, int i10) {
        JSONObject jSONObject = this.f10495c;
        this.f10494b = jSONObject == null ? null : jSONObject.toString();
        int iA = h.A(parcel, 20293);
        h.v(parcel, 2, this.f10493a, i10);
        h.w(parcel, 3, this.f10494b);
        h.B(parcel, iA);
    }
}
