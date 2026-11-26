package kg;

import ah.x3;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.concurrent.CopyOnWriteArrayList;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.LauncherButtons;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class x1 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26972a;

    public /* synthetic */ x1(int i10) {
        this.f26972a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        String strF;
        boolean zL;
        boolean zV = false;
        switch (this.f26972a) {
            case 0:
                return 1876;
            case 1:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_player_resize_mode);
            case 2:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_player_hide_menu);
            case 3:
                return 1733;
            case 4:
                ArrayList arrayList = new ArrayList();
                HashMap<String, String> map = studio.scillarium.ottnavigator.a.f33449b;
                return arrayList;
            case 5:
                k kVar = (k) obj;
                CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = ah.b3.f659a;
                ah.b3.h(kVar.f26826a, kVar.j);
                return cc.r.f5602a;
            case 6:
                ah.a.f(147785529688064L, xa.k.f36809a);
                return 1511;
            case 7:
                return new gg.a(47);
            case 8:
                return "🆗 OK";
            case 9:
                return v0.c((k) obj);
            case 10:
                return new gg.a(47);
            case 11:
                return v0.c((k) obj);
            case 12:
                if (g3.B1.l(true)) {
                    og.a0 a0Var = og.a0.f29882a;
                    if (og.a0.f()) {
                        zV = true;
                    }
                }
                return Boolean.valueOf(zV);
            case 13:
                return new gg.a(47);
            case 14:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.hide_password);
            case 15:
                cc.n nVar = x3.f1092a;
                x3.f1096e = 0L;
                x3.f1097f = 0L;
                return cc.r.f5602a;
            case 16:
                ah.a.f(204491982897152L, xa.k.f36809a);
                HashMap<String, String> map2 = studio.scillarium.ottnavigator.a.f33449b;
                if (v0.a.f26951o && v0.a.f26952p) {
                    zV = true;
                }
                return Boolean.valueOf(zV);
            case 17:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_player_pip_position_tl);
            case 18:
                return v0.c((k) obj);
            case 19:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_center_center);
            case 20:
                return v0.c((k) obj);
            case 21:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.use_always_if_possible);
            case 22:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.text_color);
            case 23:
                return new gg.a(73);
            case 24:
                return Boolean.valueOf(!((k) obj).f26829d);
            case 25:
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.wallpaper);
            case 26:
                return new gg.a(38);
            case 27:
                LauncherButtons.t tVar = (LauncherButtons.t) obj;
                String[] strArr = xa.k.f36809a;
                String str = tVar.f33661a;
                Boolean bool = tVar.f33662b;
                if (bool == null) {
                    strF = ah.a.f(116526757707776L, strArr);
                } else {
                    strF = bool.equals(Boolean.TRUE) ? ah.a.f(116535347642368L, strArr) : ah.a.f(116543937576960L, strArr);
                }
                Object objF = tVar.f33663c;
                if (objF == null) {
                    objF = ah.a.f(116552527511552L, strArr);
                }
                return dc.s.h0(Arrays.asList(str, strF, objF), ah.a.f(116561117446144L, strArr), null, null, null, 62);
            case 28:
                if (studio.scillarium.ottnavigator.c.b.j.f33500c && (jg.a.f25653b & 128) == 128 && g3.H1.l(true) && g3.I1.l(true)) {
                    Boolean bool2 = ah.p0.f956a;
                    if (bool2 != null) {
                        zL = bool2.booleanValue();
                    } else {
                        zL = g3.f26666e0.l(true);
                        ah.p0.f956a = Boolean.valueOf(zL);
                    }
                    if (!zL && a.j) {
                        ah.e2.f761a.getClass();
                        zV = ah.e2.f768h.v();
                    }
                }
                return Boolean.valueOf(zV);
            default:
                ah.a.f(100528004530176L, xa.k.f36809a);
                return new vg.x(null, null, new ah.p1((og.a0.a) obj, 4), 7);
        }
    }
}
