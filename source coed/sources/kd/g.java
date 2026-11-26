package kd;

import androidx.appcompat.widget.y;
import com.huawei.openalliance.ad.constant.ag;
import com.huawei.openalliance.ad.ppskit.constant.an;
import com.huawei.openalliance.ad.ppskit.constant.et;
import j$.util.DesugarTimeZone;
import java.net.Inet6Address;
import java.net.InetAddress;
import java.net.MalformedURLException;
import java.net.URL;
import java.net.UnknownHostException;
import java.text.SimpleDateFormat;
import java.util.Locale;
import java.util.TimeZone;
import java.util.concurrent.locks.ReentrantLock;

/* JADX INFO: loaded from: classes3.dex */
public final class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int f26444a = 0;

    public enum a {
        f26445c(0, "Invalid"),
        /* JADX INFO: Fake field, exist only in values array */
        EF1(100, "Continue"),
        /* JADX INFO: Fake field, exist only in values array */
        EF3(101, "Switching Protocols"),
        f26446d(200, "OK"),
        /* JADX INFO: Fake field, exist only in values array */
        EF6(201, "Created"),
        /* JADX INFO: Fake field, exist only in values array */
        EF8(202, "Accepted"),
        /* JADX INFO: Fake field, exist only in values array */
        EF10(203, "Non-Authoritative Information"),
        /* JADX INFO: Fake field, exist only in values array */
        EF2(204, "No Content"),
        /* JADX INFO: Fake field, exist only in values array */
        EF7(205, "Reset Content"),
        /* JADX INFO: Fake field, exist only in values array */
        EF9(206, "Partial Content"),
        /* JADX INFO: Fake field, exist only in values array */
        EF11(300, "Multiple Choices"),
        /* JADX INFO: Fake field, exist only in values array */
        EF12(an.f14149o, "Moved Permanently"),
        /* JADX INFO: Fake field, exist only in values array */
        EF13(302, "Found"),
        /* JADX INFO: Fake field, exist only in values array */
        EF0(303, "See Other"),
        /* JADX INFO: Fake field, exist only in values array */
        EF1(304, "Not Modified"),
        /* JADX INFO: Fake field, exist only in values array */
        EF0(305, "Use Proxy"),
        /* JADX INFO: Fake field, exist only in values array */
        EF1(307, "Temporary Redirect"),
        /* JADX INFO: Fake field, exist only in values array */
        EF0(400, "Bad Request"),
        /* JADX INFO: Fake field, exist only in values array */
        EF1(401, "Unauthorized"),
        /* JADX INFO: Fake field, exist only in values array */
        EF0(ag.f13166k, "Payment Required"),
        /* JADX INFO: Fake field, exist only in values array */
        EF1(403, "Forbidden"),
        /* JADX INFO: Fake field, exist only in values array */
        EF0(404, "Not Found"),
        /* JADX INFO: Fake field, exist only in values array */
        EF1(405, "Method Not Allowed"),
        /* JADX INFO: Fake field, exist only in values array */
        EF0(406, "Not Acceptable"),
        /* JADX INFO: Fake field, exist only in values array */
        EF1(ag.f13168m, "Proxy Authentication Required"),
        /* JADX INFO: Fake field, exist only in values array */
        EF0(ag.f13169n, "Request Time-out"),
        /* JADX INFO: Fake field, exist only in values array */
        EF1(409, "Conflict"),
        /* JADX INFO: Fake field, exist only in values array */
        EF0(410, "Gone"),
        /* JADX INFO: Fake field, exist only in values array */
        EF1(411, "Length Required"),
        /* JADX INFO: Fake field, exist only in values array */
        EF0(412, "Precondition Failed"),
        /* JADX INFO: Fake field, exist only in values array */
        EF1(413, "Request Entity Too Large"),
        /* JADX INFO: Fake field, exist only in values array */
        EF0(414, "Request-URI Too Large"),
        /* JADX INFO: Fake field, exist only in values array */
        EF1(415, "Unsupported Media Type"),
        /* JADX INFO: Fake field, exist only in values array */
        EF0(416, "Requested range not satisfiable"),
        /* JADX INFO: Fake field, exist only in values array */
        EF1(417, "Expectation Failed"),
        f26447e(500, "Internal Server Error"),
        /* JADX INFO: Fake field, exist only in values array */
        EF568(501, "Not Implemented"),
        /* JADX INFO: Fake field, exist only in values array */
        EF583(502, "Bad Gateway"),
        /* JADX INFO: Fake field, exist only in values array */
        EF598(503, "Service Unavailable"),
        /* JADX INFO: Fake field, exist only in values array */
        EF613(504, "Gateway Time-out"),
        /* JADX INFO: Fake field, exist only in values array */
        EF628(505, "HTTP Version not supported");


        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f26449a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f26450b;

        a(int i10, String str) {
            this.f26449a = i10;
            this.f26450b = str;
        }
    }

    static {
        new ReentrantLock();
        TimeZone timeZone = DesugarTimeZone.getTimeZone("GMT");
        Locale locale = Locale.US;
        new SimpleDateFormat("E, dd MMM yyyy HH:mm:ss z", locale).setTimeZone(timeZone);
        new SimpleDateFormat("EEEE, dd-MMM-yy HH:mm:ss z", locale).setTimeZone(timeZone);
        new SimpleDateFormat("E MMM d HH:mm:ss yyyy", locale).setTimeZone(timeZone);
    }

    public static URL a(int i10, String str, String str2) throws MalformedURLException {
        if (str2 == null || !xc.l.w(str2, et.f14871a, true)) {
            String strH0 = xc.n.h0(str, '?');
            if (xc.l.w(str2, "/", false)) {
                int iG = xc.n.G(strH0, '/', 7, 4);
                if (iG < 0) {
                    str2 = a9.a.d(strH0, str2);
                } else {
                    StringBuilder sb2 = new StringBuilder();
                    if (strH0 == null) {
                        throw new NullPointerException("null cannot be cast to non-null type java.lang.String");
                    }
                    sb2.append(strH0.substring(0, iG));
                    sb2.append(str2);
                    str2 = sb2.toString();
                }
            } else if (xc.l.q(strH0, "/", false)) {
                str2 = strH0.concat(str2);
            } else {
                int iL = xc.n.L(strH0, '/', 0, 6);
                if (iL > 7) {
                    str2 = strH0.substring(0, iL + 1) + str2;
                } else {
                    str2 = strH0 + '/' + str2;
                }
            }
        }
        return b(i10, str2);
    }

    public static URL b(int i10, String str) throws MalformedURLException {
        boolean z10;
        String strF;
        URL url = new URL(str);
        if (i10 == 0) {
            return url;
        }
        String host = url.getHost();
        try {
            z10 = InetAddress.getByName(host) instanceof Inet6Address;
        } catch (UnknownHostException unused) {
            z10 = false;
        }
        if (z10) {
            int length = host.length() - 1;
            if (host.charAt(length) == ']') {
                int iH = xc.n.H(host, "%", 0, false, 6);
                if (iH < 0) {
                    StringBuilder sb2 = new StringBuilder();
                    sb2.append(host.substring(0, length));
                    sb2.append('%');
                    strF = y.f(sb2, i10, ']');
                } else {
                    StringBuilder sb3 = new StringBuilder();
                    sb3.append(host.substring(0, iH));
                    sb3.append('%');
                    strF = y.f(sb3, i10, ']');
                }
                host = strF;
            }
        }
        int port = url.getPort();
        if (url.getDefaultPort() == port || port <= 0) {
            return new URL(url.getProtocol() + "://" + host + url.getFile());
        }
        return new URL(url.getProtocol() + "://" + host + ':' + url.getPort() + url.getFile());
    }
}
