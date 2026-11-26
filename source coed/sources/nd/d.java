package nd;

import ag.w;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.net.Inet6Address;
import java.net.InetAddress;
import java.util.Locale;
import java.util.concurrent.TimeUnit;
import kd.j;
import kd.q;
import xc.k;
import xc.l;
import xc.n;

/* JADX INFO: loaded from: classes3.dex */
public final class d implements q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f28988a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f28989b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f28990c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f28991d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final j f28992e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final InetAddress f28993f;

    /* JADX WARN: Multi-variable type inference failed */
    public d(j jVar, InetAddress inetAddress) {
        Integer numN;
        this.f28992e = jVar;
        this.f28993f = inetAddress;
        if (inetAddress == null) {
            this.f28988a = 0L;
            this.f28989b = "";
            this.f28990c = "";
            this.f28991d = null;
            return;
        }
        String strB = jVar.b("Cache-Control");
        String lowerCase = strB != null ? strB.toLowerCase(Locale.US) : null;
        int iIntValue = 1800;
        if (lowerCase != null && l.w(lowerCase, "max-age", false) && (numN = k.n(10, n.c0('=', lowerCase, ""))) != null) {
            iIntValue = numN.intValue();
        }
        this.f28988a = System.currentTimeMillis() + TimeUnit.SECONDS.toMillis(iIntValue);
        cc.j jVarN = w.n(jVar);
        String str = (String) jVarN.f5588a;
        this.f28989b = str;
        this.f28990c = jVar.b("NTS");
        this.f28991d = jVar.b("LOCATION");
    }

    @Override // kd.q
    public final void a() {
    }

    @Override // kd.q
    public final long b() {
        return this.f28988a;
    }

    @Override // kd.q
    public final int c() {
        InetAddress inetAddress = this.f28993f;
        if (!(inetAddress instanceof Inet6Address)) {
            inetAddress = null;
        }
        Inet6Address inet6Address = (Inet6Address) inetAddress;
        if (inet6Address != null) {
            return inet6Address.getScopeId();
        }
        return 0;
    }

    @Override // kd.q
    public final String d() {
        return this.f28990c;
    }

    @Override // kd.q
    public final String e() {
        return this.f28992e.b("X-TelepathyAddress.sony.com");
    }

    @Override // kd.q
    public final void f(ByteArrayOutputStream byteArrayOutputStream) throws IOException {
        this.f28992e.a(byteArrayOutputStream);
    }

    @Override // kd.q
    public final String g() {
        return this.f28989b;
    }

    @Override // kd.q
    public final InetAddress getLocalAddress() {
        return this.f28993f;
    }

    @Override // kd.q
    public final String getLocation() {
        return this.f28991d;
    }

    public final String toString() {
        return this.f28992e.toString();
    }
}
