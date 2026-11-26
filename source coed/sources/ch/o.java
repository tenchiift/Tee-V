package ch;

import ag.g0;
import cc.r;
import java.util.Collections;
import java.util.Map;

/* JADX INFO: loaded from: classes4.dex */
public final class o {

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final boolean f5964a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f5965b;

        public a(boolean z10, String str) {
            ah.a.f(143628001345536L, xa.k.f36809a);
            this.f5964a = z10;
            this.f5965b = str;
        }
    }

    public static void a(zf.a aVar, pc.p pVar, pc.l lVar) {
        int i10 = 0;
        ((zf.h.a) zf.h.f37654a.getValue()).a(aVar, new l(pVar, i10), new m(lVar, i10));
    }

    public static /* synthetic */ void b(zf.a aVar, pc.l lVar, int i10) {
        if ((i10 & 4) != 0) {
            lVar = null;
        }
        a(aVar, null, lVar);
    }

    public final void c(String str, Map<String, String> map, pc.l<? super Map<String, String>, r> lVar) {
        cc.n nVar = g0.f588c;
        xa.k.a(144675973365760L);
        oe.a aVarA = oe.g.a();
        try {
            aVarA.m((int) ((System.currentTimeMillis() + g0.f586a) / ((long) 1000)));
            aVarA.u(str);
            aVarA.u(vh.k.f());
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            aVarA.u(studio.scillarium.ottnavigator.b.a.a().j());
            aVarA.u(studio.scillarium.ottnavigator.b.a.a().k());
            studio.scillarium.ottnavigator.b.a.a().getClass();
            aVarA.m(26033008);
            aVarA.v(studio.scillarium.ottnavigator.b.a.a().l() ? (byte) -61 : (byte) -62);
            dh.j jVar = studio.scillarium.ottnavigator.b.a.a().f33464a;
            int i10 = 0;
            aVarA.k(jVar != null ? (byte) jVar.b() : (byte) 0);
            aVarA.p(map.size());
            for (Map.Entry<String, String> entry : map.entrySet()) {
                String key = entry.getKey();
                String value = entry.getValue();
                aVarA.u(key);
                aVarA.u(value);
            }
            String strA = c.a(aVarA.F());
            aVarA.close();
            String[] strArr = xa.k.f36809a;
            b(new zf.a((String) null, ah.a.f(144693153234944L, strArr), Collections.singletonMap(ah.a.f(144714628071424L, strArr), strA), false), new e(i10, lVar, this), 2);
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                jd.a.c(aVarA, th2);
                throw th3;
            }
        }
    }
}
