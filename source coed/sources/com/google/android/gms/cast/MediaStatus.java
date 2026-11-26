package com.google.android.gms.cast;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.Log;
import android.util.SparseArray;
import androidx.annotation.RecentlyNonNull;
import androidx.annotation.RecentlyNullable;
import com.applovin.sdk.AppLovinEventTypes;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import com.huawei.openalliance.ad.constant.av;
import i7.o0;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.regex.Pattern;
import o7.a;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import t7.f;
import t7.g;
import x7.b;

/* JADX INFO: loaded from: classes.dex */
public class MediaStatus extends AbstractSafeParcelable {

    @RecentlyNonNull
    public static final Parcelable.Creator<MediaStatus> CREATOR;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public MediaInfo f10463a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f10464b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f10465c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public double f10466d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f10467e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f10468f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f10469g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f10470h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public double f10471i;
    public boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long[] f10472k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f10473l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f10474m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public String f10475n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public JSONObject f10476o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f10477p;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f10479r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public AdBreakStatus f10480s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public VideoInfo f10481t;
    public MediaLiveSeekableRange u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public MediaQueueData f10482v;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final ArrayList f10478q = new ArrayList();

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public final SparseArray<Integer> f10483w = new SparseArray<>();

    static {
        g.d("MediaStatus", "The log tag cannot be null or empty.");
        CREATOR = new o0();
    }

    public MediaStatus(MediaInfo mediaInfo, long j, int i10, double d10, int i11, int i12, long j10, long j11, double d11, boolean z10, long[] jArr, int i13, int i14, String str, int i15, ArrayList arrayList, boolean z11, AdBreakStatus adBreakStatus, VideoInfo videoInfo, MediaLiveSeekableRange mediaLiveSeekableRange, MediaQueueData mediaQueueData) {
        this.f10463a = mediaInfo;
        this.f10464b = j;
        this.f10465c = i10;
        this.f10466d = d10;
        this.f10467e = i11;
        this.f10468f = i12;
        this.f10469g = j10;
        this.f10470h = j11;
        this.f10471i = d11;
        this.j = z10;
        this.f10472k = jArr;
        this.f10473l = i13;
        this.f10474m = i14;
        this.f10475n = str;
        if (str != null) {
            try {
                this.f10476o = new JSONObject(str);
            } catch (JSONException unused) {
                this.f10476o = null;
                this.f10475n = null;
            }
        } else {
            this.f10476o = null;
        }
        this.f10477p = i15;
        if (arrayList != null && !arrayList.isEmpty()) {
            j(arrayList);
        }
        this.f10479r = z11;
        this.f10480s = adBreakStatus;
        this.f10481t = videoInfo;
        this.u = mediaLiveSeekableRange;
        this.f10482v = mediaQueueData;
    }

    public final boolean equals(Object obj) {
        JSONObject jSONObject;
        JSONObject jSONObject2;
        if (this != obj) {
            if (obj instanceof MediaStatus) {
                MediaStatus mediaStatus = (MediaStatus) obj;
                if ((this.f10476o == null) == (mediaStatus.f10476o == null) && this.f10464b == mediaStatus.f10464b && this.f10465c == mediaStatus.f10465c && this.f10466d == mediaStatus.f10466d && this.f10467e == mediaStatus.f10467e && this.f10468f == mediaStatus.f10468f && this.f10469g == mediaStatus.f10469g && this.f10471i == mediaStatus.f10471i && this.j == mediaStatus.j && this.f10473l == mediaStatus.f10473l && this.f10474m == mediaStatus.f10474m && this.f10477p == mediaStatus.f10477p && Arrays.equals(this.f10472k, mediaStatus.f10472k) && a.d(Long.valueOf(this.f10470h), Long.valueOf(mediaStatus.f10470h)) && a.d(this.f10478q, mediaStatus.f10478q) && a.d(this.f10463a, mediaStatus.f10463a) && (((jSONObject = this.f10476o) == null || (jSONObject2 = mediaStatus.f10476o) == null || b.a(jSONObject, jSONObject2)) && this.f10479r == mediaStatus.f10479r && a.d(this.f10480s, mediaStatus.f10480s) && a.d(this.f10481t, mediaStatus.f10481t) && a.d(this.u, mediaStatus.u) && f.a(this.f10482v, mediaStatus.f10482v))) {
                }
            }
            return false;
        }
        return true;
    }

