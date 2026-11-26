package com.google.android.gms.cast;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import androidx.annotation.RecentlyNonNull;
import com.google.android.gms.common.internal.ReflectedParcelable;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import com.google.android.gms.internal.cast.p0;
import com.google.android.gms.internal.cast.r0;
import com.google.android.gms.internal.cast.u0;
import com.huawei.hms.framework.common.NetworkUtil;
import com.huawei.openalliance.ad.constant.av;
import com.huawei.openalliance.ad.constant.w;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import i7.f0;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.regex.Pattern;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import x7.b;

/* JADX INFO: loaded from: classes.dex */
public class MediaInfo extends AbstractSafeParcelable implements ReflectedParcelable {

    @RecentlyNonNull
    public static final Parcelable.Creator<MediaInfo> CREATOR;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final long f10396t;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f10397a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f10398b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f10399c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public MediaMetadata f10400d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f10401e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final List<MediaTrack> f10402f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final TextTrackStyle f10403g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f10404h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public List<AdBreakInfo> f10405i;
    public List<AdBreakClipInfo> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f10406k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final VastAdsRequest f10407l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final long f10408m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f10409n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final String f10410o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final String f10411p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final String f10412q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public JSONObject f10413r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final a f10414s;

    public class a {
        public a() {
        }
    }

    static {
        Pattern pattern = o7.a.f29669a;
        f10396t = -1000L;
        CREATOR = new f0();
    }

    public MediaInfo(String str, int i10, String str2, MediaMetadata mediaMetadata, long j, ArrayList arrayList, TextTrackStyle textTrackStyle, String str3, ArrayList arrayList2, ArrayList arrayList3, String str4, VastAdsRequest vastAdsRequest, long j10, String str5, String str6, String str7, String str8) {
        this.f10414s = new a();
        this.f10397a = str;
        this.f10398b = i10;
        this.f10399c = str2;
        this.f10400d = mediaMetadata;
        this.f10401e = j;
        this.f10402f = arrayList;
        this.f10403g = textTrackStyle;
        this.f10404h = str3;
        if (str3 != null) {
            try {
                this.f10413r = new JSONObject(str3);
            } catch (JSONException unused) {
                this.f10413r = null;
                this.f10404h = null;
            }
        } else {
            this.f10413r = null;
        }
        this.f10405i = arrayList2;
        this.j = arrayList3;
        this.f10406k = str4;
        this.f10407l = vastAdsRequest;
        this.f10408m = j10;
        this.f10409n = str5;
        this.f10410o = str6;
        this.f10411p = str7;
        this.f10412q = str8;
    }

