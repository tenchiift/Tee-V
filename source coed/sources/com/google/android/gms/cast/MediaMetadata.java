package com.google.android.gms.cast;

import a1.h;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import androidx.annotation.RecentlyNonNull;
import androidx.annotation.RecentlyNullable;
import androidx.transition.j;
import com.google.android.gms.common.images.WebImage;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import com.huawei.openalliance.ad.constant.av;
import com.huawei.openalliance.ad.constant.w;
import i7.i0;
import i7.k0;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.regex.Pattern;
import o7.a;
import o7.b;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class MediaMetadata extends AbstractSafeParcelable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final i0 f10434e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List<WebImage> f10435a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Bundle f10436b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f10437c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final String[] f10433d = {"none", "String", "int", "double", "ISO-8601 date String", "Time in milliseconds as long"};

    @RecentlyNonNull
    public static final Parcelable.Creator<MediaMetadata> CREATOR = new k0();

    static {
        i0 i0Var = new i0();
        i0Var.a(4, "com.google.android.gms.cast.metadata.CREATION_DATE", "creationDateTime");
        i0Var.a(4, "com.google.android.gms.cast.metadata.RELEASE_DATE", "releaseDate");
        i0Var.a(4, "com.google.android.gms.cast.metadata.BROADCAST_DATE", "originalAirdate");
        i0Var.a(1, "com.google.android.gms.cast.metadata.TITLE", w.ck);
        i0Var.a(1, "com.google.android.gms.cast.metadata.SUBTITLE", "subtitle");
        i0Var.a(1, "com.google.android.gms.cast.metadata.ARTIST", "artist");
        i0Var.a(1, "com.google.android.gms.cast.metadata.ALBUM_ARTIST", "albumArtist");
        i0Var.a(1, "com.google.android.gms.cast.metadata.ALBUM_TITLE", "albumName");
        i0Var.a(1, "com.google.android.gms.cast.metadata.COMPOSER", "composer");
        i0Var.a(2, "com.google.android.gms.cast.metadata.DISC_NUMBER", "discNumber");
        i0Var.a(2, "com.google.android.gms.cast.metadata.TRACK_NUMBER", "trackNumber");
        i0Var.a(2, "com.google.android.gms.cast.metadata.SEASON_NUMBER", "season");
        i0Var.a(2, "com.google.android.gms.cast.metadata.EPISODE_NUMBER", "episode");
        i0Var.a(1, "com.google.android.gms.cast.metadata.SERIES_TITLE", "seriesTitle");
        i0Var.a(1, "com.google.android.gms.cast.metadata.STUDIO", "studio");
        i0Var.a(2, "com.google.android.gms.cast.metadata.WIDTH", "width");
        i0Var.a(2, "com.google.android.gms.cast.metadata.HEIGHT", "height");
        i0Var.a(1, "com.google.android.gms.cast.metadata.LOCATION_NAME", av.at);
        i0Var.a(3, "com.google.android.gms.cast.metadata.LOCATION_LATITUDE", av.au);
        i0Var.a(3, "com.google.android.gms.cast.metadata.LOCATION_LONGITUDE", av.av);
        i0Var.a(5, "com.google.android.gms.cast.metadata.SECTION_DURATION", "sectionDuration");
        i0Var.a(5, "com.google.android.gms.cast.metadata.SECTION_START_TIME_IN_MEDIA", "sectionStartTimeInMedia");
        i0Var.a(5, "com.google.android.gms.cast.metadata.SECTION_START_ABSOLUTE_TIME", "sectionStartAbsoluteTime");
        i0Var.a(5, "com.google.android.gms.cast.metadata.SECTION_START_TIME_IN_CONTAINER", "sectionStartTimeInContainer");
        i0Var.a(2, "com.google.android.gms.cast.metadata.QUEUE_ITEM_ID", "queueItemId");
        i0Var.a(1, "com.google.android.gms.cast.metadata.BOOK_TITLE", "bookTitle");
        i0Var.a(2, "com.google.android.gms.cast.metadata.CHAPTER_NUMBER", "chapterNumber");
        i0Var.a(1, "com.google.android.gms.cast.metadata.CHAPTER_TITLE", "chapterTitle");
        f10434e = i0Var;
    }

    public MediaMetadata() {
        this(0);
    }

    public MediaMetadata(int i10) {
        this(new ArrayList(), new Bundle(), i10);
    }

    public MediaMetadata(ArrayList arrayList, Bundle bundle, int i10) {
        this.f10435a = arrayList;
        this.f10436b = bundle;
        this.f10437c = i10;
    }

    public static void g(int i10, @RecentlyNonNull String str) throws IllegalArgumentException {
        if (TextUtils.isEmpty(str)) {
            throw new IllegalArgumentException("null and empty keys are not allowed");
        }
        Integer num = (Integer) f10434e.f24450c.get(str);
        int iIntValue = num != null ? num.intValue() : 0;
        if (iIntValue == i10 || iIntValue == 0) {
            return;
        }
        String str2 = f10433d[i10];
        throw new IllegalArgumentException(j.g(new StringBuilder(str.length() + 21 + String.valueOf(str2).length()), "Value for ", str, " must be a ", str2));
    }

    public static boolean j(Bundle bundle, Bundle bundle2) {
        if (bundle.size() != bundle2.size()) {
            return false;
        }
        for (String str : bundle.keySet()) {
            Object obj = bundle.get(str);
            Object obj2 = bundle2.get(str);
            if ((obj instanceof Bundle) && (obj2 instanceof Bundle) && !j((Bundle) obj, (Bundle) obj2)) {
                return false;
            }
            if (obj == null) {
                if (obj2 != null || !bundle2.containsKey(str)) {
                    return false;
                }
            } else if (!obj.equals(obj2)) {
                return false;
            }
        }
        return true;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof MediaMetadata)) {
            return false;
        }
        MediaMetadata mediaMetadata = (MediaMetadata) obj;
        return j(this.f10436b, mediaMetadata.f10436b) && this.f10435a.equals(mediaMetadata.f10435a);
    }

    @RecentlyNullable
    public final String f(@RecentlyNonNull String str) {
        g(1, str);
        return this.f10436b.getString(str);
    }

    @RecentlyNonNull
    public final JSONObject h() {
        Bundle bundle;
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("metadataType", this.f10437c);
        } catch (JSONException unused) {
        }
        b bVar = p7.b.f30873a;
        List<WebImage> list = this.f10435a;
        list.getClass();
        JSONArray jSONArray = new JSONArray();
        for (WebImage webImage : list) {
            webImage.getClass();
            JSONObject jSONObject2 = new JSONObject();
            try {
                jSONObject2.put("url", webImage.f10805b.toString());
                jSONObject2.put("width", webImage.f10806c);
                jSONObject2.put("height", webImage.f10807d);
            } catch (JSONException unused2) {
            }
            jSONArray.put(jSONObject2);
        }
        if (jSONArray.length() != 0) {
            try {
                jSONObject.put("images", jSONArray);
            } catch (JSONException unused3) {
            }
        }
        ArrayList arrayList = new ArrayList();
        int i10 = this.f10437c;
        if (i10 == 0) {
            Collections.addAll(arrayList, "com.google.android.gms.cast.metadata.TITLE", "com.google.android.gms.cast.metadata.ARTIST", "com.google.android.gms.cast.metadata.SUBTITLE", "com.google.android.gms.cast.metadata.RELEASE_DATE");
        } else if (i10 == 1) {
            Collections.addAll(arrayList, "com.google.android.gms.cast.metadata.TITLE", "com.google.android.gms.cast.metadata.STUDIO", "com.google.android.gms.cast.metadata.SUBTITLE", "com.google.android.gms.cast.metadata.RELEASE_DATE");
        } else if (i10 == 2) {
            Collections.addAll(arrayList, "com.google.android.gms.cast.metadata.TITLE", "com.google.android.gms.cast.metadata.SERIES_TITLE", "com.google.android.gms.cast.metadata.SEASON_NUMBER", "com.google.android.gms.cast.metadata.EPISODE_NUMBER", "com.google.android.gms.cast.metadata.BROADCAST_DATE");
        } else if (i10 == 3) {
            Collections.addAll(arrayList, "com.google.android.gms.cast.metadata.TITLE", "com.google.android.gms.cast.metadata.ARTIST", "com.google.android.gms.cast.metadata.ALBUM_TITLE", "com.google.android.gms.cast.metadata.ALBUM_ARTIST", "com.google.android.gms.cast.metadata.COMPOSER", "com.google.android.gms.cast.metadata.TRACK_NUMBER", "com.google.android.gms.cast.metadata.DISC_NUMBER", "com.google.android.gms.cast.metadata.RELEASE_DATE");
        } else if (i10 == 4) {
            Collections.addAll(arrayList, "com.google.android.gms.cast.metadata.TITLE", "com.google.android.gms.cast.metadata.ARTIST", "com.google.android.gms.cast.metadata.LOCATION_NAME", "com.google.android.gms.cast.metadata.LOCATION_LATITUDE", "com.google.android.gms.cast.metadata.LOCATION_LONGITUDE", "com.google.android.gms.cast.metadata.WIDTH", "com.google.android.gms.cast.metadata.HEIGHT", "com.google.android.gms.cast.metadata.CREATION_DATE");
        } else if (i10 == 5) {
            Collections.addAll(arrayList, "com.google.android.gms.cast.metadata.CHAPTER_TITLE", "com.google.android.gms.cast.metadata.CHAPTER_NUMBER", "com.google.android.gms.cast.metadata.TITLE", "com.google.android.gms.cast.metadata.BOOK_TITLE", "com.google.android.gms.cast.metadata.SUBTITLE");
        }
        Collections.addAll(arrayList, "com.google.android.gms.cast.metadata.SECTION_DURATION", "com.google.android.gms.cast.metadata.SECTION_START_TIME_IN_MEDIA", "com.google.android.gms.cast.metadata.SECTION_START_ABSOLUTE_TIME", "com.google.android.gms.cast.metadata.SECTION_START_TIME_IN_CONTAINER", "com.google.android.gms.cast.metadata.QUEUE_ITEM_ID");
        try {
            int size = arrayList.size();
            int i11 = 0;
            while (true) {
                bundle = this.f10436b;
                if (i11 >= size) {
                    break;
                }
                Object obj = arrayList.get(i11);
                i11++;
                String str = (String) obj;
                if (str != null && bundle.containsKey(str)) {
                    i0 i0Var = f10434e;
                    String str2 = (String) i0Var.f24448a.get(str);
                    if (str2 != null) {
                        Integer num = (Integer) i0Var.f24450c.get(str);
                        int iIntValue = num != null ? num.intValue() : 0;
                        if (iIntValue != 1) {
                            if (iIntValue == 2) {
                                jSONObject.put(str2, bundle.getInt(str));
                            } else if (iIntValue == 3) {
                                jSONObject.put(str2, bundle.getDouble(str));
                            } else if (iIntValue != 4) {
                                if (iIntValue == 5) {
                                    long j = bundle.getLong(str);
                                    Pattern pattern = a.f29669a;
                                    jSONObject.put(str2, j / 1000.0d);
                                }
                            }
                        }
                        jSONObject.put(str2, bundle.getString(str));
                    }
                }
            }
            for (String str3 : bundle.keySet()) {
                if (!str3.startsWith("com.google.")) {
                    Object obj2 = bundle.get(str3);
                    if (obj2 instanceof String) {
                        jSONObject.put(str3, obj2);
                    } else if (obj2 instanceof Integer) {
                        jSONObject.put(str3, obj2);
                    } else if (obj2 instanceof Double) {
                        jSONObject.put(str3, obj2);
                    }
                }
            }
        } catch (JSONException unused4) {
        }
        return jSONObject;
    }

    public final int hashCode() {
        int iHashCode = 17;
        Bundle bundle = this.f10436b;
        if (bundle != null) {
            Iterator<String> it = bundle.keySet().iterator();
            while (it.hasNext()) {
                Object obj = bundle.get(it.next());
                iHashCode = (iHashCode * 31) + (obj != null ? obj.hashCode() : 0);
            }
        }
        return this.f10435a.hashCode() + (iHashCode * 31);
    }

    public final void i(@RecentlyNonNull JSONObject jSONObject) {
        HashSet hashSet;
        Bundle bundle = this.f10436b;
        bundle.clear();
        List<WebImage> list = this.f10435a;
        list.clear();
        this.f10437c = 0;
        try {
            this.f10437c = jSONObject.getInt("metadataType");
        } catch (JSONException unused) {
        }
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("images");
        if (jSONArrayOptJSONArray != null) {
            p7.b.b(jSONArrayOptJSONArray, list);
        }
        ArrayList arrayList = new ArrayList();
        int i10 = this.f10437c;
        if (i10 == 0) {
            Collections.addAll(arrayList, "com.google.android.gms.cast.metadata.TITLE", "com.google.android.gms.cast.metadata.ARTIST", "com.google.android.gms.cast.metadata.SUBTITLE", "com.google.android.gms.cast.metadata.RELEASE_DATE");
        } else if (i10 == 1) {
            Collections.addAll(arrayList, "com.google.android.gms.cast.metadata.TITLE", "com.google.android.gms.cast.metadata.STUDIO", "com.google.android.gms.cast.metadata.SUBTITLE", "com.google.android.gms.cast.metadata.RELEASE_DATE");
        } else if (i10 == 2) {
            Collections.addAll(arrayList, "com.google.android.gms.cast.metadata.TITLE", "com.google.android.gms.cast.metadata.SERIES_TITLE", "com.google.android.gms.cast.metadata.SEASON_NUMBER", "com.google.android.gms.cast.metadata.EPISODE_NUMBER", "com.google.android.gms.cast.metadata.BROADCAST_DATE");
        } else if (i10 == 3) {
            Collections.addAll(arrayList, "com.google.android.gms.cast.metadata.TITLE", "com.google.android.gms.cast.metadata.ALBUM_TITLE", "com.google.android.gms.cast.metadata.ARTIST", "com.google.android.gms.cast.metadata.ALBUM_ARTIST", "com.google.android.gms.cast.metadata.COMPOSER", "com.google.android.gms.cast.metadata.TRACK_NUMBER", "com.google.android.gms.cast.metadata.DISC_NUMBER", "com.google.android.gms.cast.metadata.RELEASE_DATE");
        } else if (i10 == 4) {
            Collections.addAll(arrayList, "com.google.android.gms.cast.metadata.TITLE", "com.google.android.gms.cast.metadata.ARTIST", "com.google.android.gms.cast.metadata.LOCATION_NAME", "com.google.android.gms.cast.metadata.LOCATION_LATITUDE", "com.google.android.gms.cast.metadata.LOCATION_LONGITUDE", "com.google.android.gms.cast.metadata.WIDTH", "com.google.android.gms.cast.metadata.HEIGHT", "com.google.android.gms.cast.metadata.CREATION_DATE");
        } else if (i10 == 5) {
            Collections.addAll(arrayList, "com.google.android.gms.cast.metadata.CHAPTER_TITLE", "com.google.android.gms.cast.metadata.CHAPTER_NUMBER", "com.google.android.gms.cast.metadata.TITLE", "com.google.android.gms.cast.metadata.BOOK_TITLE", "com.google.android.gms.cast.metadata.SUBTITLE");
        }
        Collections.addAll(arrayList, "com.google.android.gms.cast.metadata.SECTION_DURATION", "com.google.android.gms.cast.metadata.SECTION_START_TIME_IN_MEDIA", "com.google.android.gms.cast.metadata.SECTION_START_ABSOLUTE_TIME", "com.google.android.gms.cast.metadata.SECTION_START_TIME_IN_CONTAINER", "com.google.android.gms.cast.metadata.QUEUE_ITEM_ID");
        HashSet hashSet2 = new HashSet(arrayList);
        try {
            Iterator<String> itKeys = jSONObject.keys();
            while (itKeys.hasNext()) {
                String next = itKeys.next();
                if (next != null && !"metadataType".equals(next)) {
                    i0 i0Var = f10434e;
                    String str = (String) i0Var.f24449b.get(next);
                    if (str == null) {
                        hashSet = hashSet2;
                        Object obj = jSONObject.get(next);
                        if (obj instanceof String) {
                            bundle.putString(next, (String) obj);
                        } else if (obj instanceof Integer) {
                            bundle.putInt(next, ((Integer) obj).intValue());
                        } else if (obj instanceof Double) {
                            bundle.putDouble(next, ((Double) obj).doubleValue());
                        }
                    } else if (hashSet2.contains(str)) {
                        try {
                            Object obj2 = jSONObject.get(next);
                            if (obj2 != null) {
                                Integer num = (Integer) i0Var.f24450c.get(str);
                                int iIntValue = num != null ? num.intValue() : 0;
                                if (iIntValue == 1) {
                                    hashSet = hashSet2;
                                    if (obj2 instanceof String) {
                                        bundle.putString(str, (String) obj2);
                                    }
                                } else if (iIntValue == 2) {
                                    hashSet = hashSet2;
                                    if (obj2 instanceof Integer) {
                                        bundle.putInt(str, ((Integer) obj2).intValue());
                                    }
                                } else if (iIntValue == 3) {
                                    hashSet = hashSet2;
                                    double dOptDouble = jSONObject.optDouble(next);
                                    if (!Double.isNaN(dOptDouble)) {
                                        bundle.putDouble(str, dOptDouble);
                                    }
                                } else if (iIntValue == 4) {
                                    hashSet = hashSet2;
                                    if (obj2 instanceof String) {
                                        String str2 = (String) obj2;
                                        if (p7.b.a(str2) != null) {
                                            bundle.putString(str, str2);
                                        }
                                    }
                                } else if (iIntValue == 5) {
                                    long jOptLong = jSONObject.optLong(next);
                                    Pattern pattern = a.f29669a;
                                    hashSet = hashSet2;
                                    try {
                                        bundle.putLong(str, jOptLong * 1000);
                                    } catch (JSONException unused2) {
                                    }
                                }
                            }
                        } catch (JSONException unused3) {
                            hashSet = hashSet2;
                        }
                    }
                    hashSet2 = hashSet;
                }
            }
        } catch (JSONException unused4) {
        }
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(@RecentlyNonNull Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.z(parcel, 2, this.f10435a);
        h.r(parcel, 3, this.f10436b);
        int i11 = this.f10437c;
        h.C(parcel, 4, 4);
        parcel.writeInt(i11);
        h.B(parcel, iA);
    }
}
