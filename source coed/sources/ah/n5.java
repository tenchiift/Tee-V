package ah;

import android.app.Activity;
import android.content.Intent;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashMap;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class n5 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f938a;

    public /* synthetic */ n5(int i10) {
        this.f938a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        String strI;
        String str;
        String string;
        int i10 = this.f938a;
        String[] strArr = xa.k.f36809a;
        boolean z10 = false;
        switch (i10) {
            case 0:
                long j = ((q5.a) obj).f985a.f22875h;
                cc.n nVar = ag.g0.f588c;
                return Boolean.valueOf(j < System.currentTimeMillis() + ag.g0.f586a);
            case 1:
                return Boolean.valueOf(((cg.l) obj).f5890b);
            case 2:
                Activity activity = ((kg.k) obj).f26826a;
                Intent intent = new Intent("android.search.action.SEARCH_SETTINGS");
                intent.putExtra("extra_launch_settings_from_app", activity.getPackageName());
                cc.r rVar = cc.r.f5602a;
                Intent intent2 = new Intent("android.settings.SETTINGS");
                intent2.putExtra(":settings:show_fragment", "com.android.tv.settings.device.apps.SearchFragment");
                Iterator it = Arrays.asList(intent, intent2, new Intent("android.settings.HOME_SETTINGS"), new Intent("android.settings.SETTINGS")).iterator();
                while (true) {
                    if (!it.hasNext()) {
                        boolean z11 = vh.m1.f35931a;
                        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                        a3.c.e(R.string.error_occurred, activity, null);
                        break;
                    }
                    try {
                        activity.startActivity((Intent) it.next());
                        vh.m1.B(activity, "Find 'Searchable apps' and enable", null);
                        break;
                    } catch (Exception unused) {
                    }
                }
                return cc.r.f5602a;
            case 3:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.hint_customizing);
            case 4:
                fg.c cVar = (fg.c) obj;
                return Boolean.valueOf(cVar.f22875h - ((long) 60000) >= cVar.f22874g);
            case 5:
                return kg.e.c((kg.k) obj);
            case 6:
                return "TvQuickActions";
            case 7:
                return new gg.a(43);
            case 8:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.use_jump_seek);
            case 9:
                a.f(203886392508416L, strArr);
                return new gg.a(75);
            case 10:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_all_channels);
            case 11:
                return "18+";
            case 12:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return com.applovin.impl.mediation.ads.d.c(R.string.settings_codec, "…");
            case 13:
                kg.k kVar = (kg.k) obj;
                kg.g3 g3Var = kg.g3.f26739r0;
                String strY = g3Var.y(true);
                if (strY == null || strY.length() != 4 || !androidx.lifecycle.s.l(strY)) {
                    kg.g3.a.c(kg.g3.f26686i, g3Var, g3Var.v());
                    boolean z12 = vh.m1.f35931a;
                    vh.m1.B(kVar.f26826a, "Code invalid, cleared", null);
                }
                return cc.r.f5602a;
            case 14:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_section_desc);
            case 15:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_schedule_epg_reload);
            case 16:
                a.f(148558623801344L, strArr);
                return new gg.a(72);
            case 17:
                a.f(150671747710976L, strArr);
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_child_categories);
                a.f(150688927580160L, strArr);
                return string2;
            case 18:
                a.f(149443387064320L, strArr);
                return 49;
            case 19:
                return 349;
            case 20:
                kg.k kVar2 = (kg.k) obj;
                if (kg.v0.a.f26951o && kVar2.f26831f && kg.g3.R1.l(true)) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 21:
                kg.z0 z0Var = kg.e1.f26549x;
                return "System intents";
            case 22:
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_logo_prefer);
            case 23:
                return 1409;
            case 24:
                uc.d dVarU = uc.j.u(new uc.f(-720, 720, 1), 30);
                int iC = dc.a0.c(dc.m.O(dVarU));
                if (iC < 16) {
                    iC = 16;
                }
                LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
                Iterator it2 = dVarU.iterator();
                while (((uc.e) it2).f34761c) {
                    int iNextInt = ((uc.e) it2).nextInt();
                    String strValueOf = String.valueOf(iNextInt);
                    if (Integer.MIN_VALUE > iNextInt || iNextInt >= 0) {
                        if (iNextInt == 0) {
                            studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                            string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.no);
                        } else {
                            strI = vh.j1.i(((long) iNextInt) * 1000);
                            str = "+ ";
                        }
                        linkedHashMap.put(strValueOf, string);
                    } else {
                        strI = vh.j1.i(((long) iNextInt) * (-1000));
                        str = "- ";
                    }
                    string = androidx.appcompat.widget.y.e(str, strI);
                    linkedHashMap.put(strValueOf, string);
                }
                return linkedHashMap;
            case 25:
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j("prov", studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_channel_sort_mode_prov)), new cc.j("name", studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_channel_sort_mode_name)));
            case 26:
                studio.scillarium.ottnavigator.b bVar12 = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j("-1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.do_not_show)), new cc.j("0", studio.scillarium.ottnavigator.b.a.a().getString(R.string.choose_auto)), new cc.j("1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.always)));
            case 27:
                r0.b bVar13 = r0.f995a;
                r0.d();
                return cc.r.f5602a;
            case 28:
                studio.scillarium.ottnavigator.b bVar14 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.setting_list_view_title);
            default:
                String str2 = studio.scillarium.ottnavigator.b.f33463h.get("live");
                return str2 == null ? studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_live) : str2;
        }
    }
}
