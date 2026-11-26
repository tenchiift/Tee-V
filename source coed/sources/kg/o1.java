package kg;

import android.app.Activity;
import com.ctc.wstx.cfg.XmlConsts;
import com.huawei.hms.ads.jsb.constant.Constant;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class o1 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26876a;

    public /* synthetic */ o1(int i10) {
        this.f26876a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        String string;
        String string2;
        int i10 = this.f26876a;
        String strD = null;
        String[] strArr = xa.k.f36809a;
        int i11 = 0;
        z = false;
        boolean z10 = false;
        z = false;
        boolean z11 = false;
        switch (i10) {
            case 0:
                return Boolean.valueOf(v0.a.f26941d);
            case 1:
                return Boolean.valueOf(!((k) obj).f26833h);
            case 2:
                return 1771;
            case 3:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j(XmlConsts.XML_SA_NO, studio.scillarium.ottnavigator.b.a.a().getString(R.string.do_not_show)), new cc.j("hd", "SD / HD / FHD…"), new cc.j("num", "704×576 / 1280×800 / 1080p …"));
            case 4:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_play_deny_buffer);
            case 5:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_premium_toggle_btn_buy_no_ads_desc);
                ah.a.f(26607322398720L, strArr);
                ah.a.f(26624502267904L, strArr);
                dh.j jVarB = studio.scillarium.ottnavigator.b.a.b();
                ah.a.f(25331717111808L, strArr);
                dh.e eVar = (dh.e) jVarB.f21854c.getValue();
                if (eVar != null) {
                    ah.a.f(26160645799936L, strArr);
                    strD = eVar.f21839d.d("ads_pack");
                }
                return strD == null ? string3 : a9.b.c(string3, ". ", strD);
            case 6:
                g3.f26686i.getClass();
                Map map = (Map) g3.f26732q.getValue();
                ArrayList arrayList = new ArrayList(map.size());
                for (Map.Entry entry : map.entrySet()) {
                    Object key = entry.getKey();
                    int iIntValue = ((Number) entry.getValue()).intValue();
                    if (iIntValue == 0) {
                        string = "";
                    } else {
                        studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                        string = studio.scillarium.ottnavigator.b.a.a().getString(iIntValue);
                    }
                    arrayList.add(new cc.j(key, string));
                }
                ArrayList arrayList2 = new ArrayList();
                int size = arrayList.size();
                while (i11 < size) {
                    Object obj2 = arrayList.get(i11);
                    i11++;
                    if (!kotlin.jvm.internal.l.a(((cc.j) obj2).f5588a, "soft_vlc") || hg.b.b()) {
                        arrayList2.add(obj2);
                    }
                }
                return dc.b0.n(arrayList2);
            case 7:
                ah.a.f(147459112173568L, strArr);
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.applies_to_final_ch_list);
                ah.a.f(147476292042752L, strArr);
                return string4;
            case 8:
                return new gg.a(47);
            case 9:
                return "⏪ RW";
            case 10:
                return v0.c((k) obj);
            case 11:
                cc.n nVar = vh.p.f35950a;
                return Boolean.valueOf(!vh.p.i());
            case 12:
                return "F10";
            case 13:
                return Boolean.FALSE;
            case 14:
                return new gg.a(47);
            case 15:
                return "⌫ Backspace";
            case 16:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.duration_to_keep_access);
            case 17:
                g3.f26686i.getClass();
                Map map2 = (Map) g3.f26732q.getValue();
                ArrayList arrayList3 = new ArrayList(map2.size());
                for (Map.Entry entry2 : map2.entrySet()) {
                    Object key2 = entry2.getKey();
                    int iIntValue2 = ((Number) entry2.getValue()).intValue();
                    if (iIntValue2 == 0) {
                        string2 = "";
                    } else {
                        studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                        string2 = studio.scillarium.ottnavigator.b.a.a().getString(iIntValue2);
                    }
                    arrayList3.add(new cc.j(key2, string2));
                }
                return dc.b0.n(arrayList3);
            case 18:
                ah.a.f(205093278318592L, strArr);
                if (v0.a.f26951o) {
                    cc.n nVar2 = vh.p.f35950a;
                    if (vh.p.i()) {
                        z11 = true;
                    }
                }
                return Boolean.valueOf(z11);
            case 19:
                return new gg.a(50);
            case 20:
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_center_left);
            case 21:
                return v0.c((k) obj);
            case 22:
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j(XmlConsts.XML_SA_NO, studio.scillarium.ottnavigator.b.a.a().getString(R.string.do_not_show)), new cc.j(Constant.MAP_KEY_TOP, studio.scillarium.ottnavigator.b.a.a().getString(R.string.on_top)), new cc.j("bottom", studio.scillarium.ottnavigator.b.a.a().getString(R.string.on_bottom)));
            case 23:
                HashMap<String, String> map3 = studio.scillarium.ottnavigator.a.f33449b;
                studio.scillarium.ottnavigator.a.f33456i = Integer.valueOf((int) g3.X3.t(true));
                boolean z12 = vh.m1.f35931a;
                Activity activity = ((k) obj).f26826a;
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                a3.c.e(R.string.feature_requires_restart, activity, null);
                return cc.r.f5602a;
            case 24:
                return new gg.a(34);
            case 25:
                List listAsList = Arrays.asList(100, 90, 80, 70, 60, 50, 40, 30, 20, 10, 0);
                int iC = dc.a0.c(dc.m.O(listAsList));
                if (iC < 16) {
                    iC = 16;
                }
                LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
                Iterator it = listAsList.iterator();
                while (it.hasNext()) {
                    int iIntValue3 = ((Number) it.next()).intValue();
                    linkedHashMap.put(String.valueOf(iIntValue3), iIntValue3 + "%");
                }
                return linkedHashMap;
            case 26:
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_time_imp);
            case 27:
                if (g3.F1.l(true)) {
                    ah.e2.f761a.getClass();
                    if (ah.e2.f765e.f829g) {
                        z10 = true;
                    }
                }
                return Boolean.valueOf(z10);
            case 28:
                ah.a.f(35785667510272L, strArr);
                return new gg.a(96);
            default:
                ah.a.f(99256694210560L, strArr);
                vg.h hVar = new vg.h(null, 1, null, 11);
                hVar.f35755i = fh.a.f22895i;
                hVar.f35753g = Double.valueOf(72.0d);
                hVar.f35752f = true;
                return hVar;
        }
    }
}
