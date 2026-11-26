package ah;

import com.applovin.impl.v8;
import com.huawei.openalliance.ad.constant.ag;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class w2 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1074a;

    public /* synthetic */ w2(int i10) {
        this.f1074a = i10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10;
        int i11 = this.f1074a;
        int i12 = 7;
        String[] strArr = xa.k.f36809a;
        boolean z10 = false;
        switch (i11) {
            case 0:
                ((d1.a) obj).m();
                return cc.r.f5602a;
            case 1:
                return Boolean.valueOf(xc.l.w((String) obj, "epgb/", false));
            case 2:
                cc.n nVar = vh.p.f35950a;
                return Boolean.valueOf(vh.p.i());
            case 3:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.use_fixed_screen_res);
            case 4:
                return Boolean.valueOf(!((kg.k) obj).f26833h);
            case 5:
                return new gg.a(41);
            case 6:
                a.f(203323751792640L, strArr);
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_backup_data);
                a.f(203340931661824L, strArr);
                return string;
            case 7:
                a.f(201983721996288L, strArr);
                return 553;
            case 8:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j("-1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.do_not_show)), new cc.j("0", studio.scillarium.ottnavigator.b.a.a().getString(R.string.enable)), new cc.j("1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.only_manually_added)));
            case 9:
                kg.k kVar = (kg.k) obj;
                if (kVar.f26830e && !kVar.f26833h) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 10:
                return 283;
            case 11:
                List listAsList = Arrays.asList(0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100);
                int iC = dc.a0.c(dc.m.O(listAsList));
                if (iC < 16) {
                    iC = 16;
                }
                LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
                Iterator it = listAsList.iterator();
                while (it.hasNext()) {
                    int iIntValue = ((Number) it.next()).intValue();
                    linkedHashMap.put(String.valueOf(100 - iIntValue), iIntValue + "%");
                }
                return linkedHashMap;
            case 12:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.max_epg_history_to_keep);
            case 13:
                String strN0 = (String) obj;
                if (xc.l.w(strN0, aw.ky, false)) {
                    strN0 = xc.o.n0(1, strN0);
                }
                cc.j<String, String> jVarA = kg.d0.a(strN0);
                String str = (String) jVarA.f5588a;
                String str2 = (String) jVarA.f5589b;
                return str2 != null ? str2 : str;
            case 14:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_settings);
            case 15:
                a.f(150392574836736L, strArr);
                return 1677;
            case 16:
                a.f(151023935029248L, strArr);
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_no_hints);
                a.f(151041114898432L, strArr);
                return string2;
            case 17:
                a.f(148949465825280L, strArr);
                int iT = (int) kg.g3.f26778y0.t(true);
                if (iT != -1) {
                    i10 = iT != 1 ? 1767 : 2136;
                } else {
                    i10 = ag.f13156ag;
                }
                return Integer.valueOf(i10);
            case 18:
                cc.n nVar2 = vh.p.f35950a;
                return Boolean.valueOf(!vh.p.i());
            case 19:
                return new gg.a(54);
            case 20:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                return "⌂ ".concat(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_auto_start_system_pip));
            case 21:
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                return v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_time_shift_from_utc), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.displayed_value), ")");
            case 22:
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j("-1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_on_left)), new cc.j("0", studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_center_center)), new cc.j("1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_on_right)));
            case 23:
                return Boolean.valueOf(((int) kg.g3.P0.t(true)) >= 0);
            case 24:
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.browse_description_header_live);
            case 25:
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j("name", v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_field_name), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.applies_to_every_category), ")")), new cc.j("name_cat", v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_field_name), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.applies_to_category_of_item), ")")), new cc.j("tvg", v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_epg), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.applies_to_every_category), ")")));
            case 26:
                e2.f761a.getClass();
                d5.a aVarF = e2.f768h.f(true);
                studio.scillarium.ottnavigator.b bVar12 = studio.scillarium.ottnavigator.b.f33462g;
                new sh.b3(studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_media_library), new c1(aVarF, i12)).a(((kg.k) obj).f26826a);
                return cc.r.f5602a;
            case 27:
                studio.scillarium.ottnavigator.b bVar13 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.reload_data);
            case 28:
                String string3 = studio.scillarium.ottnavigator.b.f33463h.get("vod");
                if (string3 == null) {
                    string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_media_library);
                    if (string3.length() > 0) {
                        StringBuilder sb2 = new StringBuilder();
                        char cCharAt = string3.charAt(0);
                        string3 = a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string3, 1);
                    }
                }
                return string3 + " (" + jh.b0.d() + ", " + jh.b0.c() + ")";
            default:
                return 2185;
        }
    }
}
