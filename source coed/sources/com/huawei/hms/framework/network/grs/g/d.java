package com.huawei.hms.framework.network.grs.g;

import android.text.TextUtils;
import com.huawei.hms.framework.common.Logger;
import com.huawei.hms.framework.common.StringUtils;
import com.huawei.openalliance.ad.ppskit.constant.di;
import com.huawei.openalliance.ad.ppskit.constant.k;
import com.unity3d.ads.gatewayclient.CommonGatewayClient;
import java.nio.ByteBuffer;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class d {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private static final String f13019o = "d";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Map<String, List<String>> f13020a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private byte[] f13021b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f13022c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private long f13023d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private long f13024e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private long f13025f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private String f13026g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f13027h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f13028i;
    private String j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private long f13029k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private String f13030l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private Exception f13031m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private String f13032n;

    public d(int i10, Map<String, List<String>> map, byte[] bArr, long j) {
        this.f13027h = 2;
        this.f13028i = 9001;
        this.j = "";
        this.f13029k = 0L;
        this.f13030l = "";
        this.f13022c = i10;
        this.f13020a = map;
        this.f13021b = ByteBuffer.wrap(bArr).array();
        this.f13023d = j;
        s();
    }

    public d(Exception exc, long j) {
        this.f13022c = 0;
        this.f13027h = 2;
        this.f13028i = 9001;
        this.j = "";
        this.f13029k = 0L;
        this.f13030l = "";
        this.f13031m = exc;
        this.f13023d = j;
    }

    private void a(Map<String, String> map) {
        if (!map.containsKey("ETag")) {
            Logger.i(f13019o, "Response Heads has not Etag");
            return;
        }
        String str = map.get("ETag");
        if (TextUtils.isEmpty(str)) {
            Logger.i(f13019o, "The Response Heads Etag is Empty");
        } else {
            Logger.i(f13019o, "success get Etag from server");
            a(str);
        }
    }

    private void b(int i10) {
        this.f13028i = i10;
    }

    private void b(Map<String, String> map) {
        long time;
        if (map.containsKey("Cache-Control")) {
            String str = map.get("Cache-Control");
            if (TextUtils.isEmpty(str) || !str.contains("max-age=")) {
                time = 0;
            } else {
                try {
                    time = Long.parseLong(str.substring(str.indexOf("max-age=") + 8));
                    try {
                        Logger.v(f13019o, "Cache-Control value{%s}", Long.valueOf(time));
                    } catch (NumberFormatException e10) {
                        e = e10;
                        Logger.w(f13019o, "getExpireTime addHeadersToResult NumberFormatException", e);
                    }
                } catch (NumberFormatException e11) {
                    e = e11;
                    time = 0;
                }
            }
        } else {
            if (map.containsKey("Expires")) {
                String str2 = map.get("Expires");
                Logger.v(f13019o, "expires is{%s}", str2);
                SimpleDateFormat simpleDateFormat = new SimpleDateFormat("EEE, d MMM yyyy HH:mm:ss 'GMT'", Locale.ROOT);
                String str3 = map.containsKey("Date") ? map.get("Date") : null;
                try {
                    time = (simpleDateFormat.parse(str2).getTime() - (TextUtils.isEmpty(str3) ? new Date() : simpleDateFormat.parse(str3)).getTime()) / 1000;
                } catch (ParseException e12) {
                    Logger.w(f13019o, "getExpireTime ParseException.", e12);
                    time = 0;
                }
            } else {
                Logger.i(f13019o, "response headers neither contains Cache-Control nor Expires.");
            }
            time = 0;
        }
        if (time <= 0 || time > 2592000) {
            time = 86400;
        }
        long j = time * 1000;
        Logger.i(f13019o, "convert expireTime{%s}", Long.valueOf(j));
        c(String.valueOf(System.currentTimeMillis() + j));
    }

    private void c(int i10) {
        this.f13027h = i10;
    }

    private void c(long j) {
        this.f13029k = j;
    }

    private void c(String str) {
        this.j = str;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0021  */
    private void c(Map<String, String> map) {
        long j;
        if (map.containsKey(CommonGatewayClient.HEADER_RETRY_AFTER)) {
            String str = map.get(CommonGatewayClient.HEADER_RETRY_AFTER);
            if (TextUtils.isEmpty(str)) {
                j = 0;
            } else {
                try {
                    j = Long.parseLong(str);
                } catch (NumberFormatException e10) {
                    Logger.w(f13019o, "getRetryAfter addHeadersToResult NumberFormatException", e10);
                    j = 0;
                }
            }
        } else {
            j = 0;
        }
        long j10 = j * 1000;
        Logger.v(f13019o, "convert retry-afterTime{%s}", Long.valueOf(j10));
        c(j10);
    }

    private void d(String str) {
    }

    private void e(String str) {
    }

    private void f(String str) {
        this.f13026g = str;
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0058  */
    private void p() {
        int i10;
        if (m()) {
            Logger.i(f13019o, "GRSSDK get httpcode{304} not any changed.");
            c(1);
            return;
        }
        if (!o()) {
            Logger.i(f13019o, "GRSSDK parse server body all failed.");
            c(2);
            return;
        }
        try {
            JSONObject jSONObject = new JSONObject(StringUtils.byte2Str(this.f13021b));
            if (jSONObject.has("isSuccess")) {
                if (jSONObject.getInt("isSuccess") == 1) {
                    i10 = 1;
                } else {
                    i10 = 2;
                }
            } else if (!jSONObject.has(di.f14705ag)) {
                Logger.e(f13019o, "sth. wrong because server errorcode's key.");
                i10 = -1;
            } else if (jSONObject.getInt(di.f14705ag) == 0) {
                i10 = 1;
            } else {
                i10 = 2;
            }
            if (i10 != 1 && jSONObject.has(k.f15154k)) {
                i10 = 0;
            }
            c(i10);
            if (i10 == 1 || i10 == 0) {
                f(jSONObject.has(k.f15154k) ? jSONObject.getJSONObject(k.f15154k).toString() : "");
                e(jSONObject.has("errorList") ? jSONObject.getJSONObject("errorList").toString() : "");
            } else {
                b(jSONObject.has("errorCode") ? jSONObject.getInt("errorCode") : 9001);
                d(jSONObject.has("errorDesc") ? jSONObject.getString("errorDesc") : "");
            }
        } catch (JSONException e10) {
            Logger.w(f13019o, "GrsResponse GrsResponse(String result) JSONException: %s", StringUtils.anonymizeMessage(e10.getMessage()));
            c(2);
        }
    }

    private void q() {
        if (o() || n() || m()) {
            Map<String, String> mapR = r();
            if (mapR.size() <= 0) {
                Logger.w(f13019o, "parseHeader {headers.size() <= 0}");
                return;
            }
            try {
                if (o() || m()) {
                    b(mapR);
                    a(mapR);
                }
                if (n()) {
                    c(mapR);
                }
            } catch (JSONException e10) {
                Logger.w(f13019o, "parseHeader catch JSONException: %s", StringUtils.anonymizeMessage(e10.getMessage()));
            }
        }
    }

    private Map<String, String> r() {
        HashMap map = new HashMap(16);
        Map<String, List<String>> map2 = this.f13020a;
        if (map2 == null || map2.size() <= 0) {
            Logger.v(f13019o, "parseRespHeaders {respHeaders == null} or {respHeaders.size() <= 0}");
            return map;
        }
        for (Map.Entry<String, List<String>> entry : this.f13020a.entrySet()) {
            String key = entry.getKey();
            Iterator<String> it = entry.getValue().iterator();
            while (it.hasNext()) {
                map.put(key, it.next());
            }
        }
        return map;
    }

    private void s() {
        q();
        p();
    }

    public String a() {
        return this.j;
    }

    public void a(int i10) {
    }

    public void a(long j) {
        this.f13025f = j;
    }

    public void a(String str) {
        this.f13030l = str;
    }

    public int b() {
        return this.f13022c;
    }

    public void b(long j) {
        this.f13024e = j;
    }

    public void b(String str) {
        this.f13032n = str;
    }

    public int c() {
        return this.f13028i;
    }

    public Exception d() {
        return this.f13031m;
    }

    public String e() {
        return this.f13030l;
    }

    public int f() {
        return this.f13027h;
    }

    public long g() {
        return this.f13025f;
    }

    public long h() {
        return this.f13024e;
    }

    public long i() {
        return this.f13023d;
    }

    public String j() {
        return this.f13026g;
    }

    public long k() {
        return this.f13029k;
    }

    public String l() {
        return this.f13032n;
    }

    public boolean m() {
        return this.f13022c == 304;
    }

    public boolean n() {
        return this.f13022c == 503;
    }

    public boolean o() {
        return this.f13022c == 200;
    }
}