    @RecentlyNullable
    public final AdBreakClipInfo f() {
        MediaInfo mediaInfo;
        AdBreakStatus adBreakStatus = this.f10480s;
        if (adBreakStatus != null) {
            String str = adBreakStatus.f10354d;
            if (!TextUtils.isEmpty(str) && (mediaInfo = this.f10463a) != null) {
                List<AdBreakClipInfo> list = mediaInfo.j;
                List<AdBreakClipInfo> listUnmodifiableList = list == null ? null : DesugarCollections.unmodifiableList(list);
                if (listUnmodifiableList != null && !listUnmodifiableList.isEmpty()) {
                    for (AdBreakClipInfo adBreakClipInfo : listUnmodifiableList) {
                        if (str.equals(adBreakClipInfo.f10331a)) {
                            return adBreakClipInfo;
                        }
                    }
                }
            }
        }
        return null;
    }

    @RecentlyNullable
    public final MediaQueueItem g(int i10) {
        Integer num = this.f10483w.get(i10);
        if (num == null) {
            return null;
        }
        return (MediaQueueItem) this.f10478q.get(num.intValue());
    }

    public final boolean h(long j) {
        return (j & this.f10470h) != 0;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.f10463a, Long.valueOf(this.f10464b), Integer.valueOf(this.f10465c), Double.valueOf(this.f10466d), Integer.valueOf(this.f10467e), Integer.valueOf(this.f10468f), Long.valueOf(this.f10469g), Long.valueOf(this.f10470h), Double.valueOf(this.f10471i), Boolean.valueOf(this.j), Integer.valueOf(Arrays.hashCode(this.f10472k)), Integer.valueOf(this.f10473l), Integer.valueOf(this.f10474m), String.valueOf(this.f10476o), Integer.valueOf(this.f10477p), this.f10478q, Boolean.valueOf(this.f10479r), this.f10480s, this.f10481t, this.u, this.f10482v});
    }

    /* JADX WARN: Code duplicated, block: B:110:0x01b1 A[EDGE_INSN: B:110:0x01b1->B:111:0x01b5 BREAK  A[LOOP:0: B:103:0x019d->B:107:0x01aa]] */
    /* JADX WARN: Code duplicated, block: B:148:0x023f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:151:0x024d  */
    /* JADX WARN: Code duplicated, block: B:152:0x025e  */
    /* JADX WARN: Code duplicated, block: B:153:0x0264  */
    /* JADX WARN: Code duplicated, block: B:155:0x026c  */
    /* JADX WARN: Code duplicated, block: B:157:0x0276  */
    /* JADX WARN: Code duplicated, block: B:158:0x0279  */
    /* JADX WARN: Code duplicated, block: B:161:0x0281  */
    /* JADX WARN: Code duplicated, block: B:162:0x0285  */
    /* JADX WARN: Code duplicated, block: B:165:0x028e  */
    /* JADX WARN: Code duplicated, block: B:167:0x029e A[LOOP:1: B:166:0x029c->B:167:0x029e, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:170:0x02c5  */
    /* JADX WARN: Code duplicated, block: B:172:0x02d9  */
    /* JADX WARN: Code duplicated, block: B:175:0x02f3  */
    /* JADX WARN: Code duplicated, block: B:177:0x02fb  */
    /* JADX WARN: Code duplicated, block: B:180:0x030f  */
    /* JADX WARN: Code duplicated, block: B:184:0x0322  */
    /* JADX WARN: Code duplicated, block: B:185:0x0324  */
    /* JADX WARN: Code duplicated, block: B:187:0x032b  */
    /* JADX WARN: Code duplicated, block: B:189:0x0331  */
    /* JADX WARN: Code duplicated, block: B:245:0x0409 A[Catch: JSONException -> 0x0425, TRY_ENTER, TryCatch #2 {JSONException -> 0x0425, blocks: (B:223:0x03c4, B:246:0x0413, B:245:0x0409), top: B:287:0x03c4 }] */
    /* JADX WARN: Code duplicated, block: B:295:0x0318 A[SYNTHETIC] */
    public final int i(@RecentlyNonNull JSONObject jSONObject, int i10) throws JSONException {
        JSONObject jSONObject2;
        int i11;
        long[] jArr;
        boolean zF;
        double d10;
        JSONArray jSONArray;
        int length;
        SparseArray sparseArray;
        int i12;
        ArrayList arrayList;
        int i13;
        boolean z10;
        Integer num;
        JSONObject jSONObject3;
        MediaQueueItem mediaQueueItemG;
        MediaInfo mediaInfo;
        Integer numA;
        int iIntValue;
        int i14;
        AdBreakStatus adBreakStatus;
        VideoInfo videoInfo;
        MediaLiveSeekableRange mediaLiveSeekableRange;
        MediaInfo mediaInfo2;
        int i15;
        int i16;
        int i17;
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("extendedStatus");
        if (jSONObjectOptJSONObject != null) {
            try {
                ArrayList arrayList2 = new ArrayList();
                Iterator<String> itKeys = jSONObject.keys();
                while (itKeys.hasNext()) {
                    arrayList2.add(itKeys.next());
                }
                jSONObject2 = new JSONObject(jSONObject, (String[]) arrayList2.toArray(new String[0]));
                Iterator<String> itKeys2 = jSONObjectOptJSONObject.keys();
                while (itKeys2.hasNext()) {
                    String next = itKeys2.next();
                    jSONObject2.put(next, jSONObjectOptJSONObject.get(next));
                }
                jSONObject2.remove("extendedStatus");
            } catch (JSONException unused) {
                jSONObject2 = jSONObject;
            }
        } else {
            jSONObject2 = jSONObject;
        }
        long j = jSONObject2.getLong("mediaSessionId");
        int i18 = 1;
        if (j != this.f10464b) {
            this.f10464b = j;
            i11 = 1;
        } else {
            i11 = 0;
        }
        if (jSONObject2.has("playerState")) {
            String string = jSONObject2.getString("playerState");
            if (string.equals("IDLE")) {
                i16 = 1;
            } else if (string.equals("PLAYING")) {
                i16 = 2;
            } else if (string.equals("PAUSED")) {
                i16 = 3;
            } else if (string.equals("BUFFERING")) {
                i16 = 4;
            } else {
                i16 = string.equals("LOADING") ? 5 : 0;
            }
            if (i16 != this.f10467e) {
                this.f10467e = i16;
                i11 |= 2;
            }
            if (i16 == 1 && jSONObject2.has("idleReason")) {
                String string2 = jSONObject2.getString("idleReason");
                if (string2.equals("CANCELLED")) {
                    i17 = 2;
                } else if (string2.equals("INTERRUPTED")) {
                    i17 = 3;
                } else if (string2.equals("FINISHED")) {
                    i17 = 1;
                } else {
                    i17 = string2.equals("ERROR") ? 4 : 0;
                }
                if (i17 != this.f10468f) {
                    this.f10468f = i17;
                    i11 |= 2;
                }
            }
        }
        if (jSONObject2.has("playbackRate")) {
            double d11 = jSONObject2.getDouble("playbackRate");
            if (this.f10466d != d11) {
                this.f10466d = d11;
                i11 |= 2;
            }
        }
        double d12 = 1000.0d;
        if (jSONObject2.has("currentTime")) {
            double d13 = jSONObject2.getDouble("currentTime");
            Pattern pattern = a.f29669a;
            long j10 = (long) (d13 * 1000.0d);
            if (j10 != this.f10469g) {
                this.f10469g = j10;
                i11 |= 2;
            }
            i11 |= 128;
        }
        if (jSONObject2.has("supportedMediaCommands")) {
            long j11 = jSONObject2.getLong("supportedMediaCommands");
            if (j11 != this.f10470h) {
                this.f10470h = j11;
                i11 |= 2;
            }
        }
        if (jSONObject2.has("volume") && i10 == 0) {
            JSONObject jSONObject4 = jSONObject2.getJSONObject("volume");
            double d14 = jSONObject4.getDouble(AppLovinEventTypes.USER_COMPLETED_LEVEL);
            if (d14 != this.f10471i) {
                this.f10471i = d14;
                i11 |= 2;
            }
            boolean z11 = jSONObject4.getBoolean(av.aw);
            if (z11 != this.j) {
                this.j = z11;
                i11 |= 2;
            }
        }
        JSONArray jSONArray2 = jSONObject2.has("activeTrackIds") ? jSONObject2.getJSONArray("activeTrackIds") : null;
        Pattern pattern2 = a.f29669a;
        if (jSONArray2 == null) {
            jArr = null;
        } else {
            jArr = new long[jSONArray2.length()];
            for (int i19 = 0; i19 < jSONArray2.length(); i19++) {
                jArr[i19] = jSONArray2.getLong(i19);
            }
        }
        if (jArr != null) {
            long[] jArr2 = this.f10472k;
            if (jArr2 == null || jArr2.length != jArr.length) {
                this.f10472k = jArr;
                i11 |= 2;
                break;
            }
            for (int i20 = 0; i20 < jArr.length; i20++) {
                if (this.f10472k[i20] != jArr[i20]) {
                    this.f10472k = jArr;
                    i11 |= 2;
                    break;
                }
            }
        } else if (this.f10472k != null) {
            this.f10472k = jArr;
            i11 |= 2;
            break;
        }
        if (jSONObject2.has(av.f13216t)) {
            this.f10476o = jSONObject2.getJSONObject(av.f13216t);
            this.f10475n = null;
            i11 |= 2;
        }
        if (jSONObject2.has("media")) {
            JSONObject jSONObject5 = jSONObject2.getJSONObject("media");
            MediaInfo mediaInfo3 = new MediaInfo(jSONObject5);
            MediaInfo mediaInfo4 = this.f10463a;
            if (mediaInfo4 == null || !mediaInfo4.equals(mediaInfo3)) {
                this.f10463a = mediaInfo3;
                i11 |= 2;
            }
            if (jSONObject5.has("metadata")) {
                i11 |= 4;
            }
        }
        if (jSONObject2.has("currentItemId") && this.f10465c != (i15 = jSONObject2.getInt("currentItemId"))) {
            this.f10465c = i15;
            i11 |= 2;
        }
        int iOptInt = jSONObject2.optInt("preloadedItemId", 0);
        if (this.f10474m != iOptInt) {
            this.f10474m = iOptInt;
            i11 |= 16;
        }
        int iOptInt2 = jSONObject2.optInt("loadingItemId", 0);
        if (this.f10473l != iOptInt2) {
            this.f10473l = iOptInt2;
            i11 |= 2;
        }
        MediaInfo mediaInfo5 = this.f10463a;
        int i21 = mediaInfo5 == null ? -1 : mediaInfo5.f10398b;
        int i22 = this.f10467e;
        int i23 = this.f10468f;
        int i24 = this.f10473l;
        SparseArray<Integer> sparseArray2 = this.f10483w;
        ArrayList arrayList3 = this.f10478q;
        if (i22 != 1) {
            if (jSONObject2.has("repeatMode")) {
                numA = p7.a.a(jSONObject2.getString("repeatMode"));
                if (numA == null) {
                    iIntValue = this.f10477p;
                } else {
                    iIntValue = numA.intValue();
                }
                if (this.f10477p != iIntValue) {
                    this.f10477p = iIntValue;
                    zF = true;
                } else {
                    zF = false;
                }
            } else {
                zF = false;
            }
            if (jSONObject2.has("items")) {
                jSONArray = jSONObject2.getJSONArray("items");
                length = jSONArray.length();
                sparseArray = new SparseArray();
                i12 = 0;
                while (i12 < length) {
                    sparseArray.put(i12, Integer.valueOf(jSONArray.getJSONObject(i12).getInt("itemId")));
                    i12++;
                    d12 = d12;
                }
                d10 = d12;
                arrayList = new ArrayList();
                for (i13 = 0; i13 < length; i13++) {
                    num = (Integer) sparseArray.get(i13);
                    jSONObject3 = jSONArray.getJSONObject(i13);
                    mediaQueueItemG = g(num.intValue());
                    if (mediaQueueItemG != null) {
                        zF |= mediaQueueItemG.f(jSONObject3);
                        arrayList.add(mediaQueueItemG);
                        if (i13 != sparseArray2.get(num.intValue()).intValue()) {
                        }
                    } else if (num.intValue() == this.f10465c) {
                        arrayList.add(new MediaQueueItem(jSONObject3));
                    } else {
                        arrayList.add(new MediaQueueItem(jSONObject3));
                    }
                    zF = true;
                }
                if (arrayList3.size() != length) {
                    z10 = false;
                } else {
                    z10 = true;
                }
                zF |= !z10;
                j(arrayList);
            } else {
                d10 = 1000.0d;
            }
            if (zF) {
                i11 |= 8;
            }
            i14 = i11;
        } else if (i23 == 1) {
            if (i24 != 0) {
                this.f10465c = 0;
                this.f10473l = 0;
                this.f10474m = 0;
                if (arrayList3.isEmpty()) {
                    d10 = 1000.0d;
                } else {
                    this.f10477p = 0;
                    arrayList3.clear();
                    sparseArray2.clear();
                    i14 = i11 | 8;
                    d10 = 1000.0d;
                }
            } else {
                if (jSONObject2.has("repeatMode")) {
                    zF = false;
                } else {
                    numA = p7.a.a(jSONObject2.getString("repeatMode"));
                    if (numA == null) {
                        iIntValue = this.f10477p;
                    } else {
                        iIntValue = numA.intValue();
                    }
                    if (this.f10477p != iIntValue) {
                        this.f10477p = iIntValue;
                        zF = true;
                    } else {
                        zF = false;
                    }
                }
                if (jSONObject2.has("items")) {
                    jSONArray = jSONObject2.getJSONArray("items");
                    length = jSONArray.length();
                    sparseArray = new SparseArray();
                    i12 = 0;
                    while (i12 < length) {
                        sparseArray.put(i12, Integer.valueOf(jSONArray.getJSONObject(i12).getInt("itemId")));
                        i12++;
                        d12 = d12;
                    }
                    d10 = d12;
                    arrayList = new ArrayList();
                    while (i13 < length) {
                        num = (Integer) sparseArray.get(i13);
                        jSONObject3 = jSONArray.getJSONObject(i13);
                        mediaQueueItemG = g(num.intValue());
                        if (mediaQueueItemG != null) {
                            zF |= mediaQueueItemG.f(jSONObject3);
                            arrayList.add(mediaQueueItemG);
                            if (i13 != sparseArray2.get(num.intValue()).intValue()) {
                            }
                        } else if (num.intValue() == this.f10465c || (mediaInfo = this.f10463a) == null) {
                            arrayList.add(new MediaQueueItem(jSONObject3));
                        } else {
                            MediaQueueItem mediaQueueItemA = new MediaQueueItem.a(mediaInfo).a();
                            mediaQueueItemA.f(jSONObject3);
                            arrayList.add(mediaQueueItemA);
                        }
                        zF = true;
                    }
                    if (arrayList3.size() != length) {
                        z10 = false;
                    } else {
                        z10 = true;
                    }
                    zF |= !z10;
                    j(arrayList);
                } else {
                    d10 = 1000.0d;
                }
                if (zF) {
                    i11 |= 8;
                }
            }
            i14 = i11;
        } else {
            if (i23 == 2) {
                if (i21 == 2) {
                    if (jSONObject2.has("repeatMode")) {
                        zF = false;
                    } else {
                        numA = p7.a.a(jSONObject2.getString("repeatMode"));
                        if (numA == null) {
                            iIntValue = this.f10477p;
                        } else {
                            iIntValue = numA.intValue();
                        }
                        if (this.f10477p != iIntValue) {
                            this.f10477p = iIntValue;
                            zF = true;
                        } else {
                            zF = false;
                        }
                    }
                    if (jSONObject2.has("items")) {
                        jSONArray = jSONObject2.getJSONArray("items");
                        length = jSONArray.length();
                        sparseArray = new SparseArray();
                        i12 = 0;
                        while (i12 < length) {
                            sparseArray.put(i12, Integer.valueOf(jSONArray.getJSONObject(i12).getInt("itemId")));
                            i12++;
                            d12 = d12;
                        }
                        d10 = d12;
                        arrayList = new ArrayList();
                        while (i13 < length) {
                            num = (Integer) sparseArray.get(i13);
                            jSONObject3 = jSONArray.getJSONObject(i13);
                            mediaQueueItemG = g(num.intValue());
                            if (mediaQueueItemG != null) {
                                zF |= mediaQueueItemG.f(jSONObject3);
                                arrayList.add(mediaQueueItemG);
                                if (i13 != sparseArray2.get(num.intValue()).intValue()) {
                                }
                            } else if (num.intValue() == this.f10465c) {
                                arrayList.add(new MediaQueueItem(jSONObject3));
                            } else {
                                arrayList.add(new MediaQueueItem(jSONObject3));
                            }
                            zF = true;
                        }
                        if (arrayList3.size() != length) {
                            z10 = false;
                        } else {
                            z10 = true;
                        }
                        zF |= !z10;
                        j(arrayList);
                    } else {
                        d10 = 1000.0d;
                    }
                    if (zF) {
                        i11 |= 8;
                    }
                }
                i14 = i11;
            } else if (i23 == 3) {
                if (i24 != 0) {
                    if (jSONObject2.has("repeatMode")) {
                        zF = false;
                    } else {
                        numA = p7.a.a(jSONObject2.getString("repeatMode"));
                        if (numA == null) {
                            iIntValue = this.f10477p;
                        } else {
                            iIntValue = numA.intValue();
                        }
                        if (this.f10477p != iIntValue) {
                            this.f10477p = iIntValue;
                            zF = true;
                        } else {
                            zF = false;
                        }
                    }
                    if (jSONObject2.has("items")) {
                        jSONArray = jSONObject2.getJSONArray("items");
                        length = jSONArray.length();
                        sparseArray = new SparseArray();
                        i12 = 0;
                        while (i12 < length) {
                            sparseArray.put(i12, Integer.valueOf(jSONArray.getJSONObject(i12).getInt("itemId")));
                            i12++;
                            d12 = d12;
                        }
                        d10 = d12;
                        arrayList = new ArrayList();
                        while (i13 < length) {
                            num = (Integer) sparseArray.get(i13);
                            jSONObject3 = jSONArray.getJSONObject(i13);
                            mediaQueueItemG = g(num.intValue());
                            if (mediaQueueItemG != null) {
                                zF |= mediaQueueItemG.f(jSONObject3);
                                arrayList.add(mediaQueueItemG);
                                if (i13 != sparseArray2.get(num.intValue()).intValue()) {
                                }
                            } else if (num.intValue() == this.f10465c) {
                                arrayList.add(new MediaQueueItem(jSONObject3));
                            } else {
                                arrayList.add(new MediaQueueItem(jSONObject3));
                            }
                            zF = true;
                        }
                        if (arrayList3.size() != length) {
                            z10 = false;
                        } else {
                            z10 = true;
                        }
                        zF |= !z10;
                        j(arrayList);
                    } else {
                        d10 = 1000.0d;
                    }
                    if (zF) {
                        i11 |= 8;
                    }
                }
                i14 = i11;
            }
            this.f10465c = 0;
            this.f10473l = 0;
            this.f10474m = 0;
            if (arrayList3.isEmpty()) {
                this.f10477p = 0;
                arrayList3.clear();
                sparseArray2.clear();
                i14 = i11 | 8;
                d10 = 1000.0d;
            } else {
                d10 = 1000.0d;
                i14 = i11;
            }
        }
        JSONObject jSONObjectOptJSONObject2 = jSONObject2.optJSONObject("breakStatus");
        Parcelable.Creator<AdBreakStatus> creator = AdBreakStatus.CREATOR;
        if (jSONObjectOptJSONObject2 != null && jSONObjectOptJSONObject2.has("currentBreakTime") && jSONObjectOptJSONObject2.has("currentBreakClipTime")) {
            try {
                long j12 = jSONObjectOptJSONObject2.getLong("currentBreakTime");
                Pattern pattern3 = a.f29669a;
                long j13 = j12 * 1000;
                long j14 = jSONObjectOptJSONObject2.getLong("currentBreakClipTime") * 1000;
                String strA = a.a(jSONObjectOptJSONObject2, "breakId");
                String strA2 = a.a(jSONObjectOptJSONObject2, "breakClipId");
                long jOptLong = jSONObjectOptJSONObject2.optLong("whenSkippable", -1L);
                if (jOptLong != -1) {
                    jOptLong *= 1000;
                }
                adBreakStatus = new AdBreakStatus(j13, j14, strA, strA2, jOptLong);
            } catch (JSONException e10) {
                o7.b bVar = AdBreakStatus.f10350f;
                Log.e(bVar.f29671a, bVar.d("Error while creating an AdBreakClipInfo from JSON", new Object[0]), e10);
                adBreakStatus = null;
            }
        } else {
            adBreakStatus = null;
        }
        AdBreakStatus adBreakStatus2 = this.f10480s;
        if ((adBreakStatus2 == null && adBreakStatus != null) || (adBreakStatus2 != null && !adBreakStatus2.equals(adBreakStatus))) {
            this.f10479r = (adBreakStatus == null || (adBreakStatus.f10353c == null && adBreakStatus.f10354d == null)) ? false : true;
            this.f10480s = adBreakStatus;
            i14 |= 32;
        }
        JSONObject jSONObjectOptJSONObject3 = jSONObject2.optJSONObject("videoInfo");
        o7.b bVar2 = VideoInfo.f10510d;
        if (jSONObjectOptJSONObject3 == null) {
            videoInfo = null;
        } else {
            try {
                String string3 = jSONObjectOptJSONObject3.getString("hdrType");
                int iHashCode = string3.hashCode();
                if (iHashCode != 3218) {
                    if (iHashCode != 103158) {
                        if (iHashCode != 113729) {
                            if (iHashCode == 99136405 && string3.equals("hdr10")) {
                                i18 = 2;
                            } else {
                                bVar2.a("Unknown HDR type: %s", string3);
                                i18 = 0;
                            }
                        } else if (!string3.equals("sdr")) {
                            bVar2.a("Unknown HDR type: %s", string3);
                            i18 = 0;
                        }
                    } else if (string3.equals("hdr")) {
                        i18 = 4;
                    } else {
                        bVar2.a("Unknown HDR type: %s", string3);
                        i18 = 0;
                    }
                } else if (string3.equals("dv")) {
                    i18 = 3;
                } else {
                    bVar2.a("Unknown HDR type: %s", string3);
                    i18 = 0;
                }
                videoInfo = new VideoInfo(jSONObjectOptJSONObject3.getInt("width"), jSONObjectOptJSONObject3.getInt("height"), i18);
            } catch (JSONException unused2) {
                bVar2.b("Error while creating a VideoInfo instance from JSON", new Object[0]);
                videoInfo = null;
            }
        }
        VideoInfo videoInfo2 = this.f10481t;
        if ((videoInfo2 == null && videoInfo != null) || (videoInfo2 != null && !videoInfo2.equals(videoInfo))) {
            this.f10481t = videoInfo;
            i14 |= 64;
        }
        if (jSONObject2.has("breakInfo") && (mediaInfo2 = this.f10463a) != null) {
            mediaInfo2.g(jSONObject2.getJSONObject("breakInfo"));
            i14 |= 2;
        }
        if (jSONObject2.has("queueData")) {
            MediaQueueData.a aVar = new MediaQueueData.a();
            aVar.b(jSONObject2.getJSONObject("queueData"));
            this.f10482v = aVar.a();
        }
        if (!jSONObject2.has("liveSeekableRange")) {
            if (this.u != null) {
                i14 |= 2;
            }
            this.u = null;
            return i14;
        }
        JSONObject jSONObjectOptJSONObject4 = jSONObject2.optJSONObject("liveSeekableRange");
        Parcelable.Creator<MediaLiveSeekableRange> creator2 = MediaLiveSeekableRange.CREATOR;
        if (jSONObjectOptJSONObject4 != null && jSONObjectOptJSONObject4.has("start") && jSONObjectOptJSONObject4.has("end")) {
            try {
                double d15 = jSONObjectOptJSONObject4.getDouble("start");
                Pattern pattern4 = a.f29669a;
                mediaLiveSeekableRange = new MediaLiveSeekableRange((long) (d15 * d10), (long) (jSONObjectOptJSONObject4.getDouble("end") * d10), jSONObjectOptJSONObject4.optBoolean("isMovingWindow"), jSONObjectOptJSONObject4.optBoolean("isLiveDone"));
            } catch (JSONException unused3) {
                o7.b bVar3 = MediaLiveSeekableRange.f10416e;
                Log.e(bVar3.f29671a, bVar3.d("Ignoring Malformed MediaLiveSeekableRange: ".concat(jSONObjectOptJSONObject4.toString()), new Object[0]));
                mediaLiveSeekableRange = null;
            }
        } else {
            mediaLiveSeekableRange = null;
        }
        this.u = mediaLiveSeekableRange;
        return i14 | 2;
    }

    public final void j(List<MediaQueueItem> list) {
        ArrayList arrayList = this.f10478q;
        arrayList.clear();
        SparseArray<Integer> sparseArray = this.f10483w;
        sparseArray.clear();
        if (list != null) {
            for (int i10 = 0; i10 < list.size(); i10++) {
                MediaQueueItem mediaQueueItem = list.get(i10);
                arrayList.add(mediaQueueItem);
                sparseArray.put(mediaQueueItem.f10454b, Integer.valueOf(i10));
            }
        }
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(@RecentlyNonNull Parcel parcel, int i10) {
        JSONObject jSONObject = this.f10476o;
        this.f10475n = jSONObject == null ? null : jSONObject.toString();
        int iA = h.A(parcel, 20293);
        h.v(parcel, 2, this.f10463a, i10);
        long j = this.f10464b;
        h.C(parcel, 3, 8);
        parcel.writeLong(j);
        int i11 = this.f10465c;
        h.C(parcel, 4, 4);
        parcel.writeInt(i11);
        double d10 = this.f10466d;
        h.C(parcel, 5, 8);
        parcel.writeDouble(d10);
        int i12 = this.f10467e;
        h.C(parcel, 6, 4);
        parcel.writeInt(i12);
        int i13 = this.f10468f;
        h.C(parcel, 7, 4);
        parcel.writeInt(i13);
        long j10 = this.f10469g;
        h.C(parcel, 8, 8);
        parcel.writeLong(j10);
        long j11 = this.f10470h;
        h.C(parcel, 9, 8);
        parcel.writeLong(j11);
        double d11 = this.f10471i;
        h.C(parcel, 10, 8);
        parcel.writeDouble(d11);
        boolean z10 = this.j;
        h.C(parcel, 11, 4);
        parcel.writeInt(z10 ? 1 : 0);
        h.u(parcel, 12, this.f10472k);
        int i14 = this.f10473l;
        h.C(parcel, 13, 4);
        parcel.writeInt(i14);
        int i15 = this.f10474m;
        h.C(parcel, 14, 4);
        parcel.writeInt(i15);
        h.w(parcel, 15, this.f10475n);
        int i16 = this.f10477p;
        h.C(parcel, 16, 4);
        parcel.writeInt(i16);
        h.z(parcel, 17, this.f10478q);
        boolean z11 = this.f10479r;
        h.C(parcel, 18, 4);
        parcel.writeInt(z11 ? 1 : 0);
        h.v(parcel, 19, this.f10480s, i10);
        h.v(parcel, 20, this.f10481t, i10);
        h.v(parcel, 21, this.u, i10);
        h.v(parcel, 22, this.f10482v, i10);
        h.B(parcel, iA);
    }
}
