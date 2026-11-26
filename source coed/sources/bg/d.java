package bg;

import ag.c0;
import ah.d1;
import ah.e2;
import ah.i0;
import android.app.Activity;
import cc.j;
import cc.n;
import cc.r;
import com.applovin.impl.v8;
import dc.b0;
import kg.e1;
import kg.f3;
import kg.g3;
import kg.v0;
import kg.z0;
import okhttp3.Request;
import pc.l;
import sh.e0;
import studio.scillarium.ottnavigator.R;
import vh.f1;
import vh.m1;
import vh.p;
import xa.k;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class d implements l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f4674a;

    public /* synthetic */ d(int i10) {
        this.f4674a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f4674a;
        String[] strArr = k.f36809a;
        boolean z10 = false;
        int i11 = 1;
        switch (i10) {
            case 0:
                ((Request.Builder) obj).head();
                return r.f5602a;
            case 1:
                n nVar = p.f35950a;
                return Boolean.valueOf(!p.i());
            case 2:
                ((d1.a) obj).e();
                return r.f5602a;
            case 3:
                String strY = g3.Q0.y(true);
                return Boolean.valueOf(strY == null || xc.n.J(strY));
            case 4:
                return new gg.a(21);
            case 5:
                boolean z11 = kg.a.f26494a;
                boolean z12 = m1.f35931a;
                Activity activity = ((kg.k) obj).f26826a;
                n nVar2 = f1.f35846a;
                c0 c0VarA = c0.a.a(4, ah.a.f(16093242458112L, strArr), null);
                c0.c(c0VarA, ah.a.f(16144782065664L, strArr));
                m1.u(c0VarA.f570a.build(), activity);
                return r.f5602a;
            case 6:
                return 1307;
            case 7:
                kg.k kVar = (kg.k) obj;
                ah.a.f(201781858533376L, strArr);
                new mg.h(kVar.f26826a, null, kVar.j, 12).e();
                return r.f5602a;
            case 8:
                return 586;
            case 9:
                return 2301;
            case 10:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.switch_audio_sw);
            case 11:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_tv_guide_transparency);
            case 12:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.download_to_cache_first);
            case 13:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return com.applovin.impl.mediation.ads.d.c(R.string.user_epg_sources, " (xml, xml.gz)");
            case 14:
                ah.a.f(150298085556224L, strArr);
                e2.f761a.getClass();
                return Boolean.valueOf(i0.h(e2.f765e, f3.f26627o.c()) == null);
            case 15:
                ah.a.f(150929445748736L, strArr);
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_extended);
                ah.a.f(150946625617920L, strArr);
                return string;
            case 16:
                kg.k kVar2 = (kg.k) obj;
                ah.a.f(148794847002624L, strArr);
                if (studio.scillarium.ottnavigator.a.f33453f || studio.scillarium.ottnavigator.a.f33454g) {
                    return r.f5602a;
                }
                String strY2 = g3.f26739r0.y(true);
                if (strY2 == null || xc.n.J(strY2)) {
                    new kg.l().a(kVar2.f26826a, null);
                } else {
                    new e0(ah.a.f(148812026871808L, strArr), new ag.e(i11, strY2, kVar2)).m(kVar2.f26826a);
                }
                return r.f5602a;
            case 17:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.launcher_button), " (← ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_on_left), ")");
            case 18:
                z0 z0Var = e1.f26549x;
                return 1695;
            case 19:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_run_at_boot);
            case 20:
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_list_pos_on_screen);
            case 21:
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.favorites_go_top);
            case 22:
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                return b0.g(new j("-1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.do_not_show)), new j("0", studio.scillarium.ottnavigator.b.a.a().getString(R.string.by_default)), new j("1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.font_size_lr)));
            case 23:
                boolean z13 = m1.f35931a;
                return new gg.a(m1.s(f3.H.d() - 1));
            case 24:
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_player_to_use);
            case 25:
                studio.scillarium.ottnavigator.b bVar12 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_player_buffer_size);
            case 26:
                return "DVR";
            case 27:
                studio.scillarium.ottnavigator.b bVar13 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_network);
            case 28:
                return Boolean.valueOf(g3.f26698k0.p() == 3);
            default:
                if (v0.a.f26951o) {
                    n nVar3 = p.f35950a;
                    if (p.i()) {
                        z10 = true;
                    }
                }
                return Boolean.valueOf(z10);
        }
    }
}
