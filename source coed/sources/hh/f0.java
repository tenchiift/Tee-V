package hh;

import ah.n5;
import android.app.Activity;
import com.applovin.impl.v8;
import java.text.SimpleDateFormat;
import java.util.List;
import sh.a3;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class f0 {
    public static void a(final Activity activity, final ag.a0 a0Var, final String str, final pc.a aVar, final pc.p pVar) {
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        sh.h hVar = new sh.h(com.applovin.impl.mediation.ads.d.c(R.string.cfg_time_shift_from_utc, " (TZ)"), aVar, 4);
        if (str != null) {
            sh.h.h(hVar, str, null, 2);
        }
        if (a0Var != null) {
            ag.x<SimpleDateFormat> xVar = vh.n.f35940a;
            sh.h.h(hVar, vh.n.a(a0Var.f565a), null, 2);
        }
        final int i10 = -12;
        while (i10 < 13) {
            sh.h hVar2 = hVar;
            sh.h.d(hVar2, v8.c(i10, ":00"), null, null, false, false, null, null, null, null, null, null, false, null, null, false, new pc.a() { // from class: hh.c0
                @Override // pc.a
                public final Object invoke() {
                    pVar.invoke(Integer.valueOf(i10), 0);
                    return cc.r.f5602a;
                }
            }, 65534);
            i10++;
            hVar = hVar2;
        }
        sh.h hVar3 = hVar;
        sh.h.d(hVar3, "Input your own value", null, null, false, false, null, null, null, null, null, null, false, null, null, false, new pc.a() { // from class: hh.d0
            @Override // pc.a
            public final Object invoke() {
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                a3 a3Var = new a3(com.applovin.impl.mediation.ads.d.c(R.string.cfg_time_shift_from_utc, " (TZ)"), false, null, 14);
                a3.p(a3Var, null, 1);
                Activity activity2 = activity;
                ag.a0 a0Var2 = a0Var;
                String str2 = str;
                pc.a aVar2 = aVar;
                pc.p pVar2 = pVar;
                a3Var.q(activity2, new j(activity2, a0Var2, str2, aVar2, pVar2), new e0(pVar2, 0));
                return cc.r.f5602a;
            }
        }, 65534);
        hVar3.g(activity);
    }

    public static wc.f b(List list, ng.e eVar, final long j) {
        ag.z<String, String> zVar;
        String strD;
        ag.a0 a0VarC = c(eVar.q().f904m);
        if (a0VarC == null) {
            String strA = eVar.a("sh");
            Integer numN = null;
            a0VarC = c(strA != null ? xc.k.n(10, strA) : null);
            if (a0VarC == null) {
                og.m mVarA = og.a0.a(eVar);
                if (mVarA != null) {
                    og.a0.a aVar = mVarA.f30064a;
                    if (aVar == null) {
                        aVar = null;
                    }
                    if (aVar != null && (zVar = aVar.f29897m) != null && (strD = zVar.d("e:s")) != null) {
                        numN = xc.k.n(10, strD);
                    }
                }
                a0VarC = c(numN);
            }
        }
        cc.n nVar = ag.g0.f588c;
        final long jCurrentTimeMillis = System.currentTimeMillis() + ag.g0.f586a;
        return wc.q.B(new wc.t(wc.q.B(new dc.r(list), new n5(4)), new a0(a0VarC, 0)), new pc.l() { // from class: hh.b0
            @Override // pc.l
            public final Object invoke(Object obj) {
                fg.c cVar = (fg.c) obj;
                return Boolean.valueOf(cVar.f22874g >= j || cVar.f22875h >= jCurrentTimeMillis);
            }
        });
    }

    public static ag.a0 c(Integer num) {
        if (num == null || num.intValue() == 0) {
            return null;
        }
        return new uc.f(-12, 12, 1).a(num.intValue()) ? new ag.a0(ag.h0.s(num)) : new ag.a0((long) (num.doubleValue() * 1000));
    }
}
