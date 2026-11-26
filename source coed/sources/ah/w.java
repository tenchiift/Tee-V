package ah;

import com.applovin.impl.v8;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.Map;
import org.videolan.libvlc.util.Extensions;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class w implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1070a;

    public /* synthetic */ w(int i10) {
        this.f1070a = i10;
    }

    @Override // pc.a
    public final Object invoke() {
        Map<String, String> map;
        int i10 = this.f1070a;
        dc.v vVar = dc.v.f21756a;
        String[] strArr = xa.k.f36809a;
        switch (i10) {
            case 0:
                cg.l lVar = cg.l.f5869e;
                lVar.getClass();
                cg.w wVarB = cg.k.b(lVar, null);
                return (wVarB == null || (map = wVarB.f5919c) == null) ? vVar : map;
            case 1:
                return fh.a.values();
            case 2:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                new ch.o().c(a.f(144727512973312L, strArr), vVar, null);
                return cc.r.f5602a;
            case 3:
                return 729;
            case 4:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_playback_parameters_title);
            case 5:
                return ag.h0.E(kg.g3.f26708l4.y(true));
            case 6:
                kg.g3.a aVar = kg.g3.f26686i;
                LinkedHashMap linkedHashMap = new LinkedHashMap(ed.j.b());
                for (cc.j jVar : Arrays.asList(new cc.j(kg.g3.f26700k2, kg.e3.f26563i.f26591a), new cc.j(kg.g3.f26668e2, kg.e3.S.f26591a), new cc.j(kg.g3.f26753t2, kg.e3.P.f26591a), new cc.j(kg.g3.B2, kg.e3.O.f26591a), new cc.j(kg.g3.f26658c2, kg.e3.N.f26591a), new cc.j(kg.g3.f26706l2, kg.e3.M.f26591a), new cc.j(kg.g3.f26678g2, kg.e3.f26555d0.f26591a), new cc.j(kg.g3.f26764v2, kg.e3.f26586v.f26591a), new cc.j(kg.g3.C2, kg.e3.j.f26591a), new cc.j(kg.g3.f26663d2, kg.e3.f26566k.f26591a))) {
                    linkedHashMap.put(jVar.f5588a, jVar.f5589b);
                }
                kg.g3.a.b(aVar, linkedHashMap);
                return cc.r.f5602a;
            case 7:
                return a.f(152033252343808L, strArr);
            case 8:
                return a.f(153059749527552L, strArr);
            case 9:
                return dc.b0.g(new cc.j(a.f(159244502433792L, strArr), new cc.j(4, Integer.valueOf(R.string.cfg_player_clock_tl))), new cc.j(a.f(159257387335680L, strArr), new cc.j(1, Integer.valueOf(R.string.cfg_player_clock_tr))), new cc.j(a.f(159270272237568L, strArr), new cc.j(3, Integer.valueOf(R.string.cfg_player_clock_bl))), new cc.j(a.f(159283157139456L, strArr), new cc.j(2, Integer.valueOf(R.string.cfg_player_clock_br))), new cc.j(a.f(159296042041344L, strArr), new cc.j(5, Integer.valueOf(R.string.pos_center_top))), new cc.j(a.f(159308926943232L, strArr), new cc.j(6, Integer.valueOf(R.string.pos_center_bottom))), new cc.j(a.f(159321811845120L, strArr), new cc.j(0, Integer.valueOf(R.string.do_not_show))));
            case 10:
                cc.n nVar = vh.p.f35950a;
                if (vh.p.i()) {
                    return a.f(158823595638784L, strArr);
                }
                return vh.p.j() ? a.f(158853660409856L, strArr) : a.f(158875135246336L, strArr);
            case 11:
                return 1068;
            case 12:
                return ng.j.values();
            case 13:
                return a.f(99875169501184L, strArr);
            case 14:
                return cc.r.f5602a;
            case 15:
                boolean z10 = vh.m1.f35931a;
                return Integer.valueOf(vh.m1.m(200));
            case 16:
                HashSet hashSet = new HashSet();
                HashSet<String> hashSet2 = Extensions.VIDEO;
                ArrayList arrayList = new ArrayList(dc.m.O(hashSet2));
                for (String str : hashSet2) {
                    arrayList.add(xc.n.c0('.', str, str));
                }
                hashSet.addAll(arrayList);
                return hashSet;
            case 17:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_search);
            case 18:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.pla_menu_type_grid), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.on_top), ")");
            case 19:
                boolean z11 = vh.m1.f35931a;
                return Integer.valueOf(vh.m1.m(4));
            case 20:
                return a.f(44671954845696L, strArr);
            case 21:
                return a.f(5656471928832L, strArr);
            case 22:
                return a.f(17669495455744L, strArr);
            default:
                return a.f(17063905067008L, strArr);
        }
    }
}
