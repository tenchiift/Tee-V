package kd;

import java.io.IOException;
import java.io.OutputStream;
import java.net.InetAddress;
import java.net.URL;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public final class k implements j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public InetAddress f26460a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f26461b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a f26462c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final nd.c f26463d;

    public static final class a implements nd.c.b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f26464a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public String f26465b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f26466c;

        public /* synthetic */ a(int i10) {
            this("GET", "", "HTTP/1.1");
        }

        public a(String str, String str2, String str3) {
            this.f26464a = str;
            this.f26465b = str2;
            this.f26466c = str3;
        }

        @Override // nd.c.b
        public final boolean a() {
            return false;
        }

        @Override // nd.c.b
        public final String b() {
            return this.f26464a + ' ' + this.f26465b + ' ' + this.f26466c;
        }

        @Override // nd.c.b
        public final void c(String str) {
            List listX = xc.n.X(str, new String[]{" "}, 3, 2);
            if (listX.size() < 3) {
                throw new IllegalArgumentException("Failed requirement.");
            }
            this.f26464a = (String) listX.get(0);
            this.f26465b = (String) listX.get(1);
            this.f26466c = (String) listX.get(2);
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof a)) {
                return false;
            }
            a aVar = (a) obj;
            return kotlin.jvm.internal.l.a(this.f26464a, aVar.f26464a) && kotlin.jvm.internal.l.a(this.f26465b, aVar.f26465b) && kotlin.jvm.internal.l.a(this.f26466c, aVar.f26466c);
        }

        @Override // nd.c.b
        public final String getVersion() {
            return this.f26466c;
        }

        public final int hashCode() {
            String str = this.f26464a;
            int iHashCode = (str != null ? str.hashCode() : 0) * 31;
            String str2 = this.f26465b;
            int iHashCode2 = (iHashCode + (str2 != null ? str2.hashCode() : 0)) * 31;
            String str3 = this.f26466c;
            return iHashCode2 + (str3 != null ? str3.hashCode() : 0);
        }

        public final String toString() {
            StringBuilder sb2 = new StringBuilder("StartLine(method=");
            sb2.append(this.f26464a);
            sb2.append(", uri=");
            sb2.append(this.f26465b);
            sb2.append(", version=");
            return a0.a.c(sb2, this.f26466c, ")");
        }
    }

    public k(a aVar, nd.c cVar) {
        this.f26462c = aVar;
        this.f26463d = cVar;
    }

    @Override // kd.j
    public final void a(OutputStream outputStream) throws IOException {
        this.f26463d.a(outputStream);
    }

    @Override // kd.j
    public final String b(String str) {
        return this.f26463d.f28984a.a(str);
    }

    public final void c(URL url) throws IOException {
        String strD;
        if (!kotlin.jvm.internal.l.a(url.getProtocol(), "http")) {
            throw new IOException("unsupported protocol." + url.getProtocol());
        }
        this.f26460a = InetAddress.getByName(url.getHost());
        if (url.getPort() > 65535) {
            throw new IOException("port number is too large. port=" + url.getPort());
        }
        this.f26461b = url.getPort() < 0 ? 80 : url.getPort();
        this.f26462c.f26465b = url.getFile();
        InetAddress inetAddress = this.f26460a;
        if (inetAddress == null || (strD = sd.b.d(inetAddress, this.f26461b)) == null) {
            throw new IllegalStateException("address must be set");
        }
        setHeader("HOST", strD);
    }

    @Override // kd.j
    public final void setHeader(String str, String str2) {
        this.f26463d.setHeader(str, str2);
    }

    public final String toString() {
        return this.f26463d.toString();
    }
}
