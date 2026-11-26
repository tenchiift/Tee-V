package ah;

import android.app.Activity;
import android.os.Handler;
import android.util.JsonReader;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.Semaphore;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class w4 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1078a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f1079b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f1080c;

    public /* synthetic */ w4(int i10, Object obj, Object obj2) {
        this.f1078a = i10;
        this.f1079b = obj;
        this.f1080c = obj2;
    }

    /* JADX WARN: Code duplicated, block: B:84:0x02a6  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v42, types: [T, java.lang.String] */
    @Override // pc.a
    public final Object invoke() {
        long jCurrentTimeMillis;
        ng.h hVar;
        String string;
        int i10 = this.f1078a;
        Object obj = this.f1080c;
        Object obj2 = this.f1079b;
        switch (i10) {
            case 0:
                ((d5) obj2).H(new k4((og.a0.a) obj, 0));
                return cc.r.f5602a;
            case 1:
                Activity activity = (Activity) obj2;
                l5 l5Var = new l5((ng.e) obj, 11);
                if (kg.g3.Y.l(true)) {
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    if (studio.scillarium.ottnavigator.b.a.a().l()) {
                        cc.n nVar = x3.f1092a;
                        if (x3.c(2)) {
                            boolean z10 = vh.m1.f35931a;
                            vh.m1.B(activity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.editing_is_restricted), null);
                            x3.d(activity, 2, true, new ng.a(l5Var, 1));
                        } else {
                            l5Var.invoke();
                        }
                    } else {
                        l5Var.invoke();
                    }
                } else {
                    l5Var.invoke();
                }
                return cc.r.f5602a;
            case 2:
                ((pc.l) obj2).invoke((ng.e) obj);
                return cc.r.f5602a;
            case 3:
                oh.d4 d4Var = (oh.d4) obj2;
                sh.x xVar = (sh.x) obj;
                LinkedHashSet linkedHashSet = new LinkedHashSet();
                jh.j jVar = d4Var.f30236l0;
                Iterator it = (jVar != null ? jVar : null).f25968d.iterator();
                while (true) {
                    ag.y.a aVar = (ag.y.a) it;
                    if (!aVar.hasNext()) {
                        break;
                    }
                    List<String> listG = ((jh.j) aVar.next()).f25967c.g();
                    if (listG != null) {
                        for (String lowerCase : listG) {
                            if (lowerCase.length() != 0) {
                                lowerCase = lowerCase.toLowerCase(Locale.getDefault());
                            }
                            linkedHashSet.add(lowerCase);
                        }
                    }
                }
                xVar.b();
                if (linkedHashSet.size() > 1) {
                    cc.n nVar2 = ag.g0.f588c;
                    Integer num = -1;
                    long jLongValue = num.longValue();
                    oh.h4 h4Var = new oh.h4(d4Var, linkedHashSet);
                    if (jLongValue <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(h4Var);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(h4Var, jLongValue);
                    }
                }
                return cc.r.f5602a;
            case 4:
                sh.q1 q1Var = (sh.q1) obj2;
                nh.u uVar = q1Var.f33159e;
                m1 m1VarQ = uVar.f29190b.q();
                m1VarQ.getClass();
                int i11 = kotlin.jvm.internal.l.a(((pg.m) obj).f31045w, Boolean.TRUE) ? -1 : 1;
                m1VarQ.d(i11 != 0 ? Integer.valueOf(i11) : null, "tun");
                cc.r rVar = cc.r.f5602a;
                e2.f761a.getClass();
                v1 v1Var = e2.f769i;
                v1Var.getClass();
                cc.n nVar3 = ag.g0.f588c;
                v1Var.f1057f.a();
                og.i0.a.c(1, uVar, new ch.m(q1Var, 6));
                return cc.r.f5602a;
            case 5:
                ((sh.h2) obj2).r((Activity) obj);
                return cc.r.f5602a;
            case 6:
                nh.u uVar2 = (nh.u) obj2;
                PlayerActivity playerActivity = (PlayerActivity) obj;
                ng.h hVar2 = uVar2.f29192d;
                if (hVar2 != null) {
                    jCurrentTimeMillis = hVar2.v();
                } else {
                    cc.n nVar4 = ag.g0.f588c;
                    jCurrentTimeMillis = System.currentTimeMillis() + ag.g0.f586a;
                }
                e2.f761a.getClass();
                v0 v0Var = e2.f766f;
                ng.e eVar = uVar2.f29190b;
                ng.h hVar3 = uVar2.f29192d;
                long jP = hVar3 != null ? hVar3.p() : 0L;
                v0Var.getClass();
                fg.c cVarG = v0.g(eVar, jCurrentTimeMillis - (jP / ((long) 2)), true);
                if (cVarG == null) {
                    Semaphore semaphore = vh.h0.f35876a;
                    hVar = vh.h0.a(jCurrentTimeMillis, uVar2.f29190b);
                } else {
                    hVar = new ng.h(cVarG);
                }
                ng.h hVar4 = hVar;
                long jU = hVar4.u();
                long jV = hVar4.v();
                cc.n nVar5 = ag.g0.f588c;
                long jCurrentTimeMillis2 = System.currentTimeMillis() + ag.g0.f586a;
                if (jU > jCurrentTimeMillis2 || jCurrentTimeMillis2 > jV) {
                    PlayerActivity.B(playerActivity, 1, hVar4, uVar2.f29190b, uVar2.f29193e, 1, 0L, false, 96);
                } else {
                    PlayerActivity.B(playerActivity, 0, null, uVar2.f29190b, uVar2.f29193e, 1, 0L, false, 96);
                }
                playerActivity.w(true);
                return cc.r.f5602a;
            case 7:
                String str = (String) obj2;
                vh.r0 r0Var = (vh.r0) obj;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_codec);
                String[] strArr = xa.k.f36809a;
                a.f(10359461117952L, strArr);
                sh.h hVar5 = new sh.h(string2, new c1(r0Var, 15), 4);
                kg.g3.f26686i.getClass();
                for (Map.Entry entry : kg.g3.a.g().entrySet()) {
                    String str2 = (String) entry.getKey();
                    int iIntValue = ((Number) ((cc.j) entry.getValue()).f5589b).intValue();
                    if (iIntValue == 0) {
                        string = a.f(10423885627392L, strArr);
                    } else {
                        studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                        string = studio.scillarium.ottnavigator.b.a.a().getString(iIntValue);
                        a.f(10428180594688L, strArr);
                    }
                    sh.h.d(hVar5, string, null, null, false, false, null, null, null, null, null, Boolean.valueOf(str.equals(str2)), false, null, null, false, new jg.q1(str2, str, r0Var, 5), 64510);
                }
                hVar5.g(r0Var.f35981a);
                return cc.r.f5602a;
            case 8:
                wh.a.c(new v(8, (String) obj2, (wh.k) obj));
                return cc.r.f5602a;
            default:
                JsonReader jsonReader = (JsonReader) obj2;
                kotlin.jvm.internal.a0 a0Var = new kotlin.jvm.internal.a0();
                a0Var.f27018a = a.f(1309965025280L, xa.j.f36808a);
                kotlin.jvm.internal.z zVar = new kotlin.jvm.internal.z();
                cc.n nVar6 = ag.k.f605a;
                ag.k.d(jsonReader, new vg.h0(a0Var, jsonReader, zVar, (String) obj));
                return new wh.t0.a((String) a0Var.f27018a, zVar.f27030a);
        }
    }
}
