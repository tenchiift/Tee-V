package ch;

import ag.g0;
import ag.h0;
import ag.y;
import ah.c5;
import ah.e2;
import ah.p2;
import ah.r0;
import ah.s0;
import ah.w;
import android.app.Activity;
import android.os.PowerManager;
import android.util.JsonReader;
import cc.r;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import kg.f3;
import kg.g3;
import lh.v;
import og.b0;
import oh.d4;
import oh.k4;
import oh.n1;
import sh.g2;
import sh.w4;
import sh.x0;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.StudioActivity;
import studio.scillarium.ottnavigator.ui.views.ChannelInfoQuickSwitchView;
import wh.k0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class f implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5944a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f5945b;

    public /* synthetic */ f(Object obj, int i10) {
        this.f5944a = i10;
        this.f5945b = obj;
    }

    public /* synthetic */ f(List list, o oVar) {
        this.f5944a = 0;
        this.f5945b = list;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.a
    public final Object invoke() {
        int i10 = 2;
        int i11 = 0;
        switch (this.f5944a) {
            case 0:
                List<String> list = (List) this.f5945b;
                ArrayList arrayList = new ArrayList(dc.m.O(list));
                for (String str : list) {
                    arrayList.add(xc.n.z(str, '^') ? new cc.j(Integer.valueOf(h0.A(0, xc.n.h0(str, '^')) & 1731213112), xc.n.c0('^', str, str)) : new cc.j(Integer.valueOf(h0.A(0, str) & 1731213112), null));
                }
                int size = arrayList.size();
                int i12 = 0;
                while (i12 < size) {
                    Object obj = arrayList.get(i12);
                    i12++;
                    cc.j jVar = (cc.j) obj;
                    int iIntValue = ((Number) jVar.f5588a).intValue();
                    if (iIntValue == 4128) {
                        e2.f761a.getClass();
                        e2.g();
                    } else if (iIntValue == 16782632) {
                        e2 e2Var = e2.f761a;
                        long jM = h0.m(h0.t(18), h0.t(22));
                        e2Var.getClass();
                        e2.h(jM);
                    } else if (iIntValue == 623912704) {
                        fg.b bVar = s0.f1009a;
                        if (bVar == null) {
                            bVar = null;
                        }
                        bVar.f22867e = false;
                    } else if (iIntValue != 1160779048) {
                        cc.n nVar = g0.f588c;
                        xa.k.a(145680995713024L);
                    } else {
                        e2.i(e2.f761a);
                    }
                }
                return r.f5602a;
            case 1:
                studio.scillarium.ottnavigator.b bVar2 = (studio.scillarium.ottnavigator.b) this.f5945b;
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                cc.n nVar2 = g0.f588c;
                e2.f761a.getClass();
                p2 p2Var = e2.f764d;
                String[] strArr = xa.k.f36809a;
                String strF = ah.a.f(27981711933440L, strArr);
                p2Var.getClass();
                if (h0.s(12) + (((long) h0.A(0, h0.E(p2.i(strF)))) * 1000) >= System.currentTimeMillis() + g0.f586a) {
                    return r.f5602a;
                }
                cg.k.l(ah.a.f(27998891802624L, strArr), String.valueOf((int) ((System.currentTimeMillis() + g0.f586a) / ((long) 1000))));
                if (bVar2.l()) {
                    g0.c(h0.t(2), new w(i10));
                }
                return r.f5602a;
            case 2:
                studio.scillarium.ottnavigator.c cVar = (studio.scillarium.ottnavigator.c) this.f5945b;
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, r>> jVar2 = studio.scillarium.ottnavigator.c.o0;
                cVar.m0(true, false);
                return r.f5602a;
            case 3:
                StudioActivity studioActivity = (StudioActivity) this.f5945b;
                int i13 = StudioActivity.u;
                b0.j(ah.a.f(2508260900864L, xa.k.f36809a));
                studioActivity.f33433o = null;
                studioActivity.t();
                studioActivity.w();
                return r.f5602a;
            case 4:
                ((studio.scillarium.ottnavigator.f) this.f5945b).i(2);
                return r.f5602a;
            case 5:
                return new gg.a(((vh.p.a) this.f5945b).f35965c);
            case 6:
                ((x0) this.f5945b).invoke();
                return r.f5602a;
            case 7:
                new kg.i().a((Activity) this.f5945b, null);
                return r.f5602a;
            case 8:
                n1 n1Var = (n1) this.f5945b;
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.mass_hide_header), new c5(n1Var, 7), 4);
                ng.c cVar2 = n1Var.f30451b;
                sh.h.h(hVar, cVar2 != null ? cVar2.f29018b : null, null, 2);
                return hVar;
            case 9:
                d4 d4Var = (d4) this.f5945b;
                jh.j jVar3 = d4Var.f30236l0;
                y<jh.j> yVar = (jVar3 != null ? jVar3 : null).f25968d;
                ArrayList arrayList2 = new ArrayList();
                Iterator it = yVar.iterator();
                while (true) {
                    y.a aVar = (y.a) it;
                    if (!aVar.hasNext()) {
                        break;
                    }
                    Object next = aVar.next();
                    jh.j jVar4 = (jh.j) next;
                    if (!d4Var.f30241r0) {
                        e2.f761a.getClass();
                        if (!e2.f768h.z(jVar4)) {
                        }
                    }
                    arrayList2.add(next);
                }
                ArrayList arrayList3 = new ArrayList(dc.m.O(arrayList2));
                int size2 = arrayList2.size();
                while (i11 < size2) {
                    Object obj2 = arrayList2.get(i11);
                    i11++;
                    jh.j jVar5 = (jh.j) obj2;
                    arrayList3.add(new cc.j(jVar5.f25967c.f22868a, jVar5));
                }
                return arrayList3;
            case 10:
                k4 k4Var = (k4) this.f5945b;
                g3.a.c(g3.f26686i, g3.f26782y4, "auto");
                k4Var.f30410a.X(false);
                return r.f5602a;
            case 11:
                ChannelInfoQuickSwitchView channelInfoQuickSwitchView = (ChannelInfoQuickSwitchView) this.f5945b;
                int i14 = ChannelInfoQuickSwitchView.f33673f;
                return new ChannelInfoQuickSwitchView.c(channelInfoQuickSwitchView);
            case 12:
                sh.d dVar = (sh.d) this.f5945b;
                PowerManager.WakeLock wakeLock = dVar.f32753d;
                if (wakeLock != null) {
                    w4 w4Var = dVar.f32751b;
                    if (w4Var == null) {
                        w4Var = null;
                    }
                    Activity activity = w4Var.f33341a;
                    try {
                        wakeLock.release();
                    } catch (Exception e10) {
                        cc.n nVar3 = g0.f588c;
                        g0.b(e10, null);
                    }
                    dVar.f32753d = null;
                    activity.getWindow().clearFlags(128);
                    break;
                }
                dVar.i();
                return r.f5602a;
            case 13:
                w4 w4Var2 = ((sh.w) this.f5945b).f32751b;
                (w4Var2 != null ? w4Var2 : null).dismiss();
                return r.f5602a;
            case 14:
                ((v) this.f5945b).j();
                return r.f5602a;
            case 15:
                g2 g2Var = (g2) this.f5945b;
                f3.f26608e.e(null);
                r0.b bVar5 = r0.f995a;
                r0.d();
                ah.k kVar = ah.k.f868a;
                ah.k.a();
                pc.a<r> aVar2 = g2Var.f32794b;
                if (aVar2 != null) {
                    aVar2.invoke();
                }
                return r.f5602a;
            case 16:
                JsonReader jsonReader = (JsonReader) this.f5945b;
                HashMap map = new HashMap();
                cc.n nVar4 = ag.k.f605a;
                ag.k.d(jsonReader, new ag.e(jsonReader, map));
                return map;
            default:
                ((k0) this.f5945b).b();
                return r.f5602a;
        }
    }
}
