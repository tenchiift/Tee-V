package kg;

import android.app.Activity;
import com.applovin.impl.v8;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class g2 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26645a;

    public /* synthetic */ g2(int i10) {
        this.f26645a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        boolean zL;
        int i10 = this.f26645a;
        boolean z10 = false;
        String[] strArr = xa.k.f36809a;
        switch (i10) {
            case 0:
                return 1479;
            case 1:
                og.a0 a0Var = og.a0.f29882a;
                return Boolean.valueOf(og.a0.f());
            case 2:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                studio.scillarium.ottnavigator.b.a.b();
                Activity activity = ((k) obj).f26826a;
                ah.a.f(25271587569664L, strArr);
                ah.a.f(25310242275328L, strArr);
                return cc.r.f5602a;
            case 3:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.user_profiles);
            case 4:
                ah.a.f(147377507794944L, strArr);
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_ch_remove_dups);
                ah.a.f(147394687664128L, strArr);
                return string;
            case 5:
                cc.n nVar = vh.p.f35950a;
                return Boolean.valueOf(!vh.p.i());
            case 6:
                return new gg.a(47);
            case 7:
                return v0.c((k) obj);
            case 8:
                return new gg.a(47);
            case 9:
                cc.n nVar2 = vh.p.f35950a;
                return Boolean.valueOf(!vh.p.i());
            case 10:
                return "🆗 ← ↑ → ↓";
            case 11:
                return "F3";
            case 12:
                return new gg.a(47);
            case 13:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_extended);
            case 14:
                ah.a.f(203912162312192L, strArr);
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.device_type);
                ah.a.f(203929342181376L, strArr);
                return string2;
            case 15:
                k kVar = (k) obj;
                ah.a.f(205217832370176L, strArr);
                Activity activity2 = kVar.f26826a;
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.clear_modifications);
                ah.a.f(205239307206656L, strArr);
                sh.h.a.a(activity2, string3, null, null, null, new l1(kVar, 1), new ah.u1(kVar, 4), 28);
                return cc.r.f5602a;
            case 16:
                return v0.c((k) obj);
            case 17:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                return v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_center_left), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.reversed_direction), ")");
            case 18:
                return Boolean.valueOf(((k) obj).f26834i && v0.a.f26951o);
            case 19:
                return Boolean.valueOf(!((k) obj).f26831f);
            case 20:
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_ui_language);
            case 21:
                return new gg.a(73);
            case 22:
                List listAsList = Arrays.asList(50, 60, 70, 80, 90, 100, 110, 120, 130, 140, 150, 160, 170, 180, 190, 200);
                int iC = dc.a0.c(dc.m.O(listAsList));
                LinkedHashMap linkedHashMap = new LinkedHashMap(iC >= 16 ? iC : 16);
                Iterator it = listAsList.iterator();
                while (it.hasNext()) {
                    int iIntValue = ((Number) it.next()).intValue();
                    linkedHashMap.put(String.valueOf(iIntValue), iIntValue + "%");
                }
                return linkedHashMap;
            case 23:
                new sh.j0(null, null, 30).m(((k) obj).f26826a);
                return cc.r.f5602a;
            case 24:
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_field_url);
                if (string4.length() <= 0) {
                    return string4;
                }
                StringBuilder sb2 = new StringBuilder();
                char cCharAt = string4.charAt(0);
                return a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string4, 1);
            case 25:
                ah.a.f(111866718191616L, strArr);
                return 440;
            case 26:
                if (v0.a.f26953q && studio.scillarium.ottnavigator.c.b.f33486d.f33500c) {
                    og.a0 a0Var2 = og.a0.f29882a;
                    if (og.a0.e()) {
                        Boolean bool = ah.p0.f956a;
                        if (bool != null) {
                            zL = bool.booleanValue();
                        } else {
                            zL = g3.f26666e0.l(true);
                            ah.p0.f956a = Boolean.valueOf(zL);
                        }
                        if (!zL && ((int) g3.f26778y0.t(true)) >= 0) {
                            z10 = true;
                        }
                    }
                }
                return Boolean.valueOf(z10);
            case 27:
                cg.v.a aVar = (cg.v.a) obj;
                ah.e2.f761a.getClass();
                ng.e eVarH = ah.i0.h(ah.e2.f765e, aVar.f5916f.f22876i);
                if (eVarH == null) {
                    return null;
                }
                return new cc.o(new ng.h(aVar.f5916f), eVarH, ah.u.c(4, eVarH));
            case 28:
                ah.a.f(100016903421952L, strArr);
                return new vg.x0(ah.a.f(100029788323840L, strArr));
            default:
                ah.a.f(99522982182912L, strArr);
                return new vg.u0();
        }
    }
}
