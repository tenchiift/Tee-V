package com.google.android.gms.cast;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import androidx.annotation.RecentlyNonNull;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import com.huawei.openalliance.ad.constant.w;
import i7.m0;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Arrays;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import p7.b;
import t7.f;

/* JADX INFO: loaded from: classes.dex */
public class MediaQueueData extends AbstractSafeParcelable {

    @RecentlyNonNull
    public static final Parcelable.Creator<MediaQueueData> CREATOR = new m0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public String f10443a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f10444b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f10445c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public String f10446d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public MediaQueueContainerMetadata f10447e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f10448f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public ArrayList f10449g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f10450h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f10451i;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final MediaQueueData f10452a;

        public a() {
            MediaQueueData mediaQueueData = new MediaQueueData();
            mediaQueueData.f();
            this.f10452a = mediaQueueData;
        }

        @RecentlyNonNull
        public final MediaQueueData a() {
            MediaQueueData mediaQueueData = new MediaQueueData();
            MediaQueueData mediaQueueData2 = this.f10452a;
            mediaQueueData.f10443a = mediaQueueData2.f10443a;
            mediaQueueData.f10444b = mediaQueueData2.f10444b;
            mediaQueueData.f10445c = mediaQueueData2.f10445c;
            mediaQueueData.f10446d = mediaQueueData2.f10446d;
            mediaQueueData.f10447e = mediaQueueData2.f10447e;
            mediaQueueData.f10448f = mediaQueueData2.f10448f;
            mediaQueueData.f10449g = mediaQueueData2.f10449g;
            mediaQueueData.f10450h = mediaQueueData2.f10450h;
            mediaQueueData.f10451i = mediaQueueData2.f10451i;
            return mediaQueueData;
        }

