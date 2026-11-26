package ug;

import ag.g0;
import ag.h0;
import ag.k;
import android.util.Base64;
import bg.f;
import cc.r;
import fh.g;
import gh.d;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.StringReader;
import java.util.Map;
import java.util.regex.Pattern;
import jh.j;
import kotlin.jvm.internal.a0;
import ng.e;
import pc.p;
import xc.l;
import xc.n;

/* JADX INFO: loaded from: classes4.dex */
public final class b {
    /* JADX WARN: Multi-variable type inference failed */
    public static void a(final e eVar, Integer num, final j jVar, int i10) {
        String strA;
        T t10;
        String str;
        if ((i10 & 1) != 0) {
            eVar = null;
        }
        Integer num2 = num;
        if ((i10 & 2) != 0) {
            num2 = null;
        }
        if ((i10 & 4) != 0) {
            jVar = null;
        }
        if (eVar == null || (strA = eVar.a("lz-at-ur")) == null) {
            strA = jVar != null ? jVar.a("lz-at-ur") : null;
            if (strA == null) {
                return;
            }
        }
        Object obj = num2;
        if (n.y(strA, "{fromUnix}", false)) {
            if (num2 == null) {
                obj = "";
            }
            strA = l.t(strA, "{fromUnix}", String.valueOf(obj), false);
        }
        final a0 a0Var = new a0();
        if (eVar == null || (str = eVar.f29049g) == null) {
            t10 = jVar != null ? jVar.j : 0;
        }
        t10 = str;
        a0Var.f27018a = t10;
        cc.n nVar = g0.f588c;
        String strE = h0.E(f.a(strA, null, null, 62));
        if (strE == null) {
            return;
        }
        if (Pattern.compile("^[a-zA-Z0-9+/=\\n]+$").matcher(strE).matches()) {
            try {
                String strE2 = h0.E(new String(Base64.decode(strE, 0), xc.a.f36811b));
                if (strE2 != null) {
                    strE = strE2;
                }
            } catch (IOException | IllegalArgumentException unused) {
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
        p pVar = new p() { // from class: ug.a
            /* JADX WARN: Type inference failed for: r5v2, types: [T, java.lang.String] */
            @Override // pc.p
            public final Object invoke(Object obj2, Object obj3) {
                String str2;
                Map map = (Map) obj2;
                cc.n nVar2 = g.f22922a;
                a0Var.f27018a = g.a.a((String) obj3, map);
                for (g.b bVar : g.b.W) {
                    String str3 = bVar.f22947c;
                    if (str3 != null && (str2 = (String) map.get(bVar)) != null) {
                        e eVar2 = eVar;
                        if (eVar2 != null) {
                            eVar2.b(str3, str2);
                        }
                        j jVar2 = jVar;
                        if (jVar2 != null) {
                            jVar2.b(str3, str2);
                        }
                    }
                }
                return r.f5602a;
            }
        };
        gh.f fVar = new gh.f(null, pVar, 11);
        if (n.Z(strE, '{')) {
            d dVar = new d(fVar);
            cc.n nVar2 = k.f605a;
            cc.j<Map<g.b, String>, String> jVarB = dVar.b(k.f(strE));
            if (jVarB != null) {
                pVar.invoke((Map) jVarB.f5588a, (String) jVarB.f5589b);
            }
            r rVar = r.f5602a;
        } else {
            new g(new BufferedReader(new StringReader(strE)), fVar);
        }
        if (eVar != null) {
            eVar.f29049g = (String) a0Var.f27018a;
        }
        if (jVar != null) {
            jVar.j = (String) a0Var.f27018a;
        }
    }
}