    public MediaInfo(JSONObject jSONObject) throws JSONException {
        int i10;
        int i11;
        int i12;
        u0 u0Var;
        this(jSONObject.optString("contentId"), -1, null, null, -1L, null, null, null, null, null, null, null, -1L, null, null, null, null);
        String strOptString = jSONObject.optString("streamType", "NONE");
        if ("NONE".equals(strOptString)) {
            this.f10398b = 0;
        } else if ("BUFFERED".equals(strOptString)) {
            this.f10398b = 1;
        } else if ("LIVE".equals(strOptString)) {
            this.f10398b = 2;
        } else {
            this.f10398b = -1;
        }
        this.f10399c = o7.a.a(jSONObject, "contentType");
        if (jSONObject.has("metadata")) {
            JSONObject jSONObject2 = jSONObject.getJSONObject("metadata");
            MediaMetadata mediaMetadata = new MediaMetadata(jSONObject2.getInt("metadataType"));
            this.f10400d = mediaMetadata;
            mediaMetadata.i(jSONObject2);
        }
        this.f10401e = -1L;
        if (jSONObject.has(fv.f15045o) && !jSONObject.isNull(fv.f15045o)) {
            double dOptDouble = jSONObject.optDouble(fv.f15045o, 0.0d);
            if (!Double.isNaN(dOptDouble) && !Double.isInfinite(dOptDouble)) {
                this.f10401e = (long) (dOptDouble * 1000.0d);
            }
        }
        int i13 = 4;
        if (jSONObject.has("tracks")) {
            ArrayList arrayList = new ArrayList();
            JSONArray jSONArray = jSONObject.getJSONArray("tracks");
            int i14 = 0;
            while (i14 < jSONArray.length()) {
                JSONObject jSONObject3 = jSONArray.getJSONObject(i14);
                long j = jSONObject3.getLong("trackId");
                String strOptString2 = jSONObject3.optString("type");
                if (com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15248a.equals(strOptString2)) {
                    i11 = 1;
                } else if ("AUDIO".equals(strOptString2)) {
                    i11 = 2;
                } else {
                    i11 = "VIDEO".equals(strOptString2) ? 3 : 0;
                }
                String strA = o7.a.a(jSONObject3, "trackContentId");
                String strA2 = o7.a.a(jSONObject3, "trackContentType");
                String strA3 = o7.a.a(jSONObject3, "name");
                String strA4 = o7.a.a(jSONObject3, "language");
                if (jSONObject3.has("subtype")) {
                    String string = jSONObject3.getString("subtype");
                    if ("SUBTITLES".equals(string)) {
                        i12 = 1;
                    } else if ("CAPTIONS".equals(string)) {
                        i12 = 2;
                    } else if ("DESCRIPTIONS".equals(string)) {
                        i12 = 3;
                    } else if ("CHAPTERS".equals(string)) {
                        i12 = 4;
                    } else {
                        i12 = "METADATA".equals(string) ? 5 : -1;
                    }
                } else {
                    i12 = 0;
                }
                if (jSONObject3.has("roles")) {
                    p0 p0Var = r0.f11147b;
                    Object[] objArrCopyOf = new Object[i13];
                    JSONArray jSONArray2 = jSONObject3.getJSONArray("roles");
                    int i15 = 0;
                    int i16 = 0;
                    while (i15 < jSONArray2.length()) {
                        String strOptString3 = jSONArray2.optString(i15);
                        strOptString3.getClass();
                        int i17 = i16 + 1;
                        int length = objArrCopyOf.length;
                        if (length < i17) {
                            int i18 = length + (length >> 1) + 1;
                            if (i18 < i17) {
                                int iHighestOneBit = Integer.highestOneBit(i16);
                                i18 = iHighestOneBit + iHighestOneBit;
                            }
                            objArrCopyOf = Arrays.copyOf(objArrCopyOf, i18 < 0 ? NetworkUtil.UNAVAILABLE : i18);
                        }
                        objArrCopyOf[i16] = strOptString3;
                        i15++;
                        i16 = i17;
                    }
                    u0Var = i16 == 0 ? u0.f11194e : new u0(i16, objArrCopyOf);
                } else {
                    u0Var = null;
                }
                arrayList.add(new MediaTrack(j, i11, strA, strA2, strA3, strA4, i12, u0Var, jSONObject3.optJSONObject(av.f13216t)));
                i14++;
                i13 = 4;
            }
            this.f10402f = new ArrayList(arrayList);
        } else {
            this.f10402f = null;
        }
        if (jSONObject.has("textTrackStyle")) {
            JSONObject jSONObject4 = jSONObject.getJSONObject("textTrackStyle");
            TextTrackStyle textTrackStyle = new TextTrackStyle();
            textTrackStyle.f10496a = (float) jSONObject4.optDouble("fontScale", 1.0d);
            textTrackStyle.f10497b = TextTrackStyle.g(jSONObject4.optString("foregroundColor"));
            textTrackStyle.f10498c = TextTrackStyle.g(jSONObject4.optString("backgroundColor"));
            if (jSONObject4.has("edgeType")) {
                String string2 = jSONObject4.getString("edgeType");
                if ("NONE".equals(string2)) {
                    textTrackStyle.f10499d = 0;
                } else if ("OUTLINE".equals(string2)) {
                    textTrackStyle.f10499d = 1;
                } else if ("DROP_SHADOW".equals(string2)) {
                    textTrackStyle.f10499d = 2;
                } else if ("RAISED".equals(string2)) {
                    textTrackStyle.f10499d = 3;
                } else if ("DEPRESSED".equals(string2)) {
                    textTrackStyle.f10499d = 4;
                }
            }
            textTrackStyle.f10500e = TextTrackStyle.g(jSONObject4.optString("edgeColor"));
            if (jSONObject4.has("windowType")) {
                String string3 = jSONObject4.getString("windowType");
                if ("NONE".equals(string3)) {
                    textTrackStyle.f10501f = 0;
                } else if ("NORMAL".equals(string3)) {
                    textTrackStyle.f10501f = 1;
                } else if ("ROUNDED_CORNERS".equals(string3)) {
                    i10 = 2;
                    textTrackStyle.f10501f = 2;
                }
                i10 = 2;
            } else {
                i10 = 2;
            }
            textTrackStyle.f10502g = TextTrackStyle.g(jSONObject4.optString("windowColor"));
            if (textTrackStyle.f10501f == i10) {
                textTrackStyle.f10503h = jSONObject4.optInt("windowRoundedCornerRadius", 0);
            }
            textTrackStyle.f10504i = o7.a.a(jSONObject4, "fontFamily");
            if (jSONObject4.has("fontGenericFamily")) {
                String string4 = jSONObject4.getString("fontGenericFamily");
                if ("SANS_SERIF".equals(string4)) {
                    textTrackStyle.j = 0;
                } else if ("MONOSPACED_SANS_SERIF".equals(string4)) {
                    textTrackStyle.j = 1;
                } else if ("SERIF".equals(string4)) {
                    textTrackStyle.j = 2;
                } else if ("MONOSPACED_SERIF".equals(string4)) {
                    textTrackStyle.j = 3;
                } else if ("CASUAL".equals(string4)) {
                    textTrackStyle.j = 4;
                } else if ("CURSIVE".equals(string4)) {
                    textTrackStyle.j = 5;
                } else if ("SMALL_CAPITALS".equals(string4)) {
                    textTrackStyle.j = 6;
                }
            }
            if (jSONObject4.has("fontStyle")) {
                String string5 = jSONObject4.getString("fontStyle");
                if ("NORMAL".equals(string5)) {
                    textTrackStyle.f10505k = 0;
                } else if ("BOLD".equals(string5)) {
                    textTrackStyle.f10505k = 1;
                } else if ("ITALIC".equals(string5)) {
                    textTrackStyle.f10505k = 2;
                } else if ("BOLD_ITALIC".equals(string5)) {
                    textTrackStyle.f10505k = 3;
                }
            }
            textTrackStyle.f10507m = jSONObject4.optJSONObject(av.f13216t);
            this.f10403g = textTrackStyle;
        } else {
            this.f10403g = null;
        }
        g(jSONObject);
        this.f10413r = jSONObject.optJSONObject(av.f13216t);
        this.f10406k = o7.a.a(jSONObject, "entity");
        this.f10409n = o7.a.a(jSONObject, "atvEntity");
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("vmapAdsRequest");
        this.f10407l = jSONObjectOptJSONObject != null ? new VastAdsRequest(o7.a.a(jSONObjectOptJSONObject, "adTagUrl"), o7.a.a(jSONObjectOptJSONObject, "adsResponse")) : null;
        if (jSONObject.has("startAbsoluteTime") && !jSONObject.isNull("startAbsoluteTime")) {
            double dOptDouble2 = jSONObject.optDouble("startAbsoluteTime");
            if (!Double.isNaN(dOptDouble2) && !Double.isInfinite(dOptDouble2) && dOptDouble2 >= 0) {
                this.f10408m = (long) (dOptDouble2 * 1000.0d);
            }
        }
        if (jSONObject.has("contentUrl")) {
            this.f10410o = jSONObject.optString("contentUrl");
        }
        this.f10411p = o7.a.a(jSONObject, "hlsSegmentFormat");
        this.f10412q = o7.a.a(jSONObject, "hlsVideoSegmentFormat");
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof MediaInfo)) {
            return false;
        }
        MediaInfo mediaInfo = (MediaInfo) obj;
        JSONObject jSONObject = this.f10413r;
        boolean z10 = jSONObject == null;
        JSONObject jSONObject2 = mediaInfo.f10413r;
        if (z10 != (jSONObject2 == null)) {
            return false;
        }
        return (jSONObject == null || jSONObject2 == null || b.a(jSONObject, jSONObject2)) && o7.a.d(this.f10397a, mediaInfo.f10397a) && this.f10398b == mediaInfo.f10398b && o7.a.d(this.f10399c, mediaInfo.f10399c) && o7.a.d(this.f10400d, mediaInfo.f10400d) && this.f10401e == mediaInfo.f10401e && o7.a.d(this.f10402f, mediaInfo.f10402f) && o7.a.d(this.f10403g, mediaInfo.f10403g) && o7.a.d(this.f10405i, mediaInfo.f10405i) && o7.a.d(this.j, mediaInfo.j) && o7.a.d(this.f10406k, mediaInfo.f10406k) && o7.a.d(this.f10407l, mediaInfo.f10407l) && this.f10408m == mediaInfo.f10408m && o7.a.d(this.f10409n, mediaInfo.f10409n) && o7.a.d(this.f10410o, mediaInfo.f10410o) && o7.a.d(this.f10411p, mediaInfo.f10411p) && o7.a.d(this.f10412q, mediaInfo.f10412q);
    }

    @RecentlyNonNull
    public final JSONObject f() {
        String str;
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("contentId", this.f10397a);
            jSONObject.putOpt("contentUrl", this.f10410o);
            int i10 = this.f10398b;
            if (i10 != 1) {
                str = i10 != 2 ? "NONE" : "LIVE";
            } else {
                str = "BUFFERED";
            }
            jSONObject.put("streamType", str);
            String str2 = this.f10399c;
            if (str2 != null) {
                jSONObject.put("contentType", str2);
            }
            MediaMetadata mediaMetadata = this.f10400d;
            if (mediaMetadata != null) {
                jSONObject.put("metadata", mediaMetadata.h());
            }
            long j = this.f10401e;
            if (j <= -1) {
                jSONObject.put(fv.f15045o, JSONObject.NULL);
            } else {
                Pattern pattern = o7.a.f29669a;
                jSONObject.put(fv.f15045o, j / 1000.0d);
            }
            List<MediaTrack> list = this.f10402f;
            if (list != null) {
                JSONArray jSONArray = new JSONArray();
                Iterator<MediaTrack> it = list.iterator();
                while (it.hasNext()) {
                    jSONArray.put(it.next().f());
                }
                jSONObject.put("tracks", jSONArray);
            }
            TextTrackStyle textTrackStyle = this.f10403g;
            if (textTrackStyle != null) {
                jSONObject.put("textTrackStyle", textTrackStyle.f());
            }
            JSONObject jSONObject2 = this.f10413r;
            if (jSONObject2 != null) {
                jSONObject.put(av.f13216t, jSONObject2);
            }
            String str3 = this.f10406k;
            if (str3 != null) {
                jSONObject.put("entity", str3);
            }
            if (this.f10405i != null) {
                JSONArray jSONArray2 = new JSONArray();
                Iterator<AdBreakInfo> it2 = this.f10405i.iterator();
                while (it2.hasNext()) {
                    jSONArray2.put(it2.next().f());
                }
                jSONObject.put("breaks", jSONArray2);
            }
            if (this.j != null) {
                JSONArray jSONArray3 = new JSONArray();
                Iterator<AdBreakClipInfo> it3 = this.j.iterator();
                while (it3.hasNext()) {
                    jSONArray3.put(it3.next().f());
                }
                jSONObject.put("breakClips", jSONArray3);
            }
            VastAdsRequest vastAdsRequest = this.f10407l;
            if (vastAdsRequest != null) {
                jSONObject.put("vmapAdsRequest", vastAdsRequest.f());
            }
            long j10 = this.f10408m;
            if (j10 != -1) {
                Pattern pattern2 = o7.a.f29669a;
                jSONObject.put("startAbsoluteTime", j10 / 1000.0d);
            }
            jSONObject.putOpt("atvEntity", this.f10409n);
            String str4 = this.f10411p;
            if (str4 != null) {
                jSONObject.put("hlsSegmentFormat", str4);
            }
            String str5 = this.f10412q;
            if (str5 != null) {
                jSONObject.put("hlsVideoSegmentFormat", str5);
            }
        } catch (JSONException unused) {
        }
        return jSONObject;
    }

    /* JADX WARN: Code duplicated, block: B:33:0x00a4 A[LOOP:0: B:5:0x0024->B:33:0x00a4, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:85:0x00ad A[SYNTHETIC] */
    public final void g(JSONObject jSONObject) throws JSONException {
        long j;
        AdBreakClipInfo adBreakClipInfo;
        AdBreakInfo adBreakInfo;
        long j10 = 1000;
        if (jSONObject.has("breaks")) {
            JSONArray jSONArray = jSONObject.getJSONArray("breaks");
            ArrayList arrayList = new ArrayList(jSONArray.length());
            int i10 = 0;
            while (true) {
                if (i10 >= jSONArray.length()) {
                    j = j10;
                    break;
                }
                JSONObject jSONObject2 = jSONArray.getJSONObject(i10);
                if (jSONObject2 != null && jSONObject2.has("id") && jSONObject2.has("position")) {
                    try {
                        String string = jSONObject2.getString("id");
                        long j11 = jSONObject2.getLong("position");
                        Pattern pattern = o7.a.f29669a;
                        long j12 = j11 * j10;
                        boolean zOptBoolean = jSONObject2.optBoolean("isWatched");
                        long jOptLong = jSONObject2.optLong(fv.f15045o) * j10;
                        JSONArray jSONArrayOptJSONArray = jSONObject2.optJSONArray("breakClipIds");
                        String[] strArr = new String[0];
                        if (jSONArrayOptJSONArray != null) {
                            strArr = new String[jSONArrayOptJSONArray.length()];
                            j = j10;
                            for (int i11 = 0; i11 < jSONArrayOptJSONArray.length(); i11++) {
                                try {
                                    strArr[i11] = jSONArrayOptJSONArray.getString(i11);
                                } catch (JSONException e10) {
                                    e = e10;
                                    Locale locale = Locale.ROOT;
                                    e.getMessage();
                                    adBreakInfo = null;
                                }
                            }
                        } else {
                            j = j10;
                        }
                        adBreakInfo = new AdBreakInfo(j12, string, jOptLong, zOptBoolean, strArr, jSONObject2.optBoolean("isEmbedded"), jSONObject2.optBoolean("expanded"));
                    } catch (JSONException e11) {
                        e = e11;
                        j = j10;
                    }
                    if (adBreakInfo != null) {
                        arrayList.clear();
                        break;
                    } else {
                        arrayList.add(adBreakInfo);
                        i10++;
                        j10 = j;
                    }
                } else {
                    j = j10;
                }
                adBreakInfo = null;
                if (adBreakInfo != null) {
                    arrayList.clear();
                    break;
                } else {
                    arrayList.add(adBreakInfo);
                    i10++;
                    j10 = j;
                }
            }
            this.f10405i = new ArrayList(arrayList);
        } else {
            j = 1000;
        }
        if (jSONObject.has("breakClips")) {
            JSONArray jSONArray2 = jSONObject.getJSONArray("breakClips");
            ArrayList arrayList2 = new ArrayList(jSONArray2.length());
            for (int i12 = 0; i12 < jSONArray2.length(); i12++) {
                JSONObject jSONObject3 = jSONArray2.getJSONObject(i12);
                if (jSONObject3 != null && jSONObject3.has("id")) {
                    try {
                        String string2 = jSONObject3.getString("id");
                        long jOptLong2 = jSONObject3.optLong(fv.f15045o) * j;
                        String strA = o7.a.a(jSONObject3, "clickThroughUrl");
                        String strA2 = o7.a.a(jSONObject3, "contentUrl");
                        String strA3 = o7.a.a(jSONObject3, "mimeType");
                        if (strA3 == null) {
                            strA3 = o7.a.a(jSONObject3, "contentType");
                        }
                        String str = strA3;
                        String strA4 = o7.a.a(jSONObject3, w.ck);
                        JSONObject jSONObjectOptJSONObject = jSONObject3.optJSONObject(av.f13216t);
                        String strA5 = o7.a.a(jSONObject3, "contentId");
                        String strA6 = o7.a.a(jSONObject3, "posterUrl");
                        long jIntValue = jSONObject3.has("whenSkippable") ? ((long) ((Integer) jSONObject3.get("whenSkippable")).intValue()) * j : -1L;
                        String strA7 = o7.a.a(jSONObject3, "hlsSegmentFormat");
                        JSONObject jSONObjectOptJSONObject2 = jSONObject3.optJSONObject("vastAdsRequest");
                        adBreakClipInfo = new AdBreakClipInfo(string2, strA4, jOptLong2, strA2, str, strA, (jSONObjectOptJSONObject == null || jSONObjectOptJSONObject.length() == 0) ? null : jSONObjectOptJSONObject.toString(), strA5, strA6, jIntValue, strA7, jSONObjectOptJSONObject2 == null ? null : new VastAdsRequest(o7.a.a(jSONObjectOptJSONObject2, "adTagUrl"), o7.a.a(jSONObjectOptJSONObject2, "adsResponse")));
                    } catch (JSONException e12) {
                        Locale locale2 = Locale.ROOT;
                        e12.getMessage();
                        adBreakClipInfo = null;
                    }
                } else {
                    adBreakClipInfo = null;
                }
                if (adBreakClipInfo == null) {
                    arrayList2.clear();
                    break;
                }
                arrayList2.add(adBreakClipInfo);
            }
            this.j = new ArrayList(arrayList2);
        }
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.f10397a, Integer.valueOf(this.f10398b), this.f10399c, this.f10400d, Long.valueOf(this.f10401e), String.valueOf(this.f10413r), this.f10402f, this.f10403g, this.f10405i, this.j, this.f10406k, this.f10407l, Long.valueOf(this.f10408m), this.f10409n, this.f10411p, this.f10412q});
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(@RecentlyNonNull Parcel parcel, int i10) {
        JSONObject jSONObject = this.f10413r;
        this.f10404h = jSONObject == null ? null : jSONObject.toString();
        int iA = h.A(parcel, 20293);
        h.w(parcel, 2, this.f10397a);
        int i11 = this.f10398b;
        h.C(parcel, 3, 4);
        parcel.writeInt(i11);
        h.w(parcel, 4, this.f10399c);
        h.v(parcel, 5, this.f10400d, i10);
        h.C(parcel, 6, 8);
        parcel.writeLong(this.f10401e);
        h.z(parcel, 7, this.f10402f);
        h.v(parcel, 8, this.f10403g, i10);
        h.w(parcel, 9, this.f10404h);
        List<AdBreakInfo> list = this.f10405i;
        h.z(parcel, 10, list == null ? null : DesugarCollections.unmodifiableList(list));
        List<AdBreakClipInfo> list2 = this.j;
        h.z(parcel, 11, list2 != null ? DesugarCollections.unmodifiableList(list2) : null);
        h.w(parcel, 12, this.f10406k);
        h.v(parcel, 13, this.f10407l, i10);
        h.C(parcel, 14, 8);
        parcel.writeLong(this.f10408m);
        h.w(parcel, 15, this.f10409n);
        h.w(parcel, 16, this.f10410o);
        h.w(parcel, 17, this.f10411p);
        h.w(parcel, 18, this.f10412q);
        h.B(parcel, iA);
    }
}
