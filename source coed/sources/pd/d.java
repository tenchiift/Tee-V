package pd;

import a1.s;
import cc.r;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.net.Inet4Address;
import java.net.Inet6Address;
import java.net.InetAddress;
import java.net.NetworkInterface;

/* JADX INFO: loaded from: classes3.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public s f30942a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final g f30943b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final q f30944c;

    public static final class a extends kotlin.jvm.internal.m implements pc.q<InetAddress, byte[], Integer, r> {
        public a() {
            super(3);
        }

        @Override // pc.q
        public final Object invoke(Object obj, Object obj2, Object obj3) {
            boolean z10;
            s sVar;
            InetAddress inetAddress = (InetAddress) obj;
            byte[] bArr = (byte[]) obj2;
            int iIntValue = ((Number) obj3).intValue();
            d dVar = d.this;
            if (dVar.f30944c.f30976f == pd.a.IP_V4 ? inetAddress instanceof Inet6Address : inetAddress instanceof Inet4Address) {
                new e(dVar, inetAddress);
                z10 = true;
            } else {
                z10 = false;
            }
            if (!z10) {
                try {
                    nd.e eVarA = dVar.a(iIntValue, bArr);
                    new f(dVar, inetAddress, eVarA);
                    dVar.f30943b.getClass();
                    if (!kotlin.jvm.internal.l.a(eVarA.f28994a.f26462c.f26464a, "M-SEARCH") && !d7.j.j(eVarA) && ((kotlin.jvm.internal.l.a(eVarA.f28995b.f28990c, "ssdp:byebye") || !d7.j.h(eVarA, inetAddress)) && (sVar = dVar.f30942a) != null)) {
                        sVar.invoke(eVarA);
                    }
                } catch (IOException unused) {
                }
            }
            return r.f5602a;
        }
    }

    public d(qd.d dVar, pd.a aVar, NetworkInterface networkInterface) {
        q qVar = new q(dVar, aVar, networkInterface, 1900);
        this.f30944c = qVar;
        this.f30943b = g.f30951a;
        qVar.f30973c = new a();
    }

    public final nd.e a(int i10, byte[] bArr) throws IOException {
        InetAddress address = this.f30944c.f30971a.getAddress();
        kd.k.a aVar = new kd.k.a(0);
        nd.c cVar = new nd.c(aVar, null);
        kd.k kVar = new kd.k(aVar, cVar);
        cVar.f(new ByteArrayInputStream(bArr, 0, i10));
        return new nd.e(kVar, new nd.d(kVar, address));
    }
}
