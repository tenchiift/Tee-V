package vh;

import ah.c5;
import ah.e2;
import ah.q5;
import ah.t2;
import ah.w4;
import android.annotation.SuppressLint;
import android.app.Activity;
import android.os.Handler;
import android.view.View;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.Semaphore;
import kg.e3;
import kg.f3;
import kg.g3;
import sh.g4;
import sh.w1;
import studio.scillarium.ottnavigator.MainActivity;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.Bread;
import studio.scillarium.ottnavigator.ui.views.PlayerHud;

/* JADX INFO: loaded from: classes4.dex */
public final class h0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Semaphore f35876a = new Semaphore(1);

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ld.v f35877a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final kd.a f35878b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final kd.a f35879c;

        public a(ld.v vVar, kd.a aVar, kd.a aVar2) {
            String[] strArr = xa.k.f36809a;
            ah.a.f(18154826760192L, strArr);
            ah.a.f(18184891531264L, strArr);
            ah.a.f(18262200942592L, strArr);
            this.f35877a = vVar;
            this.f35878b = aVar;
            this.f35879c = aVar2;
        }

        public final String a(String str, String str2, String str3) {
            try {
                kd.a aVar = this.f35878b;
                String[] strArr = xa.k.f36809a;
                LinkedHashMap linkedHashMapA = aVar.a(dc.b0.h(new cc.j(ah.a.f(18850611462144L, strArr), ah.a.f(18897856102400L, strArr)), new cc.j(ah.a.f(18906446036992L, strArr), str2), new cc.j(ah.a.f(18953690677248L, strArr), "<DIDL-Lite xmlns:dc=\"http://purl.org/dc/elements/1.1/\" xmlns:upnp=\"urn:schemas-upnp-org:metadata-1-0/upnp/\" xmlns=\"urn:schemas-upnp-org:metadata-1-0/DIDL-Lite/\" xmlns:dlna=\"urn:schemas-dlna-org:metadata-1-0/\"><item id=\"123\" parentID=\"0\" restricted=\"1\"><upnp:class>object.item.videoItem</upnp:class><res protocolInfo=\"http-get:*:" + str + ":*\">" + str2 + "</res><dc:title>" + str3 + "</dc:title></item></DIDL-Lite>")), false);
                if (!linkedHashMapA.containsKey(ah.a.f(19035295055872L, strArr))) {
                    linkedHashMapA = null;
                }
                if (linkedHashMapA != null) {
                    return dc.b0.d(ah.a.f(19121194401792L, strArr), linkedHashMapA) + " (" + dc.b0.d(ah.a.f(19207093747712L, strArr), linkedHashMapA) + ")";
                }
                LinkedHashMap linkedHashMapA2 = this.f35879c.a(dc.b0.h(new cc.j(ah.a.f(19323057864704L, strArr), ah.a.f(19370302504960L, strArr)), new cc.j(ah.a.f(19378892439552L, strArr), ah.a.f(19404662243328L, strArr))), true);
                if (!linkedHashMapA2.containsKey(ah.a.f(19413252177920L, strArr))) {
                    linkedHashMapA2 = null;
                }
                if (linkedHashMapA2 == null) {
                    return null;
                }
                return dc.b0.d(ah.a.f(19499151523840L, strArr), linkedHashMapA2) + " (" + dc.b0.d(ah.a.f(19585050869760L, strArr), linkedHashMapA2) + ")";
            } catch (Exception e10) {
                return e10.getMessage();
            }
        }

        public final String toString() {
            return "RemoteDisplay(" + this.f35877a + ")";
        }
    }

    public static final class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ nh.u f35880a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ ng.h f35881b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ boolean f35882c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ long f35883d;

        public b(nh.u uVar, ng.h hVar, boolean z10, long j) {
            this.f35880a = uVar;
            this.f35881b = hVar;
            this.f35882c = z10;
            this.f35883d = j;
        }

        @Override // java.lang.Runnable
        public final void run() {
            long jCurrentTimeMillis;
            nh.u uVar = this.f35880a;
            try {
                og.b0.f(uVar.f29190b.f29045c);
                PlayerActivity playerActivity = uVar.f29189a;
                ng.e eVar = uVar.f29190b;
                Bread bread = uVar.f29193e;
                boolean z10 = this.f35882c;
                ng.h hVar = this.f35881b;
                if (z10) {
                    jCurrentTimeMillis = 0;
                } else {
                    cc.n nVar = ag.g0.f588c;
                    jCurrentTimeMillis = ((System.currentTimeMillis() + ag.g0.f586a) - hVar.u()) - Math.abs(this.f35883d);
                }
                playerActivity.C(eVar, hVar, bread, jCurrentTimeMillis, true);
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ Activity f35884a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ pc.a<String> f35885b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ pc.a<String> f35886c;

        public c(Activity activity, pc.a<String> aVar, pc.a<String> aVar2) {
            this.f35884a = activity;
            this.f35885b = aVar;
            this.f35886c = aVar2;
        }

        public final void a(CopyOnWriteArrayList copyOnWriteArrayList) {
            String[] strArr = xa.k.f36809a;
            ah.a.f(15779709845504L, strArr);
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.wifi_display);
            ah.a.f(15822659518464L, strArr);
            sh.h hVar = new sh.h(string, (pc.a) null, 6);
            Iterator it = copyOnWriteArrayList.iterator();
            while (true) {
                boolean zHasNext = it.hasNext();
                Activity activity = this.f35884a;
                if (!zHasNext) {
                    hVar.g(activity);
                    return;
                }
                a aVar = (a) it.next();
                sh.h.d(hVar, aVar.f35877a.f27741k, null, null, false, false, null, null, null, null, null, null, false, null, null, false, new hh.k(this.f35885b, this.f35886c, aVar, activity, 3), 65534);
            }
        }
    }

    public static ng.h a(long j, ng.e eVar) {
        ah.a.f(14091787698176L, xa.k.f36809a);
        e2.f761a.getClass();
        e2.f766f.getClass();
        ng.h hVarO = ah.v0.o(j, eVar);
        fg.c cVarG = ah.v0.g(eVar, j, true);
        if (cVarG == null || cVarG.f22874g >= hVarO.v()) {
            return hVarO;
        }
        ng.h hVar = new ng.h(hVarO.f29066c, hVarO.f29065b, (int) ((cVarG.f22874g - 1) / ((long) 1000)), eVar.f29043a);
        hVar.f29070g = 6;
        return hVar;
    }

    public static void b(final nh.u uVar, final boolean z10, final long j) {
        ah.a.f(13542031884288L, xa.k.f36809a);
        e2.f(e2.f761a, new pc.a() { // from class: vh.d0
            @Override // pc.a
            public final Object invoke() {
                ng.h hVar;
                nh.u uVar2 = uVar;
                fg.c cVarM = uVar2.m(false);
                if (cVarM == null) {
                    e2.f761a.getClass();
                    hVar = ah.i0.u(e2.f765e, uVar2.f29190b, false, 0L, 6);
                } else {
                    hVar = new ng.h(cVarM);
                }
                cc.n nVar = ag.g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                h0.b bVar = new h0.b(uVar2, hVar, z10, j);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(bVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(bVar, jLongValue);
                }
                return cc.r.f5602a;
            }
        });
    }

    @SuppressLint({"InlinedApi"})
    public static e3 d(int i10, nh.u uVar) {
        if (i10 == 29) {
            return e3.F;
        }
        if (i10 == 54) {
            return e3.E;
        }
        if (k0.f35915a.contains(Integer.valueOf(i10))) {
            e3 e3VarU = g3.f26700k2.u();
            if (uVar == null) {
                return e3VarU;
            }
            PlayerActivity playerActivity = uVar.f29189a;
            PlayerHud playerHud = playerActivity.f33407v;
            if (playerHud == null) {
                playerHud = null;
            }
            if (playerHud == null || playerHud.getVisibility() != 0 || e3VarU != e3.S) {
                return e3VarU;
            }
            playerActivity.w(true);
            return e3.M;
        }
        if (i10 == 21) {
            if (uVar != null && uVar.e()) {
                return g3.f26673f2.u();
            }
            if (uVar == null || !uVar.h()) {
                return g3.f26668e2.u();
            }
            return uVar.f() ? g3.f26668e2.u() : g3.f26673f2.u();
        }
        if (i10 == 22) {
            if (uVar != null && uVar.e()) {
                return g3.f26758u2.u();
            }
            if (uVar == null || !uVar.h()) {
                return g3.f26753t2.u();
            }
            return uVar.f() ? g3.f26753t2.u() : g3.f26758u2.u();
        }
        if (i10 == 19) {
            return g3.B2.u();
        }
        if (i10 == 20) {
            return g3.f26658c2.u();
        }
        if (i10 == 186) {
            return g3.f26718n2.u();
        }
        if (i10 == 184) {
            return g3.f26723o2.u();
        }
        if (i10 == 183) {
            return g3.f26741r2.u();
        }
        if (i10 == 185) {
            return g3.f26747s2.u();
        }
        if (i10 == 84) {
            return g3.f26769w2.u();
        }
        if (i10 == 166) {
            return g3.f26653b2.u();
        }
        if (i10 == 167) {
            return g3.f26648a2.u();
        }
        if (i10 == 229) {
            return e3.P;
        }
        if (i10 == 172 || i10 == 58) {
            return e3.I;
        }
        if (i10 == 82) {
            return g3.f26683h2.u();
        }
        if (i10 == 62 || i10 == 79) {
            return e3.M;
        }
        if (i10 == 114 || i10 == 165) {
            return e3.S;
        }
        if (i10 == 24) {
            return g3.A2.u();
        }
        if (i10 == 25) {
            return g3.f26786z2.u();
        }
        if (i10 == 85) {
            return g3.f26712m2.u();
        }
        if (i10 == 73) {
            return e3.U;
        }
        if (i10 == 131) {
            cc.n nVar = p.f35950a;
            return p.i() ? e3.f26561h : g3.D2.u();
        }
        if (i10 == 132) {
            cc.n nVar2 = p.f35950a;
            return p.i() ? e3.f26561h : g3.E2.u();
        }
        if (i10 == 133) {
            cc.n nVar3 = p.f35950a;
            return p.i() ? e3.f26561h : g3.F2.u();
        }
        if (i10 == 134) {
            cc.n nVar4 = p.f35950a;
            return p.i() ? e3.f26561h : g3.G2.u();
        }
        if (i10 == 135) {
            cc.n nVar5 = p.f35950a;
            return p.i() ? e3.f26561h : g3.H2.u();
        }
        if (i10 == 136) {
            cc.n nVar6 = p.f35950a;
            return p.i() ? e3.f26561h : g3.I2.u();
        }
        if (i10 == 137) {
            cc.n nVar7 = p.f35950a;
            return p.i() ? e3.f26561h : g3.J2.u();
        }
        if (i10 == 138) {
            cc.n nVar8 = p.f35950a;
            return p.i() ? e3.f26561h : g3.K2.u();
        }
        if (i10 == 139) {
            cc.n nVar9 = p.f35950a;
            return p.i() ? e3.f26561h : g3.L2.u();
        }
        if (i10 == 140) {
            cc.n nVar10 = p.f35950a;
            return p.i() ? e3.f26561h : g3.M2.u();
        }
        if (i10 == 141) {
            cc.n nVar11 = p.f35950a;
            return p.i() ? e3.f26561h : g3.N2.u();
        }
        if (i10 == 142) {
            cc.n nVar12 = p.f35950a;
            return p.i() ? e3.f26561h : g3.O2.u();
        }
        if (i10 == 67) {
            return g3.Z1.u();
        }
        if (i10 == 164) {
            return g3.f26694j2.u();
        }
        if (i10 == 88) {
            og.a0 a0Var = og.a0.f29882a;
            return og.a0.f() ? e3.f26582s0 : e3.N;
        }
        if (i10 == 87) {
            og.a0 a0Var2 = og.a0.f29882a;
            return og.a0.f() ? e3.f26580r0 : e3.O;
        }
        if (i10 == 102) {
            return e3.N;
        }
        if (i10 == 103) {
            return e3.O;
        }
        if (i10 == 108 || i10 == 127 || i10 == 126) {
            return e3.Q;
        }
        if (i10 == 86) {
            return e3.f26553b0;
        }
        if (i10 == 76) {
            return e3.j;
        }
        if (i10 == 71) {
            return e3.B;
        }
        if (i10 == 72) {
            return e3.f26574o;
        }
        if (i10 == 92) {
            return g3.f26735q2.u();
        }
        if (i10 == 93) {
            return g3.f26729p2.u();
        }
        if (i10 == 4) {
            return g3.Y1.u();
        }
        if (i10 == 275 || i10 == 89) {
            return g3.x2.u();
        }
        return (i10 == 274 || i10 == 90) ? g3.f26780y2.u() : e3.f26561h;
    }

    public static void e(sh.h hVar, Activity activity, pc.a aVar, pc.a aVar2) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(13816909791232L, strArr);
        ah.a.f(13829794693120L, strArr);
        ah.a.f(13846974562304L, strArr);
        ah.a.f(13868449398784L, strArr);
        cc.n nVar = p.f35950a;
        if (p.k() || !g3.D1.l(true)) {
            return;
        }
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.wifi_display);
        ah.a.f(13889924235264L, strArr);
        String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.wifi_display_desc);
        ah.a.f(13958643712000L, strArr);
        sh.h.d(hVar, string, string2, null, false, true, new gg.a(62), null, null, null, null, null, false, null, null, false, new hh.t(activity, aVar2, aVar, 5), 65484);
    }

    public static void f(Activity activity, ng.e eVar, q5.a aVar, pc.l lVar) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(13567801688064L, strArr);
        ah.a.f(13606456393728L, strArr);
        ah.a.f(13619341295616L, strArr);
        ah.a.f(13640816132096L, strArr);
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.notify_live_sheet_title);
        ah.a.f(13657996001280L, strArr);
        int i10 = 6;
        sh.h hVar = new sh.h(string, (pc.a) null, i10);
        String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.notify_live_sheet_text);
        ah.a.f(13726715478016L, strArr);
        sh.h.d(hVar, string2, aVar.f985a.f22868a, null, false, false, null, null, null, null, null, null, false, null, null, false, new t2(i10, lVar, eVar), 65532);
        hVar.g(activity);
    }

    public static void g(Activity activity, ng.e eVar, ng.h hVar, ng.c cVar) {
        String str;
        String str2;
        String[] strArr = xa.k.f36809a;
        ah.a.f(14126147436544L, strArr);
        ah.a.f(14143327305728L, strArr);
        ah.a.f(14156212207616L, strArr);
        if (activity instanceof PlayerActivity) {
            og.b0.m(ah.a.f(14177687044096L, strArr), eVar.f29045c);
            og.b0.m(ah.a.f(14246406520832L, strArr), hVar.k());
            PlayerActivity playerActivity = (PlayerActivity) activity;
            ng.c cVar2 = eVar.f29048f;
            String str3 = (cVar2 == null && cVar2 == null) ? null : cVar2.f29019c;
            PlayerActivity.B(playerActivity, 1, hVar, eVar, new Bread(str3, eVar.f29043a), 0, 0L, false, 112);
            return;
        }
        if (activity instanceof MainActivity) {
            if (cVar != null) {
                str2 = cVar.f29019c;
            } else {
                ng.c cVar3 = eVar.f29048f;
                str2 = cVar3 != null ? cVar3.f29019c : null;
            }
            nh.u.a.a(activity, 1, eVar, hVar, new Bread(str2, eVar.f29043a), 0L, null, false, false, 0, 992);
            return;
        }
        if (cVar != null) {
            str = cVar.f29019c;
        } else {
            ng.c cVar4 = eVar.f29048f;
            str = cVar4 != null ? cVar4.f29019c : null;
        }
        nh.u.a.a(activity, 1, eVar, hVar, new Bread(str, eVar.f29043a), 0L, null, true, false, 0, 864);
    }

    public static void h(Activity activity, ng.e eVar, ng.h hVar) {
        g(activity, eVar, hVar, eVar.f29048f);
    }

    public static void i(Activity activity, ng.e eVar, ng.c cVar) {
        String str;
        String str2;
        String str3;
        String[] strArr = xa.k.f36809a;
        ah.a.f(14302241095680L, strArr);
        ah.a.f(14319420964864L, strArr);
        if (activity instanceof PlayerActivity) {
            og.b0.m(ah.a.f(14332305866752L, strArr), eVar.f29045c);
            PlayerActivity playerActivity = (PlayerActivity) activity;
            ng.c cVar2 = cVar == null ? eVar.f29048f : cVar;
            if (cVar2 != null) {
                str3 = cVar2.f29019c;
            } else {
                ng.c cVar3 = eVar.f29048f;
                str3 = cVar3 != null ? cVar3.f29019c : null;
            }
            PlayerActivity.B(playerActivity, 0, null, eVar, new Bread(str3, eVar.f29043a), 0, 0L, false, 112);
            return;
        }
        if (activity instanceof MainActivity) {
            if (cVar != null) {
                str2 = cVar.f29019c;
            } else {
                ng.c cVar4 = eVar.f29048f;
                str2 = cVar4 != null ? cVar4.f29019c : null;
            }
            nh.u.a.a(activity, 0, eVar, null, new Bread(str2, eVar.f29043a), 0L, null, false, false, 0, 1000);
            return;
        }
        if (cVar != null) {
            str = cVar.f29019c;
        } else {
            ng.c cVar5 = eVar.f29048f;
            str = cVar5 != null ? cVar5.f29019c : null;
        }
        nh.u.a.a(activity, 1, eVar, null, new Bread(str, eVar.f29043a), 0L, null, true, false, 0, 872);
    }

    public static void j(final nh.u uVar, ng.c cVar, int i10) {
        if ((i10 & 2) != 0) {
            cVar = null;
        }
        ah.a.f(13344463388672L, xa.k.f36809a);
        cc.n nVar = p.f35950a;
        int i11 = 1;
        final boolean z10 = !p.i() && !g3.R1.l(true) && g3.f26781y3.l(true) && f3.S.a();
        if (z10) {
            View view = uVar.f29189a.f33408w;
            if (view != null) {
                view.setVisibility(0);
            }
            og.i0 i0Var = uVar.f29189a.f33405s;
            if (i0Var == null) {
                i0Var = null;
            }
            i0Var.z(true);
        }
        if (cVar == null) {
            Bread bread = uVar.f29193e;
            cVar = bread != null ? bread.G() : null;
            if (cVar == null) {
                cVar = uVar.f29190b.f29048f;
            }
        }
        new g4(true, cVar, uVar.f29190b, new pc.p() { // from class: vh.f0
            @Override // pc.p
            public final Object invoke(Object obj, Object obj2) {
                String str;
                View view2;
                ng.e eVar = (ng.e) obj;
                ng.c cVar2 = (ng.c) obj2;
                String[] strArr = xa.k.f36809a;
                ah.a.f(14516989460480L, strArr);
                ah.a.f(14551349198848L, strArr);
                boolean z11 = z10;
                nh.u uVar2 = uVar;
                if (z11 && (view2 = uVar2.f29189a.f33408w) != null) {
                    view2.setVisibility(8);
                }
                PlayerActivity playerActivity = uVar2.f29189a;
                if (cVar2 != null) {
                    str = cVar2.f29019c;
                } else {
                    ng.c cVar3 = eVar.f29048f;
                    str = cVar3 != null ? cVar3.f29019c : null;
                }
                PlayerActivity.B(playerActivity, 0, null, eVar, new Bread(str, eVar.f29043a), 0, 0L, false, 112);
                return cc.r.f5602a;
            }
        }, new pc.q() { // from class: vh.g0
            @Override // pc.q
            public final Object invoke(Object obj, Object obj2, Object obj3) {
                String str;
                View view2;
                ng.h hVar = (ng.h) obj;
                ng.e eVar = (ng.e) obj2;
                ng.c cVar2 = (ng.c) obj3;
                String[] strArr = xa.k.f36809a;
                ah.a.f(14590003904512L, strArr);
                ah.a.f(14611478740992L, strArr);
                ah.a.f(14645838479360L, strArr);
                boolean z11 = z10;
                nh.u uVar2 = uVar;
                if (z11 && (view2 = uVar2.f29189a.f33408w) != null) {
                    view2.setVisibility(8);
                }
                PlayerActivity playerActivity = uVar2.f29189a;
                if (cVar2 != null) {
                    str = cVar2.f29019c;
                } else {
                    ng.c cVar3 = eVar.f29048f;
                    str = cVar3 != null ? cVar3.f29019c : null;
                }
                PlayerActivity.B(playerActivity, 1, hVar, eVar, new Bread(str, eVar.f29043a), 0, 0L, false, 112);
                return cc.r.f5602a;
            }
        }, z10 ? new w1(i11, uVar) : null, !z10).m(uVar.f29189a);
    }

    public static String[] k(int i10) {
        String strY;
        boolean z10 = (i10 & 2) == 0;
        boolean z11 = (i10 & 4) == 0;
        ArrayList arrayList = new ArrayList();
        if (z10) {
            strY = g3.f26768w1.y(true);
        } else {
            strY = z11 ? g3.f26774x1.y(true) : null;
        }
        String strE = ag.h0.E(strY);
        if (strE != null) {
            List listW = xc.n.W(strE, new char[]{','}, 6);
            ArrayList arrayList2 = new ArrayList();
            Iterator it = listW.iterator();
            while (it.hasNext()) {
                String strE2 = ag.h0.E((String) it.next());
                if (strE2 != null) {
                    arrayList2.add(strE2);
                }
            }
            int size = arrayList2.size();
            int i11 = 0;
            while (i11 < size) {
                Object obj = arrayList2.get(i11);
                i11++;
                arrayList.add((String) obj);
            }
        }
        String iSO3Language = z.f36031a;
        if (iSO3Language == null) {
            try {
                iSO3Language = Locale.getDefault().getISO3Language();
            } catch (Exception unused) {
                iSO3Language = Locale.ENGLISH.getISO3Language();
            }
            z.f36031a = iSO3Language;
        }
        arrayList.add(iSO3Language);
        ArrayList arrayList3 = new ArrayList();
        int size2 = arrayList.size();
        int i12 = 0;
        while (i12 < size2) {
            Object obj2 = arrayList.get(i12);
            i12++;
            String strE3 = ag.h0.E((String) obj2);
            if (strE3 != null) {
                arrayList3.add(strE3);
            }
        }
        return (String[]) arrayList3.toArray(new String[0]);
    }

    /* JADX WARN: Code duplicated, block: B:11:0x002f  */
    /* JADX WARN: Code duplicated, block: B:14:0x0051  */
    /* JADX WARN: Code duplicated, block: B:20:0x0066  */
    /* JADX WARN: Code duplicated, block: B:21:0x006c  */
    /* JADX WARN: Code duplicated, block: B:49:0x0061 A[SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    public static void l(nh.u uVar) {
        Iterator it;
        Object next;
        ng.e eVar;
        Bread bread;
        String[] strArr = xa.k.f36809a;
        ah.a.f(13043815677952L, strArr);
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        pc.a aVar = null;
        if (!studio.scillarium.ottnavigator.b.a.a().l()) {
            boolean z10 = m1.f35931a;
            PlayerActivity playerActivity = uVar.f29189a;
            String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.feature_requires_premium);
            ah.a.f(13280038879232L, strArr);
            m1.B(playerActivity, string, null);
            return;
        }
        cc.j<ng.e, Bread> jVar = uVar.f29197i;
        PlayerActivity playerActivity2 = uVar.f29189a;
        cc.n nVar = playerActivity2.A;
        if (jVar == null) {
            e2.f761a.getClass();
            it = ah.i0.l(e2.f765e, (ng.c) ng.b.f29014c.getValue(), false, 62).iterator();
            do {
                if (it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (kotlin.jvm.internal.l.a((ng.e) next, uVar.f29190b));
            eVar = (ng.e) next;
            if (eVar != null) {
                jVar = new cc.j(eVar, null);
            } else {
                jVar = null;
            }
        } else {
            if (kotlin.jvm.internal.l.a(jVar.f5588a, uVar.f29190b)) {
                jVar = null;
            }
            if (jVar == null) {
                e2.f761a.getClass();
                it = ah.i0.l(e2.f765e, (ng.c) ng.b.f29014c.getValue(), false, 62).iterator();
                do {
                    if (it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                } while (kotlin.jvm.internal.l.a((ng.e) next, uVar.f29190b));
                eVar = (ng.e) next;
                if (eVar != null) {
                    jVar = new cc.j(eVar, null);
                } else {
                    jVar = null;
                }
            }
        }
        if (jVar != null) {
            A a10 = jVar.f5588a;
            Bread bread2 = (Bread) jVar.f5589b;
            if (bread2 == null) {
                ng.e eVar2 = (ng.e) a10;
                ng.c cVar = eVar2.f29048f;
                String str = (cVar == null && cVar == null) ? null : cVar.f29019c;
                bread = new Bread(str, eVar2.f29043a);
            } else {
                bread = bread2;
            }
            if (!((lh.v) nVar.getValue()).c()) {
                PlayerActivity.B(playerActivity2, 0, null, (ng.e) a10, bread, 0, 0L, false, 112);
                return;
            }
            ng.e eVar3 = (ng.e) a10;
            sh.h hVar = new sh.h(eVar3.displayName(), aVar, 6);
            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
            String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_pip_swap_details);
            ah.a.f(13073880449024L, strArr);
            String strDisplayName = uVar.f29190b.displayName();
            ng.e eVarB = ((lh.v) nVar.getValue()).b();
            int i10 = 6;
            sh.h.d(hVar, string2, a9.b.c(strDisplayName, " ↭ ", eVarB != null ? eVarB.displayName() : null), null, false, false, new gg.a(61), null, null, null, null, null, false, null, null, false, new c5(uVar, 15), 65500);
            String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_select_screen_main);
            ah.a.f(13142599925760L, strArr);
            sh.h.d(hVar, string3, a9.b.c(uVar.f29190b.displayName(), " ⮕ ", eVar3.displayName()), null, false, false, new gg.a(15), null, null, null, null, null, false, null, null, false, new mg.e(uVar, jVar, bread, 2), 65500);
            String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_pip_title);
            ah.a.f(13211319402496L, strArr);
            ng.e eVarB2 = ((lh.v) nVar.getValue()).b();
            sh.h.d(hVar, string4, a9.b.c(eVarB2 != null ? eVarB2.displayName() : null, " ⮕ ", eVar3.displayName()), null, false, false, new gg.a(60), null, null, null, null, null, false, null, null, false, new ah.w0(i10, uVar, jVar), 65500);
            hVar.g(playerActivity2);
        }
    }

    public static void m(nh.u uVar, PlayerActivity playerActivity) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(14057427959808L, strArr);
        ah.a.f(14083197763584L, strArr);
        if (uVar.e()) {
            e2.f(e2.f761a, new w4(6, uVar, playerActivity));
        }
    }

    public static void n(nh.u uVar, PlayerActivity playerActivity) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(14023068221440L, strArr);
        ah.a.f(14048838025216L, strArr);
        if (uVar.f29190b.f29052k) {
            e2.f(e2.f761a, new kg.k1(5, uVar, playerActivity));
        }
    }
}
