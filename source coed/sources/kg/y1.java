package kg;

import com.applovin.impl.v8;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class y1 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26980a;

    public /* synthetic */ y1(int i10) {
        this.f26980a = i10;
    }

    /* JADX WARN: Code duplicated, block: B:28:0x005c  */
    @Override // pc.l
    public final Object invoke(Object obj) {
        String strC;
        int i10 = this.f26980a;
        boolean z10 = false;
        String[] strArr = xa.k.f36809a;
        switch (i10) {
            case 0:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return dc.s.h0(dc.k.v(new String[]{com.applovin.impl.mediation.ads.d.c(R.string.track_language_list, " (IETF BCP 47 / ISO3)"), ag.h0.E(g3.f26768w1.y(true))}), "\n", null, null, null, 62);
            case 1:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                Map mapSingletonMap = Collections.singletonMap("0", studio.scillarium.ottnavigator.b.a.a().getString(R.string.no));
                List listAsList = Arrays.asList(10, 20, 30, 40, 50, 60, 90);
                ArrayList arrayList = new ArrayList(dc.m.O(listAsList));
                Iterator it = listAsList.iterator();
                while (it.hasNext()) {
                    int iIntValue = ((Number) it.next()).intValue();
                    String strValueOf = String.valueOf(iIntValue);
                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                    androidx.appcompat.view.menu.r.i(strValueOf, androidx.appcompat.widget.z.e(iIntValue, " ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.minutes)), arrayList);
                }
                Map mapK = dc.b0.k(mapSingletonMap, arrayList);
                List listAsList2 = Arrays.asList(2, 3, 4, 5);
                ArrayList arrayList2 = new ArrayList(dc.m.O(listAsList2));
                Iterator it2 = listAsList2.iterator();
                while (it2.hasNext()) {
                    int iIntValue2 = ((Number) it2.next()).intValue();
                    String strValueOf2 = String.valueOf(iIntValue2 * 60);
                    studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                    androidx.appcompat.view.menu.r.i(strValueOf2, androidx.appcompat.widget.z.e(iIntValue2, " ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.hours)), arrayList2);
                }
                return dc.b0.k(mapK, arrayList2);
            case 2:
                k kVar = (k) obj;
                if (!kVar.f26833h && !kVar.f26832g) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 3:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.seconds);
            case 4:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                studio.scillarium.ottnavigator.b.a.b();
                return Boolean.FALSE;
            case 5:
                ah.a.f(146793392242688L, strArr);
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_prov_settings_desc);
                ah.a.f(146810572111872L, strArr);
                return string;
            case 6:
                ah.a.f(148043227725824L, strArr);
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.max_file_size);
                ah.a.f(148060407595008L, strArr);
                return string2;
            case 7:
                return v0.c((k) obj);
            case 8:
                return "← Left";
            case 9:
                return new gg.a(47);
            case 10:
                cc.n nVar = vh.p.f35950a;
                return Boolean.valueOf(!vh.p.i());
            case 11:
                return v0.c((k) obj);
            case 12:
                return new gg.a(47);
            case 13:
                return v0.c((k) obj);
            case 14:
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                return com.applovin.impl.mediation.ads.d.c(R.string.lock_settings, "…");
            case 15:
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.max_results_to_show);
            case 16:
                ah.a.f(204680961458176L, strArr);
                return 2336;
            case 17:
                return new gg.a(49);
            case 18:
                return v0.c((k) obj);
            case 19:
                return new gg.a(51);
            case 20:
                return v0.c((k) obj);
            case 21:
                return new gg.a(29);
            case 22:
                String strE = ag.h0.E(g3.f26711m1.y(true));
                return Boolean.valueOf(strE == null || strE.equals("en"));
            case 23:
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.text_color);
            case 24:
                return 658;
            case 25:
                return Boolean.valueOf(lh.b0.f27905c);
            case 26:
                ah.a.f(111986977275904L, strArr);
                studio.scillarium.ottnavigator.b bVar12 = studio.scillarium.ottnavigator.b.f33462g;
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_select_screen_main);
                ah.a.f(112004157145088L, strArr);
                return string3;
            case 27:
                return Boolean.valueOf(studio.scillarium.ottnavigator.c.b.f33495n.f33500c);
            case 28:
                int iIntValue3 = ((Integer) obj).intValue();
                String str = ".jpg";
                if (iIntValue3 == 3 || iIntValue3 == 6 || iIntValue3 == 7 || iIntValue3 == 10 || iIntValue3 == 12 || iIntValue3 == 20 || iIntValue3 == 21) {
                    strC = v8.c(iIntValue3, ".jpg");
                } else {
                    if (iIntValue3 != 25 && (33 > iIntValue3 || iIntValue3 >= 78)) {
                        if (iIntValue3 < 0 || iIntValue3 >= 33) {
                            strC = v8.c(iIntValue3, ".jpg");
                        } else {
                            str = ".png";
                        }
                    }
                    strC = androidx.appcompat.widget.q.d(iIntValue3, "wallpaper", str);
                }
                ag.c0 c0VarA = ag.c0.a.a(6, ah.a.f(112493783416832L, strArr), null);
                ag.c0.c(c0VarA, ah.a.f(112549617991680L, strArr));
                ag.c0.c(c0VarA, ah.a.f(112566797860864L, strArr));
                ag.c0.c(c0VarA, ah.a.f(112596862631936L, strArr));
                ag.c0.c(c0VarA, strC);
                return c0VarA.f570a.build();
            default:
                ah.a.f(99269579112448L, strArr);
                vg.f fVar = new vg.f(null, null, null, 15);
                fVar.f35628y = true;
                return fVar;
        }
    }
}
