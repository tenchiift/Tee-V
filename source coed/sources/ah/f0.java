package ah;

import android.app.Activity;
import android.content.UriMatcher;
import androidx.fragment.app.FragmentActivity;
import com.applovin.impl.v8;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.search.GlobalSearchProvider;
import studio.scillarium.ottnavigator.ui.LauncherButtons;
import studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class f0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f785a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f786b;

    public /* synthetic */ f0(Object obj, int i10) {
        this.f785a = i10;
        this.f786b = obj;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.a
    public final Object invoke() {
        List list;
        int i10 = this.f785a;
        kg.z0 z0Var = null;
        int i11 = 0;
        int i12 = 1;
        Object obj = this.f786b;
        switch (i10) {
            case 0:
                cc.n nVar = new cc.n(new w(0));
                for (ng.e eVar : (List) obj) {
                    Map map = (Map) nVar.getValue();
                    String lowerCase = eVar.f29045c;
                    if (lowerCase.length() != 0) {
                        lowerCase = lowerCase.toLowerCase(Locale.getDefault());
                    }
                    String str = (String) map.get(lowerCase);
                    if (str == null) {
                        Map map2 = (Map) nVar.getValue();
                        String lowerCase2 = eVar.f29046d;
                        if (lowerCase2 == null) {
                            lowerCase2 = null;
                        } else if (lowerCase2.length() != 0) {
                            lowerCase2 = lowerCase2.toLowerCase(Locale.getDefault());
                        }
                        str = (String) map2.get(lowerCase2);
                    }
                    eVar.b("ie", str);
                }
                return cc.r.f5602a;
            case 1:
                CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = b3.f659a;
                b3.g((FragmentActivity) obj);
                return cc.r.f5602a;
            case 2:
                x3.f1098g = true;
                cc.n nVar2 = ag.g0.f588c;
                x3.f1096e = System.currentTimeMillis() + ag.g0.f586a;
                ((pc.a) obj).invoke();
                return cc.r.f5602a;
            case 3:
                String[] strArr = GlobalSearchProvider.f33624d;
                UriMatcher uriMatcher = new UriMatcher(-1);
                cc.n nVar3 = ((GlobalSearchProvider) obj).f33625a;
                uriMatcher.addURI((String) nVar3.getValue(), "search_suggest_query", 1);
                uriMatcher.addURI((String) nVar3.getValue(), "search_suggest_query/*", 1);
                uriMatcher.addURI((String) nVar3.getValue(), "search_suggest_shortcut", 2);
                uriMatcher.addURI((String) nVar3.getValue(), "search_suggest_shortcut/*", 2);
                return uriMatcher;
            case 4:
                studio.scillarium.ottnavigator.b bVar = (studio.scillarium.ottnavigator.b) obj;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                if (!ag.p.a(bVar)) {
                    boolean z10 = vh.m1.f35931a;
                    String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.disk_is_full);
                    a.f(27882927685632L, xa.k.f36809a);
                    vh.m1.B(null, string, null);
                    ag.g0.d(new m2(bVar, i12));
                }
                return cc.r.f5602a;
            case 5:
                studio.scillarium.ottnavigator.c cVar = (studio.scillarium.ottnavigator.c) obj;
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                FragmentActivity fragmentActivityK = cVar.K();
                studio.scillarium.ottnavigator.c.d dVar = cVar.f33476f0;
                return new LauncherButtons(fragmentActivityK, cVar, (dVar == null ? null : dVar).f33513l, (dVar != null ? dVar : null).f33514m);
            case 6:
                c5.n1 n1Var = ((studio.scillarium.ottnavigator.i) obj).f33616b.f33542e;
                if (n1Var != null ? n1Var.B() : true) {
                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                    return studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_set_pause_on_title);
                }
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_set_pause_off_title);
            case 7:
                Activity activity = (Activity) obj;
                int i13 = 14;
                w2 w2Var = new w2(i13);
                int i14 = 10;
                kg.z0[] z0VarArr = new kg.z0[10];
                if (!studio.scillarium.ottnavigator.a.f33453f) {
                    int i15 = 15;
                    z0Var = new kg.z0(false, new cg.f(i15), null, null, new cg.g(12), null, null, null, null, null, null, null, new z2(i15), null, null, new fh.d(13), false, null, false, false, false, false, 8351725);
                }
                z0VarArr[0] = z0Var;
                z0VarArr[1] = new kg.y2();
                z0VarArr[2] = new kg.h1();
                z0VarArr[3] = new kg.k2();
                z0VarArr[4] = new kg.d2();
                int i16 = 26;
                z0VarArr[5] = new kg.i1(false, new cg.f(27), null, null, new cg.g(26), null, null, null, null, null, null, null, new z2(28), Arrays.asList(new kg.z0(false, new bg.d(24), null, null, new cg.g(7), null, null, kg.g3.f26776x4, null, new fh.d(27), null, null, null, null, null, null, false, null, false, true, false, false, 7863661), new kg.z0(false, new cg.i(24), null, null, new t(23), null, null, kg.g3.f26765v4, null, new s1(28), null, null, new t1(i16), null, null, null, false, null, false, false, true, false, 7335277), new kg.z0(false, new d4(27), null, null, null, null, null, kg.g3.f26757u1, null, null, null, null, new v4(i16), null, null, null, false, null, false, false, true, false, 7335805), new kg.z0(false, new m5(27), null, new c4(25), new cg.i(i14), null, null, null, null, null, null, null, new o5(28), null, null, new f(25), false, null, false, true, false, false, 7827429), new kg.t2(new ch.a(25), new ch.b(28)), new kg.z0(false, new bg.d(25), null, null, new t1(i13), null, null, kg.g3.R, null, new j(27), null, null, null, null, null, null, false, null, false, true, false, false, 7863661), new kg.z0(false, new w2(27), null, null, new cg.f(28), null, null, null, null, null, null, null, new j(26), null, null, new w2(26), false, null, false, true, false, false, 7827437)), null, null, false, null, false, true, false, false, 7852013);
                z0VarArr[6] = new kg.q();
                z0VarArr[7] = kg.v0.f26936c.invoke();
                z0VarArr[8] = new kg.a1();
                int i17 = 5;
                List listAsList = Arrays.asList(new kg.z0(false, new ch.a(3), null, null, new bg.d(4), new t(i12), null, null, null, null, null, null, new t1(6), null, null, new c4(4), false, null, false, false, false, false, 8351693), new kg.z0(false, new d4(6), null, null, new v4(5), null, null, null, null, null, null, null, null, null, null, new m5(5), false, null, false, false, false, false, 8355821), new kg.z0(false, new g4(7), null, null, new n5(7), null, null, null, null, null, null, null, new s1(6), null, null, new o5(7), false, null, false, false, false, false, 8351725), new kg.z0(false, new f(5), null, null, new ch.a(4), null, null, null, null, null, null, null, new ch.b(6), null, null, new bg.d(i17), false, null, false, false, false, false, 8351725), new kg.z0(false, new j(5), null, null, new w2(5), null, null, null, null, null, null, null, new cg.f(6), null, null, new ch.b(i17), false, null, false, false, false, false, 8351725), new kg.z0(false, new j(4), null, null, null, null, null, kg.g3.f26766w, null, null, null, null, new w2(4), null, new cg.f(5), null, false, null, false, true, false, false, 7843709));
                fh.e eVar2 = kg.v0.f26934a;
                dc.u uVar = dc.u.f21755a;
                ArrayList arrayListL0 = dc.s.l0(uVar, dc.s.l0((eVar2 == null || (list = (List) eVar2.invoke()) == null) ? uVar : list, listAsList));
                int i18 = 2;
                z0VarArr[9] = new kg.f(false, new cg.g(i18), null, new z2(6), new fh.d(i18), null, null, null, null, null, null, null, new cg.i(i18), arrayListL0, null, null, false, null, false, false, false, false, 8376293);
                kg.z0 z0Var2 = new kg.z0(false, w2Var, null, null, null, null, null, null, null, null, null, null, null, dc.s.l0(dc.k.v(z0VarArr), uVar), null, null, false, null, false, false, false, false, 8380413);
                z0Var2.a(activity, z0Var2);
                return cc.r.f5602a;
            case 8:
                kotlin.jvm.internal.w wVar = (kotlin.jvm.internal.w) obj;
                wVar.f27027a = !wVar.f27027a;
                return cc.r.f5602a;
            case 9:
                oh.n1 n1Var2 = (oh.n1) obj;
                e2.f761a.getClass();
                List listL = i0.l(e2.f765e, n1Var2.f30451b, false, 50);
                ArrayList arrayList = new ArrayList(dc.m.O(listL));
                Iterator it = listL.iterator();
                while (it.hasNext()) {
                    arrayList.add(((ng.e) it.next()).q());
                }
                int size = arrayList.size();
                while (i11 < size) {
                    Object obj2 = arrayList.get(i11);
                    i11++;
                    m1 m1Var = (m1) obj2;
                    Boolean bool = m1Var.f910s;
                    Boolean bool2 = Boolean.TRUE;
                    if (!kotlin.jvm.internal.l.a(bool, bool2)) {
                        m1Var.f910s = bool2;
                        cc.r rVar = cc.r.f5602a;
                        e2.f761a.getClass();
                        v1 v1Var = e2.f769i;
                        v1Var.getClass();
                        cc.n nVar4 = ag.g0.f588c;
                        v1Var.f1057f.a();
                    }
                }
                new oh.n1(n1Var2.f30450a, n1Var2.f30451b, null, n1Var2.f30453d, null, 32);
                return cc.r.f5602a;
            case 10:
                ((oh.p1) obj).V();
                return cc.r.f5602a;
            case 11:
                ((oh.h3) obj).r();
                return cc.r.f5602a;
            case 12:
                ((b0) obj).invoke("prov");
                return cc.r.f5602a;
            case 13:
                oh.k4 k4Var = (oh.k4) obj;
                cg.z zVar = kg.f3.f26634v;
                zVar.e(Boolean.valueOf(!zVar.a()));
                kg.g3 g3Var = kg.g3.f26788z4;
                if (g3Var.l(true)) {
                    kg.g3.a.c(kg.g3.f26686i, g3Var, Boolean.valueOf(!g3Var.l(true)));
                }
                k4Var.f30410a.X(false);
                return cc.r.f5602a;
            case 14:
                qh.a aVar = (qh.a) obj;
                og.a0 a0Var = og.a0.f29882a;
                String strA = lg.a.a(82);
                og.v vVarP = og.a0.p(strA);
                if (vVarP == null) {
                    return cc.r.f5602a;
                }
                og.a0.a aVar2 = new og.a0.a(strA, vVarP.b(), vVarP);
                String strC = v8.c(aVar2.f29886a, ".playlist");
                aVar2.f29890e = strC;
                new oh.i2(aVar.f31822a, aVar.f31823b, strC, aVar2);
                return cc.r.f5602a;
            case 15:
                int i19 = PlayerLayerOverlayView.u;
                boolean z11 = vh.m1.f35931a;
                nh.u uVar2 = ((PlayerLayerOverlayView) obj).j;
                return Integer.valueOf(((Number) vh.m1.v((uVar2 != null ? uVar2 : null).f29189a).f5588a).intValue());
            case 16:
                ShowDescriptionView showDescriptionView = (ShowDescriptionView) obj;
                int i20 = ShowDescriptionView.U;
                return Integer.valueOf((int) (((double) (showDescriptionView.getMeasuredWidth() - (showDescriptionView.getResources().getDimension(R.dimen.padding_normal) * 2))) * 0.5625d));
            case 17:
                sh.p3.h((sh.p3) obj, null, null, null, null, 31);
                return cc.r.f5602a;
            case 18:
                return ((vg.m0) obj).O();
            default:
                ((vh.r0) obj).e();
                return cc.r.f5602a;
        }
    }
}
