package com.google.android.exoplayer2.source.rtsp;

import com.huawei.openalliance.ad.ppskit.ne;
import java.util.ArrayList;
import java.util.Collection;
import q9.r;
import q9.s;
import q9.w;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final s<String, String> f9875a;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final s.a<String, String> f9876a = new s.a<>();

        public final void a(String str, String str2) {
            String strA = e.a(str.trim());
            String strTrim = str2.trim();
            s.a<String, String> aVar = this.f9876a;
            aVar.getClass();
            a4.b.f(strA, strTrim);
            q9.l lVar = aVar.f31596a;
            Collection arrayList = (Collection) lVar.get(strA);
            if (arrayList == null) {
                arrayList = new ArrayList();
                lVar.put(strA, arrayList);
            }
            arrayList.add(strTrim);
        }
    }

    static {
        new e(new a());
    }

    public e(a aVar) {
        this.f9875a = aVar.f9876a.a();
    }

    public static String a(String str) {
        if (cd.f.j(str, "Accept")) {
            return "Accept";
        }
        if (cd.f.j(str, "Allow")) {
            return "Allow";
        }
        if (cd.f.j(str, "Authorization")) {
            return "Authorization";
        }
        if (cd.f.j(str, "Bandwidth")) {
            return "Bandwidth";
        }
        if (cd.f.j(str, "Blocksize")) {
            return "Blocksize";
        }
        if (cd.f.j(str, "Cache-Control")) {
            return "Cache-Control";
        }
        if (cd.f.j(str, "Connection")) {
            return "Connection";
        }
        if (cd.f.j(str, "Content-Base")) {
            return "Content-Base";
        }
        if (cd.f.j(str, com.huawei.openalliance.ad.ppskit.net.http.c.f17097g)) {
            return com.huawei.openalliance.ad.ppskit.net.http.c.f17097g;
        }
        if (cd.f.j(str, "Content-Language")) {
            return "Content-Language";
        }
        if (cd.f.j(str, com.huawei.openalliance.ad.ppskit.net.http.c.f17098h)) {
            return com.huawei.openalliance.ad.ppskit.net.http.c.f17098h;
        }
        if (cd.f.j(str, "Content-Location")) {
            return "Content-Location";
        }
        if (cd.f.j(str, "Content-Type")) {
            return "Content-Type";
        }
        if (cd.f.j(str, "CSeq")) {
            return "CSeq";
        }
        if (cd.f.j(str, "Date")) {
            return "Date";
        }
        if (cd.f.j(str, "Expires")) {
            return "Expires";
        }
        if (cd.f.j(str, "Proxy-Authenticate")) {
            return "Proxy-Authenticate";
        }
        if (cd.f.j(str, "Proxy-Require")) {
            return "Proxy-Require";
        }
        if (cd.f.j(str, "Public")) {
            return "Public";
        }
        if (cd.f.j(str, ne.f17051e)) {
            return ne.f17051e;
        }
        if (cd.f.j(str, "RTP-Info")) {
            return "RTP-Info";
        }
        if (cd.f.j(str, "RTCP-Interval")) {
            return "RTCP-Interval";
        }
        if (cd.f.j(str, "Scale")) {
            return "Scale";
        }
        if (cd.f.j(str, "Session")) {
            return "Session";
        }
        if (cd.f.j(str, "Speed")) {
            return "Speed";
        }
        if (cd.f.j(str, "Supported")) {
            return "Supported";
        }
        if (cd.f.j(str, "Timestamp")) {
            return "Timestamp";
        }
        if (cd.f.j(str, "Transport")) {
            return "Transport";
        }
        if (cd.f.j(str, "User-Agent")) {
            return "User-Agent";
        }
        if (cd.f.j(str, "Via")) {
            return "Via";
        }
        return cd.f.j(str, "WWW-Authenticate") ? "WWW-Authenticate" : str;
    }

    public final String b(String str) {
        r rVarB = this.f9875a.b(a(str));
        if (rVarB.isEmpty()) {
            return null;
        }
        return (String) w.b(rVarB);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof e) {
            return this.f9875a.equals(((e) obj).f9875a);
        }
        return false;
    }

    public final int hashCode() {
        return this.f9875a.hashCode();
    }
}
