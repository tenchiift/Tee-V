package kg;

import android.os.Build;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class h2 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26801a;

    public /* synthetic */ h2(int i10) {
        this.f26801a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f26801a;
        boolean z10 = false;
        String[] strArr = xa.k.f36809a;
        switch (i10) {
            case 0:
                k kVar = (k) obj;
                if (!kVar.f26833h && !kVar.f26832g) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 1:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.black_screen_on_ch_switch);
            case 2:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.b().c();
            case 3:
                return 14;
            case 4:
                ah.a.f(147553601454080L, strArr);
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.reuse_cache_for_quick_start);
                ah.a.f(147570781323264L, strArr);
                return string;
            case 5:
                return "△ PgUp";
            case 6:
                return v0.c((k) obj);
            case 7:
                return v0.c((k) obj);
            case 8:
                cc.n nVar = vh.p.f35950a;
                return Boolean.valueOf(!vh.p.i());
            case 9:
                return new gg.a(47);
            case 10:
                if (((k) obj).f26834i && v0.a.f26952p) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 11:
                return v0.c((k) obj);
            case 12:
                return new gg.a(21);
            case 13:
                ah.a.f(203993766690816L, strArr);
                yg.c.f37210d.getClass();
                return Integer.valueOf(yg.c.a.a().f37218c);
            case 14:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.double_tap);
            case 15:
                return new gg.a(50);
            case 16:
                return v0.c((k) obj);
            case 17:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_player_pip_position_tr);
            case 18:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_tv_guide_cfg);
            case 19:
                return Boolean.valueOf(Build.VERSION.SDK_INT >= 28);
            case 20:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.field_name_of_tv_show);
            case 21:
                return 2580;
            case 22:
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.text_style);
            case 23:
                z2.b(((k) obj).f26826a);
                return cc.r.f5602a;
            case 24:
                ah.a.f(111892487995392L, strArr);
                new hh.e(new r((k) obj, 2)).a(true);
                return cc.r.f5602a;
            case 25:
                ah.a.f(100274601459712L, strArr);
                return new vg.r0(ah.a.f(100287486361600L, strArr));
            case 26:
                ah.a.f(99737730547712L, strArr);
                return new vg.s(null, null, null, 15);
            case 27:
                return new vg.m0(null, null, null, 63);
            case 28:
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_by_categories);
            default:
                cc.n nVar2 = vh.p.f35950a;
                return Boolean.valueOf(vh.p.i());
        }
    }
}