        /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
        @RecentlyNonNull
        public final void b(@RecentlyNonNull JSONObject jSONObject) {
            int i10;
            MediaQueueData mediaQueueData = this.f10452a;
            mediaQueueData.f();
            if (jSONObject == null) {
                return;
            }
            mediaQueueData.f10443a = o7.a.a(jSONObject, "id");
            mediaQueueData.f10444b = o7.a.a(jSONObject, "entity");
            String strOptString = jSONObject.optString("queueType");
            switch (strOptString.hashCode()) {
                case -1803151310:
                    if (strOptString.equals("PODCAST_SERIES")) {
                        i10 = 5;
                        mediaQueueData.f10445c = i10;
                    }
                    break;
                case -1758903120:
                    if (strOptString.equals("RADIO_STATION")) {
                        i10 = 4;
                        mediaQueueData.f10445c = i10;
                    }
                    break;
                case -1632865838:
                    if (strOptString.equals("PLAYLIST")) {
                        i10 = 2;
                        mediaQueueData.f10445c = i10;
                    }
                    break;
                case -1319760993:
                    if (strOptString.equals("AUDIOBOOK")) {
                        i10 = 3;
                        mediaQueueData.f10445c = i10;
                    }
                    break;
                case -1088524588:
                    if (strOptString.equals("TV_SERIES")) {
                        i10 = 6;
                        mediaQueueData.f10445c = i10;
                    }
                    break;
                case 62359119:
                    if (strOptString.equals("ALBUM")) {
                        mediaQueueData.f10445c = 1;
                    }
                    break;
                case 73549584:
                    if (strOptString.equals("MOVIE")) {
                        i10 = 9;
                        mediaQueueData.f10445c = i10;
                    }
                    break;
                case 393100598:
                    if (strOptString.equals("VIDEO_PLAYLIST")) {
                        i10 = 7;
                        mediaQueueData.f10445c = i10;
                    }
                    break;
                case 902303413:
                    if (strOptString.equals("LIVE_TV")) {
                        i10 = 8;
                        mediaQueueData.f10445c = i10;
                    }
                    break;
            }
            mediaQueueData.f10446d = o7.a.a(jSONObject, "name");
            JSONObject jSONObjectOptJSONObject = jSONObject.has("containerMetadata") ? jSONObject.optJSONObject("containerMetadata") : null;
            if (jSONObjectOptJSONObject != null) {
                MediaQueueContainerMetadata mediaQueueContainerMetadata = new MediaQueueContainerMetadata();
                mediaQueueContainerMetadata.f10438a = 0;
                mediaQueueContainerMetadata.f10439b = null;
                mediaQueueContainerMetadata.f10440c = null;
                mediaQueueContainerMetadata.f10441d = null;
                mediaQueueContainerMetadata.f10442e = 0.0d;
                String strOptString2 = jSONObjectOptJSONObject.optString("containerType", "");
                int iHashCode = strOptString2.hashCode();
                if (iHashCode != 6924225) {
                    if (iHashCode == 828666841 && strOptString2.equals("GENERIC_CONTAINER")) {
                        mediaQueueContainerMetadata.f10438a = 0;
                    }
                } else if (strOptString2.equals("AUDIOBOOK_CONTAINER")) {
                    mediaQueueContainerMetadata.f10438a = 1;
                }
                mediaQueueContainerMetadata.f10439b = o7.a.a(jSONObjectOptJSONObject, w.ck);
                JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("sections");
                if (jSONArrayOptJSONArray != null) {
                    ArrayList arrayList = new ArrayList();
                    mediaQueueContainerMetadata.f10440c = arrayList;
                    for (int i11 = 0; i11 < jSONArrayOptJSONArray.length(); i11++) {
                        JSONObject jSONObjectOptJSONObject2 = jSONArrayOptJSONArray.optJSONObject(i11);
                        if (jSONObjectOptJSONObject2 != null) {
                            MediaMetadata mediaMetadata = new MediaMetadata();
                            mediaMetadata.i(jSONObjectOptJSONObject2);
                            arrayList.add(mediaMetadata);
                        }
                    }
                }
                JSONArray jSONArrayOptJSONArray2 = jSONObjectOptJSONObject.optJSONArray("containerImages");
                if (jSONArrayOptJSONArray2 != null) {
                    ArrayList arrayList2 = new ArrayList();
                    mediaQueueContainerMetadata.f10441d = arrayList2;
                    b.b(jSONArrayOptJSONArray2, arrayList2);
                }
                mediaQueueContainerMetadata.f10442e = jSONObjectOptJSONObject.optDouble("containerDuration", mediaQueueContainerMetadata.f10442e);
                MediaQueueContainerMetadata mediaQueueContainerMetadata2 = new MediaQueueContainerMetadata();
                mediaQueueContainerMetadata2.f10438a = mediaQueueContainerMetadata.f10438a;
                mediaQueueContainerMetadata2.f10439b = mediaQueueContainerMetadata.f10439b;
                mediaQueueContainerMetadata2.f10440c = mediaQueueContainerMetadata.f10440c;
                mediaQueueContainerMetadata2.f10441d = mediaQueueContainerMetadata.f10441d;
                mediaQueueContainerMetadata2.f10442e = mediaQueueContainerMetadata.f10442e;
                mediaQueueData.f10447e = mediaQueueContainerMetadata2;
            }
            Integer numA = p7.a.a(jSONObject.optString("repeatMode"));
            if (numA != null) {
                mediaQueueData.f10448f = numA.intValue();
            }
            JSONArray jSONArrayOptJSONArray3 = jSONObject.optJSONArray("items");
            if (jSONArrayOptJSONArray3 != null) {
                ArrayList arrayList3 = new ArrayList();
                mediaQueueData.f10449g = arrayList3;
                for (int i12 = 0; i12 < jSONArrayOptJSONArray3.length(); i12++) {
                    JSONObject jSONObjectOptJSONObject3 = jSONArrayOptJSONArray3.optJSONObject(i12);
                    if (jSONObjectOptJSONObject3 != null) {
                        try {
                            arrayList3.add(new MediaQueueItem(jSONObjectOptJSONObject3));
                        } catch (JSONException unused) {
                        }
                    }
                }
            }
            mediaQueueData.f10450h = jSONObject.optInt("startIndex", mediaQueueData.f10450h);
            if (jSONObject.has("startTime")) {
                mediaQueueData.f10451i = (long) (jSONObject.optDouble("startTime", mediaQueueData.f10451i) * 1000.0d);
            }
        }
    }

    private MediaQueueData() {
        f();
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof MediaQueueData)) {
            return false;
        }
        MediaQueueData mediaQueueData = (MediaQueueData) obj;
        return TextUtils.equals(this.f10443a, mediaQueueData.f10443a) && TextUtils.equals(this.f10444b, mediaQueueData.f10444b) && this.f10445c == mediaQueueData.f10445c && TextUtils.equals(this.f10446d, mediaQueueData.f10446d) && f.a(this.f10447e, mediaQueueData.f10447e) && this.f10448f == mediaQueueData.f10448f && f.a(this.f10449g, mediaQueueData.f10449g) && this.f10450h == mediaQueueData.f10450h && this.f10451i == mediaQueueData.f10451i;
    }

    public final void f() {
        this.f10443a = null;
        this.f10444b = null;
        this.f10445c = 0;
        this.f10446d = null;
        this.f10448f = 0;
        this.f10449g = null;
        this.f10450h = 0;
        this.f10451i = -1L;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.f10443a, this.f10444b, Integer.valueOf(this.f10445c), this.f10446d, this.f10447e, Integer.valueOf(this.f10448f), this.f10449g, Integer.valueOf(this.f10450h), Long.valueOf(this.f10451i)});
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(@RecentlyNonNull Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.w(parcel, 2, this.f10443a);
        h.w(parcel, 3, this.f10444b);
        int i11 = this.f10445c;
        h.C(parcel, 4, 4);
        parcel.writeInt(i11);
        h.w(parcel, 5, this.f10446d);
        h.v(parcel, 6, this.f10447e, i10);
        int i12 = this.f10448f;
        h.C(parcel, 7, 4);
        parcel.writeInt(i12);
        ArrayList arrayList = this.f10449g;
        h.z(parcel, 8, arrayList == null ? null : DesugarCollections.unmodifiableList(arrayList));
        int i13 = this.f10450h;
        h.C(parcel, 9, 4);
        parcel.writeInt(i13);
        long j = this.f10451i;
        h.C(parcel, 10, 8);
        parcel.writeLong(j);
        h.B(parcel, iA);
    }
}
