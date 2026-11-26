package com.applovin.impl;

import android.net.Uri;
import android.text.TextUtils;
import android.webkit.URLUtil;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import java.util.Locale;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class f8 implements s4 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Uri f6670a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Uri f6671b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private a f6672c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private String f6673d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f6674e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f6675f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private long f6676g;

    public enum a {
        Progressive,
        Streaming
    }

    private f8() {
    }

    private static long a(q8 q8Var) {
        Map mapA = q8Var.a();
        long j = StringUtils.parseLong((String) mapA.get("bitrate"), 0L);
        if (j != 0) {
            return j;
        }
        return (StringUtils.parseLong((String) mapA.get("maxBitrate"), 0L) + StringUtils.parseLong((String) mapA.get("minBitrate"), 0L)) / 2;
    }

    private static a a(String str) {
        if (StringUtils.isValidString(str)) {
            if ("progressive".equalsIgnoreCase(str)) {
                return a.Progressive;
            }
            if ("streaming".equalsIgnoreCase(str)) {
                return a.Streaming;
            }
        }
        return a.Progressive;
    }

    public static f8 a(q8 q8Var, com.applovin.impl.sdk.l lVar) {
        if (q8Var == null) {
            throw new IllegalArgumentException("No node specified.");
        }
        if (lVar == null) {
            throw new IllegalArgumentException("No sdk specified.");
        }
        try {
            String strD = q8Var.d();
            if (!URLUtil.isValidUrl(strD)) {
                lVar.Q();
                if (!com.applovin.impl.sdk.p.a()) {
                    return null;
                }
                lVar.Q().b("VastVideoFile", "Unable to create video file. Could not find URL.");
                return null;
            }
            Uri uri = Uri.parse(strD);
            f8 f8Var = new f8();
            f8Var.f6670a = uri;
            f8Var.f6671b = uri;
            f8Var.f6676g = a(q8Var);
            f8Var.f6672c = a((String) q8Var.a().get(fv.f15037f));
            f8Var.f6675f = StringUtils.parseInt((String) q8Var.a().get("height"));
            f8Var.f6674e = StringUtils.parseInt((String) q8Var.a().get("width"));
            f8Var.f6673d = ((String) q8Var.a().get("type")).toLowerCase(Locale.ENGLISH);
            return f8Var;
        } catch (Throwable th2) {
            lVar.Q();
            if (com.applovin.impl.sdk.p.a()) {
                lVar.Q().a("VastVideoFile", "Error occurred while initializing", th2);
            }
            lVar.E().a("VastVideoFile", th2);
            return null;
        }
    }

    public static f8 a(JSONObject jSONObject, com.applovin.impl.sdk.l lVar) {
        if (jSONObject == null) {
            return null;
        }
        String string = JsonUtils.getString(jSONObject, "source_video_uri", null);
        if (TextUtils.isEmpty(string)) {
            return null;
        }
        Uri uri = Uri.parse(string);
        if (TextUtils.isEmpty(JsonUtils.getString(jSONObject, "video_uri", null))) {
            return null;
        }
        Uri uri2 = Uri.parse(string);
        String string2 = JsonUtils.getString(jSONObject, "file_type", null);
        if (TextUtils.isEmpty(string2)) {
            return null;
        }
        a aVarValueOf = a.valueOf(JsonUtils.getString(jSONObject, "delivery_type", a.Progressive.toString()));
        int i10 = JsonUtils.getInt(jSONObject, "width", 0);
        int i11 = JsonUtils.getInt(jSONObject, "height", 0);
        int i12 = JsonUtils.getInt(jSONObject, "bitrate", 0);
        f8 f8Var = new f8();
        f8Var.f6670a = uri;
        f8Var.f6671b = uri2;
        f8Var.f6672c = aVarValueOf;
        f8Var.f6673d = string2;
        f8Var.f6674e = i10;
        f8Var.f6675f = i11;
        f8Var.f6676g = i12;
        return f8Var;
    }

    @Override // com.applovin.impl.s4
    public JSONObject a() {
        JSONObject jSONObject = new JSONObject();
        Uri uri = this.f6670a;
        if (uri != null) {
            JsonUtils.putString(jSONObject, "source_video_uri", uri.toString());
        }
        Uri uri2 = this.f6671b;
        if (uri2 != null) {
            JsonUtils.putString(jSONObject, "video_uri", uri2.toString());
        }
        a aVar = this.f6672c;
        JsonUtils.putString(jSONObject, "delivery_type", aVar == null ? null : aVar.toString());
        JsonUtils.putString(jSONObject, "file_type", this.f6673d);
        JsonUtils.putInt(jSONObject, "width", this.f6674e);
        JsonUtils.putInt(jSONObject, "height", this.f6675f);
        JsonUtils.putLong(jSONObject, "bitrate", this.f6676g);
        return jSONObject;
    }

    public void a(Uri uri) {
        this.f6671b = uri;
    }

    public long b() {
        return this.f6676g;
    }

    public String c() {
        return this.f6673d;
    }

    public Uri d() {
        return this.f6670a;
    }

    public Uri e() {
        return this.f6671b;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof f8)) {
            return false;
        }
        f8 f8Var = (f8) obj;
        if (this.f6674e != f8Var.f6674e || this.f6675f != f8Var.f6675f || this.f6676g != f8Var.f6676g) {
            return false;
        }
        Uri uri = this.f6670a;
        if (uri == null ? f8Var.f6670a != null : !uri.equals(f8Var.f6670a)) {
            return false;
        }
        Uri uri2 = this.f6671b;
        if (uri2 == null ? f8Var.f6671b != null : !uri2.equals(f8Var.f6671b)) {
            return false;
        }
        if (this.f6672c != f8Var.f6672c) {
            return false;
        }
        String str = this.f6673d;
        String str2 = f8Var.f6673d;
        if (str != null) {
            return str.equals(str2);
        }
        return str2 == null;
    }

    public int hashCode() {
        Uri uri = this.f6670a;
        int iHashCode = (uri != null ? uri.hashCode() : 0) * 31;
        Uri uri2 = this.f6671b;
        int iHashCode2 = (iHashCode + (uri2 != null ? uri2.hashCode() : 0)) * 31;
        a aVar = this.f6672c;
        int iHashCode3 = (iHashCode2 + (aVar != null ? aVar.hashCode() : 0)) * 31;
        String str = this.f6673d;
        return Long.valueOf(this.f6676g).hashCode() + ((((((iHashCode3 + (str != null ? str.hashCode() : 0)) * 31) + this.f6674e) * 31) + this.f6675f) * 31);
    }

    public String toString() {
        return "VastVideoFile{sourceVideoUri=" + this.f6670a + ", videoUri=" + this.f6671b + ", deliveryType=" + this.f6672c + ", fileType='" + this.f6673d + "', width=" + this.f6674e + ", height=" + this.f6675f + ", bitrate=" + this.f6676g + '}';
    }
}
