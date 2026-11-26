package dh;

import ag.g0;
import ah.d0;
import ah.d4;
import ah.e2;
import ah.p2;
import androidx.appcompat.app.q;
import cc.n;
import cg.y;
import ch.o;
import com.huawei.openalliance.ad.ppskit.am;
import java.security.MessageDigest;
import vh.b0;
import xa.k;

/* JADX INFO: loaded from: classes4.dex */
public final class d extends j.a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final n f21835b = new n(new y(1));

    public static final class a {
        public static void a(boolean z10, j jVar) {
            n nVar = g0.f588c;
            long jCurrentTimeMillis = System.currentTimeMillis() + g0.f586a;
            if (z10) {
                e2.f761a.getClass();
                p2 p2Var = e2.f764d;
                p2Var.getClass();
                long jCurrentTimeMillis2 = System.currentTimeMillis() + g0.f586a;
                long jB = q.b(365, System.currentTimeMillis() + g0.f586a);
                long jH = p2.h(p2Var, am.aU);
                jVar.f21855d = jCurrentTimeMillis2 <= jH && jH <= jB;
            }
            o oVar = (o) d.f21835b.getValue();
            dh.a aVar = new dh.a(z10, jVar);
            b bVar = new b(jCurrentTimeMillis, jVar, z10);
            oVar.getClass();
            String[] strArr = k.f36809a;
            ah.a.f(143649476182016L, strArr);
            ah.a.f(143679540953088L, strArr);
            n nVar2 = b0.f35783a;
            String strF = vh.k.f();
            ah.a.f(143761145331712L, strArr);
            String strA = b0.a(strF);
            MessageDigest messageDigest = MessageDigest.getInstance(ah.a.f(143821274873856L, strArr));
            byte[] bytes = androidx.appcompat.widget.y.e("^", strA).getBytes(xc.a.f36811b);
            ah.a.f(143855634612224L, strArr);
            byte[] bArrDigest = messageDigest.digest(bytes);
            ah.a.f(143915764154368L, strArr);
            String strZ = dc.k.z(bArrDigest, ah.a.f(143967303761920L, strArr), new d4(2));
            String strF2 = ah.a.f(143971598729216L, strArr);
            cc.j jVar2 = new cc.j(ah.a.f(143997368532992L, strArr), String.valueOf(vh.k.c()));
            cc.j jVar3 = new cc.j(ah.a.f(144031728271360L, strArr), strZ);
            String strF3 = ah.a.f(144057498075136L, strArr);
            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
            o.b(new zf.a((String) null, strF2, dc.b0.g(jVar2, jVar3, new cc.j(strF3, studio.scillarium.ottnavigator.b.a.a().j())), false), new ch.n(strA, bVar, aVar, 0), 2);
        }
    }

    @Override // dh.j.a
    public final e a() {
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        studio.scillarium.ottnavigator.b.a.a();
        return new e(new d0(this, 1));
    }

    @Override // dh.j.a
    public final void c() {
        j jVar = this.f21858a;
        if (jVar == null) {
            ah.a.f(26375394164736L, k.f36809a);
            jVar = null;
        }
        a.a(true, jVar);
    }
}
