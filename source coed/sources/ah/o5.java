package ah;

import android.app.Activity;
import android.os.Build;
import com.huawei.openalliance.ad.constant.ag;
import com.huawei.openalliance.ad.ppskit.am;
import java.util.Map;
import org.json.JSONObject;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.StudioActivity;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class o5 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f954a;

    public /* synthetic */ o5(int i10) {
        this.f954a = i10;
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0031  */
    @Override // pc.l
    public final Object invoke(Object obj) {
        String string = null;
        boolean z10 = false;
        switch (this.f954a) {
            case 0:
                return Boolean.valueOf(((q5.a) obj).f986b);
            case 1:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.hint_setup_keys);
            case 2:
                String[] strArr = xa.k.f36809a;
                a.f(34952443854848L, strArr);
                fh.n.a aVarA = fh.n.a((Map) obj);
                cg.z zVar = fh.n.f23014b;
                if (aVarA != null) {
                    cc.n nVar = ag.k.f605a;
                    string = new JSONObject(dc.b0.g(new cc.j(a.f(29257317220352L, strArr), aVarA.f23015a), new cc.j(a.f(29265907154944L, strArr), aVarA.f23016b), new cc.j(a.f(29274497089536L, strArr), aVarA.f23017c), new cc.j(a.f(29283087024128L, strArr), aVarA.f23018d), new cc.j(a.f(29291676958720L, strArr), aVarA.f23019e))).toString();
                }
                zVar.e(string);
                return cc.r.f5602a;
            case 3:
                return Boolean.valueOf(xc.n.z(((ng.e) obj).f29045c, ' '));
            case 4:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                a.f(27852862914560L, xa.k.f36809a);
                ((d1.a) obj).getClass();
                return cc.r.f5602a;
            case 5:
                int i10 = StudioActivity.u;
                a.f(4849018077184L, xa.k.f36809a);
                return ((ng.e) obj).displayName();
            case 6:
                String strY = kg.g3.Q0.y(true);
                if ((strY == null || xc.n.J(strY)) && Build.VERSION.SDK_INT >= 23) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 7:
                boolean z11 = vh.m1.f35931a;
                vh.m1.A(((kg.k) obj).f26826a);
                return cc.r.f5602a;
            case 8:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_archive);
            case 9:
                a.f(203899277410304L, xa.k.f36809a);
                return Boolean.valueOf(kg.v0.a.f26938a);
            case 10:
                return 1985;
            case 11:
                return Integer.valueOf(ag.f13172q);
            case 12:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_ign_last_codec);
            case 13:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_list_desc_allow);
            case 14:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_epg_update_frequency);
            case 15:
                kg.k kVar = (kg.k) obj;
                e2.f761a.getClass();
                e2.f766f.getClass();
                if (studio.scillarium.ottnavigator.a.f33450c.d() != null) {
                    studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                    return com.applovin.impl.mediation.ads.d.c(R.string.loading_data, "…");
                }
                v0.a aVarI = v0.i();
                if (aVarI == null) {
                    return "";
                }
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                String str = studio.scillarium.ottnavigator.b.a.a().getString(R.string.last_epg_load_ok) + "\n" + vh.j1.d(aVarI.f1052c, kVar.f26826a.getResources()) + "\n" + vh.j1.c(aVarI.f1052c) + "  " + vh.j1.f(aVarI.f1052c, vh.j1.f35898a) + " (" + aVarI.f1051b + " " + studio.scillarium.ottnavigator.b.a.a().getString(R.string.seconds) + ", " + (aVarI.f1050a / 1000) + "K)";
                long jH = p2.h(e2.f764d, am.aY);
                return jH > ag.h0.t(5) + aVarI.f1052c ? androidx.appcompat.app.s.f(str, "\n", studio.scillarium.ottnavigator.b.a.a().getString(R.string.no_teleguide), ": ", vh.j1.f(jH, vh.j1.f35898a)) : str;
            case 16:
                kg.k kVar2 = (kg.k) obj;
                a.f(149851408957440L, xa.k.f36809a);
                new oh.b0(kVar2.j, null, null).q(kVar2.f26826a);
                return cc.r.f5602a;
            case 17:
                a.f(150753352089600L, xa.k.f36809a);
                return Boolean.valueOf(!kg.g3.f26666e0.l(true));
            case 18:
                a.f(151981712736256L, xa.k.f36809a);
                return 2103;
            case 19:
                return Boolean.valueOf(kg.a.f26504l);
            case 20:
                return Boolean.valueOf(!((kg.k) obj).f26829d);
            case 21:
                return new gg.a(73);
            case 22:
                return new gg.a(55);
            case 23:
                boolean z12 = vh.m1.f35931a;
                Activity activity = ((kg.k) obj).f26826a;
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                a3.c.e(R.string.feature_requires_restart, activity, null);
                return cc.r.f5602a;
            case 24:
                cc.n nVar2 = ag.g0.f588c;
                ag.g0.f586a = ((long) ((int) kg.g3.f26650a4.t(true))) * 60000;
                return cc.r.f5602a;
            case 25:
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cat_sort_mode);
            case 26:
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_prov_channel_name);
            case 27:
                studio.scillarium.ottnavigator.b bVar12 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.fold_ch_pri_suffixes);
            case 28:
                kg.k kVar3 = (kg.k) obj;
                if (!kVar3.f26833h) {
                    if (kVar3.f26832g) {
                        studio.scillarium.ottnavigator.b bVar13 = studio.scillarium.ottnavigator.b.f33462g;
                        if (!studio.scillarium.ottnavigator.b.a.a().l()) {
                            z10 = true;
                        }
                    } else {
                        z10 = true;
                    }
                }
                return Boolean.valueOf(z10);
            default:
                studio.scillarium.ottnavigator.b bVar14 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.enabled_modules);
        }
    }
}
