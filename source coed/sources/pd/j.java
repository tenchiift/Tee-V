package pd;

import cc.r;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.net.InetAddress;
import java.net.NetworkInterface;

/* JADX INFO: loaded from: classes3.dex */
public final class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final m f30956a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ld.h f30957b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final q f30958c;

    public static final class a extends kotlin.jvm.internal.m implements pc.q<InetAddress, byte[], Integer, r> {
        public a() {
            super(3);
        }

        @Override // pc.q
        public final Object invoke(Object obj, Object obj2, Object obj3) {
            ld.h hVar;
            InetAddress inetAddress = (InetAddress) obj;
            byte[] bArr = (byte[]) obj2;
            int iIntValue = ((Number) obj3).intValue();
            j jVar = j.this;
            try {
                InetAddress address = jVar.f30958c.f30971a.getAddress();
                kd.l.f26467c.getClass();
                kd.l lVarA = kd.l.a.a();
                lVarA.f26469b.f(new ByteArrayInputStream(bArr, 0, iIntValue));
                nd.f fVar = new nd.f(new nd.d(lVarA, address));
                new k(jVar, inetAddress, fVar);
                jVar.f30956a.getClass();
                if (!d7.j.j(fVar) && !d7.j.h(fVar, inetAddress) && (hVar = jVar.f30957b) != null) {
                    hVar.invoke(fVar);
                }
            } catch (IOException unused) {
            }
            return r.f5602a;
        }
    }

    public j(qd.d dVar, pd.a aVar, NetworkInterface networkInterface) {
        q qVar = new q(dVar, aVar, networkInterface, 0);
        this.f30958c = qVar;
        this.f30956a = m.f30964a;
        qVar.f30973c = new a();
    }
}
