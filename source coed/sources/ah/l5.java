package ah;

import android.os.Handler;
import java.security.SecureRandom;
import java.security.Security;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLContext;
import okhttp3.CacheControl;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView;
import wh.k0.b;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class l5 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f887a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f888b;

    public /* synthetic */ l5(fg.c cVar, q5 q5Var) {
        this.f887a = 0;
        this.f888b = cVar;
    }

    public /* synthetic */ l5(Object obj, int i10) {
        this.f887a = i10;
        this.f888b = obj;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.a
    public final Object invoke() {
        cg.t tVar;
        String strConcat;
        int i10 = this.f887a;
        int i11 = 4;
        String[] strArr = xa.k.f36809a;
        Object obj = this.f888b;
        switch (i10) {
            case 0:
                fg.c cVar = (fg.c) obj;
                List listSingletonList = Collections.singletonList(cVar);
                cg.l lVar = cg.l.f5875l;
                lVar.getClass();
                cg.w wVarB = cg.k.b(lVar, null);
                Iterable iterable = (wVarB == null || (tVar = (cg.t) wVarB.f5920d) == null) ? dc.u.f21755a : tVar.f5908b;
                ArrayList arrayList = new ArrayList();
                for (Object obj2 : iterable) {
                    fg.c cVar2 = (fg.c) obj2;
                    if (!kotlin.jvm.internal.l.a(cVar2.f22868a, cVar.f22868a) || cVar2.j != cVar.j || cVar2.f22877k != cVar.f22877k || !kotlin.jvm.internal.l.a(cVar2.f22878l, cVar.f22878l)) {
                        arrayList.add(obj2);
                    }
                }
                cg.l.f5875l.a(new cg.w((fg.c) null, (Map) null, new cg.t(dc.s.s0(dc.s.l0(arrayList, listSingletonList), 50)), 7));
                return cc.r.f5602a;
            case 1:
                return CacheControl.Companion.parse(((g3.a) obj).f23094f);
            case 2:
                studio.scillarium.ottnavigator.b bVar = (studio.scillarium.ottnavigator.b) obj;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                vh.y0.a(false, null);
                String strF = vh.k.f();
                CopyOnWriteArrayList<xh.c> copyOnWriteArrayList = xh.b.f36922a;
                cc.n nVar = vh.b0.f35783a;
                xh.b.c(vh.b0.a(strF));
                if (kg.a.f26499f) {
                    bg.f fVar = bg.f.f4679a;
                    int iHashCode = strF != null ? strF.hashCode() : 0;
                    a4.c.e(36);
                    long j = ((long) iHashCode) & 4294967295L;
                    if (j >= 0) {
                        a4.c.e(36);
                        strConcat = Long.toString(j, 36);
                    } else {
                        long j10 = 36;
                        long j11 = ((j >>> 1) / j10) << 1;
                        long j12 = j - (j11 * j10);
                        if (j12 >= j10) {
                            j12 -= j10;
                            j11++;
                        }
                        a4.c.e(36);
                        String string = Long.toString(j11, 36);
                        a4.c.e(36);
                        strConcat = string.concat(Long.toString(j12, 36));
                    }
                    bg.f.f4683e = strConcat;
                }
                if (kg.g3.f26772x.l(true)) {
                    try {
                        vh.u0 u0Var = new vh.u0();
                        HttpsURLConnection.setDefaultHostnameVerifier(new vh.s0());
                        SSLContext sSLContext = SSLContext.getInstance(a.f(12073153069056L, strArr));
                        if (sSLContext != null) {
                            sSLContext.init(null, new vh.u0[]{u0Var}, new SecureRandom());
                            HttpsURLConnection.setDefaultSSLSocketFactory(sSLContext.getSocketFactory());
                            bg.f.f4686h.add(new m3(11, sSLContext, u0Var));
                        }
                        SSLContext sSLContext2 = SSLContext.getInstance(a.f(12090332938240L, strArr));
                        if (sSLContext2 != null) {
                            sSLContext2.init(null, new vh.u0[]{u0Var}, new SecureRandom());
                            HttpsURLConnection.setDefaultSSLSocketFactory(sSLContext2.getSocketFactory());
                        }
                    } catch (Exception e10) {
                        ag.g0.b(e10, null);
                    }
                    break;
                }
                try {
                    System.setProperty(a.f(12107512807424L, strArr), a.f(12214886989824L, strArr));
                    Security.setProperty(a.f(12240656793600L, strArr), a.f(12386685681664L, strArr));
                    break;
                } catch (Exception e11) {
                    ag.g0.b(e11, null);
                }
                e2.f(e2.f761a, new i4(bVar, 2));
                dh.j jVar = bVar.f33464a;
                if (jVar != null) {
                    jVar.f();
                }
                og.j.a(bVar);
                int iD = kg.f3.f26604c.d();
                cc.n nVar2 = ag.g0.f588c;
                long j13 = ((long) iD) * 1000;
                Integer num = 10;
                if (j13 + ((long) (num.doubleValue() * 1000)) >= System.currentTimeMillis() + ag.g0.f586a) {
                    CopyOnWriteArrayList<d1.a> copyOnWriteArrayList2 = d1.f732a;
                    d1.b(new o5(i11));
                }
                CopyOnWriteArrayList<d1.a> copyOnWriteArrayList3 = d1.f732a;
                d1.b(new f(3));
                return cc.r.f5602a;
            case 3:
                int i12 = PlayerActivity.O;
                return new lh.e((PlayerActivity) obj);
            case 4:
                boolean z10 = vh.m1.f35931a;
                return Double.valueOf(((Number) vh.m1.v(((studio.scillarium.ottnavigator.f) obj).f33538a).f5588a).intValue());
            case 5:
                ((studio.scillarium.ottnavigator.i) obj).f33616b.h();
                return cc.r.f5602a;
            case 6:
                return new cc.j((ng.c) obj, null);
            case 7:
                mg.h hVar = (mg.h) obj;
                hVar.b(hVar.f28375a, new mg.n(true, false, false, false, false, 62));
                return cc.r.f5602a;
            case 8:
                ((nh.o) obj).f29152a.w(false);
                return cc.r.f5602a;
            case 9:
                nh.d0 d0Var = (nh.d0) obj;
                PlayerLayerOverlayView playerLayerOverlayView = d0Var.f29107a.f29189a.f33406t;
                if (playerLayerOverlayView == null) {
                    playerLayerOverlayView = null;
                }
                playerLayerOverlayView.a(null);
                d0Var.f29107a.j(kg.e3.P);
                return cc.r.f5602a;
            case 10:
                og.a0.a aVar = (og.a0.a) obj;
                String str = aVar.f29893h;
                if (str == null) {
                    return null;
                }
                String strF2 = aVar.f29894i;
                if (strF2 == null) {
                    strF2 = a.f(100536594464768L, strArr);
                }
                ag.c0 c0VarA = ag.c0.a.a(4, a.f(100570954203136L, strArr), null);
                ag.c0.c(c0VarA, strF2);
                ag.c0.c(c0VarA, str);
                ag.c0.c(c0VarA, a.f(100626788777984L, strArr));
                return c0VarA.f570a.build();
            case 11:
                e2.f761a.getClass();
                e2.f764d.getClass();
                p2.n((ng.e) obj, null);
                return cc.r.f5602a;
            case 12:
                oh.l1 l1Var = (oh.l1) obj;
                l1Var.f30416a.postDelayed(l1Var, 50L);
                return cc.r.f5602a;
            case 13:
                return Boolean.valueOf(oh.u3.c((jh.j) obj, new kg.v1(29)));
            case 14:
                oh.d4 d4Var = (oh.d4) obj;
                jh.j jVar2 = d4Var.f30236l0;
                if (jVar2 == null) {
                    jVar2 = null;
                }
                oh.d4.V(d4Var, jVar2, null, 6);
                return cc.r.f5602a;
            case 15:
                kg.g3.a aVar2 = kg.g3.f26686i;
                kg.g3 g3Var = kg.g3.f26788z4;
                kg.g3.a.c(aVar2, g3Var, Boolean.valueOf(!g3Var.l(true)));
                ((oh.k4) obj).f30410a.X(false);
                return cc.r.f5602a;
            case 16:
                ((vh.r0) obj).e();
                return cc.r.f5602a;
            default:
                cc.n nVar3 = ag.g0.f588c;
                Integer num2 = -1;
                long jLongValue = num2.longValue();
                wh.k0.b bVar3 = ((wh.k0) obj).new b();
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(bVar3);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(bVar3, jLongValue);
                }
                return cc.r.f5602a;
        }
    }
}
