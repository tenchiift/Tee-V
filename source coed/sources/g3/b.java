package g3;

import android.graphics.Bitmap;
import com.huawei.hms.framework.common.NetworkUtil;
import java.util.Date;
import java.util.concurrent.TimeUnit;
import m3.j;
import m3.s;
import okhttp3.CacheControl;
import okhttp3.Headers;
import okhttp3.Request;
import xc.k;
import xc.l;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Request f23095a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final g3.a f23096b;

    public static final class a {
        public static Headers a(Headers headers, Headers headers2) {
            Headers.Builder builder = new Headers.Builder();
            int size = headers.size();
            for (int i10 = 0; i10 < size; i10++) {
                String strName = headers.name(i10);
                String strValue = headers.value(i10);
                if ((!"Warning".equalsIgnoreCase(strName) || !l.w(strValue, "1", false)) && (com.huawei.openalliance.ad.ppskit.net.http.c.f17098h.equalsIgnoreCase(strName) || com.huawei.openalliance.ad.ppskit.net.http.c.f17097g.equalsIgnoreCase(strName) || "Content-Type".equalsIgnoreCase(strName) || !b(strName) || headers2.get(strName) == null)) {
                    builder.addUnsafeNonAscii(strName, strValue);
                }
            }
            int size2 = headers2.size();
            for (int i11 = 0; i11 < size2; i11++) {
                String strName2 = headers2.name(i11);
                if (!com.huawei.openalliance.ad.ppskit.net.http.c.f17098h.equalsIgnoreCase(strName2) && !com.huawei.openalliance.ad.ppskit.net.http.c.f17097g.equalsIgnoreCase(strName2) && !"Content-Type".equalsIgnoreCase(strName2) && b(strName2)) {
                    builder.addUnsafeNonAscii(strName2, headers2.value(i11));
                }
            }
            return builder.build();
        }

        public static boolean b(String str) {
            return ("Connection".equalsIgnoreCase(str) || "Keep-Alive".equalsIgnoreCase(str) || "Proxy-Authenticate".equalsIgnoreCase(str) || "Proxy-Authorization".equalsIgnoreCase(str) || "TE".equalsIgnoreCase(str) || "Trailers".equalsIgnoreCase(str) || "Transfer-Encoding".equalsIgnoreCase(str) || "Upgrade".equalsIgnoreCase(str)) ? false : true;
        }
    }

    /* JADX INFO: renamed from: g3.b$b, reason: collision with other inner class name */
    public static final class C0231b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Request f23097a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final g3.a f23098b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Date f23099c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final String f23100d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final Date f23101e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final String f23102f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final Date f23103g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final long f23104h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final long f23105i;
        public final String j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public final int f23106k;

        public C0231b(Request request, g3.a aVar) {
            int i10;
            this.f23097a = request;
            this.f23098b = aVar;
            this.f23106k = -1;
            if (aVar != null) {
                this.f23104h = aVar.f23091c;
                this.f23105i = aVar.f23092d;
                Headers headers = aVar.f23094f;
                int size = headers.size();
                for (int i11 = 0; i11 < size; i11++) {
                    String strName = headers.name(i11);
                    if (l.r(strName, "Date")) {
                        this.f23099c = headers.getDate("Date");
                        this.f23100d = headers.value(i11);
                    } else if (l.r(strName, "Expires")) {
                        this.f23103g = headers.getDate("Expires");
                    } else if (l.r(strName, "Last-Modified")) {
                        this.f23101e = headers.getDate("Last-Modified");
                        this.f23102f = headers.value(i11);
                    } else if (l.r(strName, "ETag")) {
                        this.j = headers.value(i11);
                    } else if (l.r(strName, "Age")) {
                        String strValue = headers.value(i11);
                        Bitmap.Config[] configArr = j.f28036a;
                        Long lO = k.o(strValue);
                        if (lO != null) {
                            long jLongValue = lO.longValue();
                            i10 = jLongValue > 2147483647L ? NetworkUtil.UNAVAILABLE : jLongValue < 0 ? 0 : (int) jLongValue;
                        } else {
                            i10 = -1;
                        }
                        this.f23106k = i10;
                    }
                }
            }
        }

        /* JADX WARN: Code duplicated, block: B:42:0x00db  */
        /* JADX WARN: Type inference failed for: r4v0, types: [cc.e, java.lang.Object] */
        public final b a() {
            long jMax;
            long millis;
            long time;
            Request request = this.f23097a;
            g3.a aVar = this.f23098b;
            if (aVar == null) {
                return new b(request, null);
            }
            ?? r10 = aVar.f23089a;
            if (request.isHttps() && !aVar.f23093e) {
                return new b(request, null);
            }
            CacheControl cacheControl = (CacheControl) r10.getValue();
            if (request.cacheControl().noStore() || ((CacheControl) r10.getValue()).noStore() || kotlin.jvm.internal.l.a(aVar.f23094f.get("Vary"), "*")) {
                return new b(request, null);
            }
            CacheControl cacheControl2 = request.cacheControl();
            if (!cacheControl2.noCache()) {
                String str = "If-Modified-Since";
                if (request.header("If-Modified-Since") == null && request.header("If-None-Match") == null) {
                    long time2 = this.f23105i;
                    Date date = this.f23099c;
                    if (date != null) {
                        jMax = Math.max(0L, time2 - date.getTime());
                        millis = 0;
                    } else {
                        jMax = 0;
                        millis = 0;
                    }
                    int i10 = this.f23106k;
                    if (i10 != -1) {
                        jMax = Math.max(jMax, TimeUnit.SECONDS.toMillis(i10));
                    }
                    long time3 = this.f23104h;
                    long jLongValue = jMax + (time2 - time3) + (((Number) s.f28060a.invoke()).longValue() - time2);
                    CacheControl cacheControl3 = (CacheControl) r10.getValue();
                    int iMaxAgeSeconds = cacheControl3.maxAgeSeconds();
                    Date date2 = this.f23101e;
                    if (iMaxAgeSeconds != -1) {
                        time = TimeUnit.SECONDS.toMillis(cacheControl3.maxAgeSeconds());
                    } else {
                        Date date3 = this.f23103g;
                        if (date3 != null) {
                            if (date != null) {
                                time2 = date.getTime();
                            }
                            time = date3.getTime() - time2;
                            if (time <= millis) {
                                time = millis;
                            }
                        } else if (date2 == null || request.url().query() != null) {
                            time = millis;
                        } else {
                            if (date != null) {
                                time3 = date.getTime();
                            }
                            long time4 = time3 - date2.getTime();
                            if (time4 > millis) {
                                time = time4 / ((long) 10);
                            } else {
                                time = millis;
                            }
                        }
                    }
                    if (cacheControl2.maxAgeSeconds() != -1) {
                        time = Math.min(time, TimeUnit.SECONDS.toMillis(cacheControl2.maxAgeSeconds()));
                    }
                    long millis2 = cacheControl2.minFreshSeconds() != -1 ? TimeUnit.SECONDS.toMillis(cacheControl2.minFreshSeconds()) : millis;
                    if (!cacheControl.mustRevalidate() && cacheControl2.maxStaleSeconds() != -1) {
                        millis = TimeUnit.SECONDS.toMillis(cacheControl2.maxStaleSeconds());
                    }
                    if (!cacheControl.noCache() && jLongValue + millis2 < time + millis) {
                        return new b(null, aVar);
                    }
                    String str2 = this.j;
                    if (str2 != null) {
                        str = "If-None-Match";
                    } else if (date2 != null) {
                        str2 = this.f23102f;
                    } else {
                        if (date == null) {
                            return new b(request, null);
                        }
                        str2 = this.f23100d;
                    }
                    return new b(request.newBuilder().addHeader(str, str2).build(), aVar);
                }
            }
            return new b(request, null);
        }
    }

    public b(Request request, g3.a aVar) {
        this.f23095a = request;
        this.f23096b = aVar;
    }
}
