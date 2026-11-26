package kd;

import java.io.IOException;
import java.io.OutputStream;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public final class l implements j {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final a f26467c = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b f26468a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final nd.c f26469b;

    public static final class a {
        public static l a() {
            b bVar = new b();
            bVar.f26470a = g.a.f26445c;
            bVar.f26471b = 0;
            bVar.f26472c = "";
            bVar.f26473d = "HTTP/1.1";
            return new l(bVar, new nd.c(bVar, null));
        }
    }

    public static final class b implements nd.c.b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public g.a f26470a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f26471b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f26472c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public String f26473d;

        @Override // nd.c.b
        public final boolean a() {
            return this.f26470a == g.a.f26446d;
        }

        @Override // nd.c.b
        public final String b() {
            return this.f26473d + ' ' + this.f26471b + ' ' + this.f26472c;
        }

        @Override // nd.c.b
        public final void c(String str) {
            g.a aVar;
            List listX = xc.n.X(str, new String[]{" "}, 3, 2);
            if (listX.size() < 3) {
                throw new IllegalArgumentException("Failed requirement.");
            }
            int i10 = 0;
            this.f26473d = (String) listX.get(0);
            Integer numN = xc.k.n(10, (String) listX.get(1));
            if (numN == null) {
                throw new IllegalArgumentException();
            }
            int iIntValue = numN.intValue();
            g.a[] aVarArrValues = g.a.values();
            int length = aVarArrValues.length;
            while (true) {
                if (i10 >= length) {
                    aVar = null;
                    break;
                }
                aVar = aVarArrValues[i10];
                if (aVar.f26449a == iIntValue) {
                    break;
                } else {
                    i10++;
                }
            }
            g.a aVar2 = g.a.f26445c;
            if (aVar == null) {
                aVar = aVar2;
            }
            if (aVar == aVar2) {
                throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(iIntValue, "unexpected status code:").toString());
            }
            this.f26470a = aVar;
            this.f26471b = aVar.f26449a;
            this.f26472c = aVar.f26450b;
            this.f26472c = (String) listX.get(2);
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof b)) {
                return false;
            }
            b bVar = (b) obj;
            return kotlin.jvm.internal.l.a(this.f26470a, bVar.f26470a) && this.f26471b == bVar.f26471b && kotlin.jvm.internal.l.a(this.f26472c, bVar.f26472c) && kotlin.jvm.internal.l.a(this.f26473d, bVar.f26473d);
        }

        @Override // nd.c.b
        public final String getVersion() {
            return this.f26473d;
        }

        public final int hashCode() {
            g.a aVar = this.f26470a;
            int iHashCode = (((aVar != null ? aVar.hashCode() : 0) * 31) + this.f26471b) * 31;
            String str = this.f26472c;
            int iHashCode2 = (iHashCode + (str != null ? str.hashCode() : 0)) * 31;
            String str2 = this.f26473d;
            return iHashCode2 + (str2 != null ? str2.hashCode() : 0);
        }

        public final String toString() {
            StringBuilder sb2 = new StringBuilder("StartLine(status=");
            sb2.append(this.f26470a);
            sb2.append(", statusCode=");
            sb2.append(this.f26471b);
            sb2.append(", reasonPhrase=");
            sb2.append(this.f26472c);
            sb2.append(", version=");
            return a0.a.c(sb2, this.f26473d, ")");
        }
    }

    public l(b bVar, nd.c cVar) {
        this.f26468a = bVar;
        this.f26469b = cVar;
    }

    @Override // kd.j
    public final void a(OutputStream outputStream) throws IOException {
        this.f26469b.a(outputStream);
    }

    @Override // kd.j
    public final String b(String str) {
        return this.f26469b.f28984a.a(str);
    }

    @Override // kd.j
    public final void setHeader(String str, String str2) {
        this.f26469b.setHeader(str, str2);
    }

    public final String toString() {
        return this.f26469b.toString();
    }
}
