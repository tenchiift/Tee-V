package ah;

import android.app.Activity;
import com.ctc.wstx.cfg.XmlConsts;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class g4 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f807a;

    public /* synthetic */ g4(int i10) {
        this.f807a = i10;
    }

    /* JADX WARN: Code duplicated, block: B:102:0x0394  */
    /* JADX WARN: Code duplicated, block: B:111:0x03a5  */
    @Override // pc.l
    public final Object invoke(Object obj) {
        ng.j jVar;
        int i10 = this.f807a;
        int i11 = 7;
        int i12 = 4;
        String[] strArr = xa.k.f36809a;
        boolean z10 = false;
        z = false;
        z = false;
        boolean z11 = false;
        z10 = false;
        z10 = false;
        switch (i10) {
            case 0:
                jh.j jVar2 = (jh.j) obj;
                int i13 = jVar2.f25967c.f22884r;
                if (i13 > 0) {
                    cc.n nVar = ag.g0.f588c;
                    if (androidx.appcompat.app.q.b(14, ((long) i13) * 1000) < System.currentTimeMillis() + ag.g0.f586a) {
                        jVar = jVar2.f25966b;
                        if (jVar != ng.j.f29082g && jVar != ng.j.f29079d && !jVar.f29091a) {
                            z10 = true;
                        }
                    } else {
                        z10 = true;
                    }
                } else {
                    jVar = jVar2.f25966b;
                    if (jVar != ng.j.f29082g) {
                        z10 = true;
                    }
                }
                return Boolean.valueOf(z10);
            case 1:
                return Boolean.valueOf(!((q5.a) obj).f986b);
            case 2:
                return new gg.a(105);
            case 3:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.hint_themes);
            case 4:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                a.f(27715423961088L, strArr);
                vh.m1.B(null, (String) obj, null);
                return cc.r.f5602a;
            case 5:
                List<Integer> list = nh.e.f29112a;
                if (nh.e.b(((kg.k) obj).f26826a).size() == 1) {
                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                    return Collections.singletonMap(XmlConsts.XML_SA_NO, studio.scillarium.ottnavigator.b.a.a().getString(R.string.not_supported_by_device));
                }
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j(XmlConsts.XML_SA_NO, studio.scillarium.ottnavigator.b.a.a().getString(R.string.no)), new cc.j("2x", com.applovin.impl.mediation.ads.d.c(R.string.yes, "   25=25,50,…")), new cc.j("res", a9.b.c(studio.scillarium.ottnavigator.b.a.a().getString(R.string.yes), ", ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.afr_mode_scale))), new cc.j("1x", "1×   25=25"));
            case 6:
                List<Integer> list2 = nh.e.f29112a;
                nh.e.a(((kg.k) obj).f26826a);
                return cc.r.f5602a;
            case 7:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.contact_dev);
            case 8:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_arch_unp);
            case 9:
                a.f(201661599449088L, strArr);
                return 216;
            case 10:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_fav_channels);
            case 11:
                kg.k kVar = (kg.k) obj;
                if (!kVar.f26833h && !kVar.f26832g) {
                    og.a0 a0Var = og.a0.f29882a;
                    if (og.a0.h()) {
                        z11 = true;
                    }
                }
                return Boolean.valueOf(z11);
            case 12:
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_codec_details_title);
            case 13:
                return "Service code";
            case 14:
                List listAsList = Arrays.asList(0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 110, 120, 130, 140, 150);
                int iC = dc.a0.c(dc.m.O(listAsList));
                LinkedHashMap linkedHashMap = new LinkedHashMap(iC >= 16 ? iC : 16);
                Iterator it = listAsList.iterator();
                while (it.hasNext()) {
                    int iIntValue = ((Number) it.next()).intValue();
                    linkedHashMap.put(String.valueOf(iIntValue), iIntValue + "%");
                }
                return linkedHashMap;
            case 15:
                return Boolean.valueOf(!((kg.k) obj).f26833h);
            case 16:
                a.f(149838524055552L, strArr);
                return Boolean.valueOf(((kg.k) obj).f26834i);
            case 17:
                kg.k kVar2 = (kg.k) obj;
                a.f(149348897783808L, strArr);
                kg.g3 g3Var = kg.g3.f26778y0;
                kVar2.f26829d = ((int) g3Var.t(true)) < 0;
                kVar2.f26830e = ((int) g3Var.t(true)) > 0;
                return cc.r.f5602a;
            case 18:
                a.f(151921583194112L, strArr);
                return a.f(151934468096000L, strArr);
            case 19:
                return "OpenSubtitles";
            case 20:
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.use_vertical_player_when_browsing);
            case 21:
                kg.k kVar3 = (kg.k) obj;
                boolean z12 = vh.m1.f35931a;
                Activity activity = kVar3.f26826a;
                ag.g0.d(new lh.u(activity, new sh.x(activity), kVar3.j, i11));
                return cc.r.f5602a;
            case 22:
                e2 e2Var = e2.f761a;
                s sVar = new s(false ? 1 : 0);
                e2Var.getClass();
                e2.e(500, sVar);
                return cc.r.f5602a;
            case 23:
                String strE = ag.h0.E(kg.g3.f26702k4.y(true));
                if (strE != null) {
                    return strE;
                }
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                return com.applovin.impl.mediation.ads.d.c(R.string.example, ": http://host:port, socks5://user:pass@host:port");
            case 24:
                return 2387;
            case 25:
                return new gg.a(4);
            case 26:
                return 927;
            case 27:
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_extended_hide_adult);
            case 28:
                kg.k kVar4 = (kg.k) obj;
                kg.g1 g1Var = new kg.g1(kVar4, false ? 1 : 0);
                cc.n nVar2 = x3.f1092a;
                if (x3.c(1)) {
                    x3.e(1, kVar4.f26826a, new i4(g1Var, i12));
                } else {
                    g1Var.invoke();
                }
                return cc.r.f5602a;
            default:
                String str = (String) obj;
                String strE0 = xc.n.e0(',', str, str);
                String strE2 = ag.h0.E(xc.n.j0(',', str, ""));
                return (strE2 == null && (strE2 = vh.y0.f36030a.f(strE0)) == null) ? strE0 : strE2;
        }
    }
}
