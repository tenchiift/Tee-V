package ah;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.os.Build;
import com.applovin.impl.v8;
import com.huawei.openalliance.ad.constant.ag;
import java.util.Collection;
import java.util.List;
import studio.scillarium.ottnavigator.MainActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.BaseTopLevelActivity;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class t implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1018a;

    public /* synthetic */ t(int i10) {
        this.f1018a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        studio.scillarium.ottnavigator.c cVarP;
        int i10 = this.f1018a;
        boolean z10 = false;
        z10 = false;
        z10 = false;
        z10 = false;
        String[] strArr = xa.k.f36809a;
        switch (i10) {
            case 0:
                ((Boolean) obj).getClass();
                e2 e2Var = e2.f761a;
                s sVar = new s(false ? 1 : 0);
                e2Var.getClass();
                e2.e(500, sVar);
                return cc.r.f5602a;
            case 1:
                return -6250256;
            case 2:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.arch_ask_leave_cfg);
            case 3:
                kg.k kVar = (kg.k) obj;
                a.f(203602924666880L, strArr);
                new mg.h(kVar.f26826a, null, kVar.j, 10).e();
                return cc.r.f5602a;
            case 4:
                a.f(202773995978752L, strArr);
                return 536;
            case 5:
                return 337;
            case 6:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_external_player);
            case 7:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.media_tunneling);
            case 8:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_next_n_desc);
            case 9:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.clear_downloaded_data);
            case 10:
                return Boolean.valueOf(!((kg.k) obj).f26833h);
            case 11:
                a.f(150512833921024L, strArr);
                return 1677;
            case 12:
                a.f(151363237445632L, strArr);
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cat_vr_continue);
                a.f(151380417314816L, strArr);
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_desc_tv_channel);
                a.f(151449136791552L, strArr);
                return v8.d(string, " (", string2, ")");
            case 13:
                a.f(149825639153664L, strArr);
                return 1262;
            case 14:
                Activity activity = ((kg.k) obj).f26826a;
                MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
                if (mainActivity != null && (cVarP = mainActivity.p()) != null) {
                    cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                    cVarP.m0(false, false);
                }
                return cc.r.f5602a;
            case 15:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                return v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_epg), ": ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.loading_data), "…");
            case 16:
                kg.k kVar2 = (kg.k) obj;
                cc.n nVar = vh.p.f35950a;
                if (!vh.p.k() && Build.VERSION.SDK_INT >= 29) {
                    try {
                        Activity activity2 = kVar2.f26826a;
                        BaseTopLevelActivity baseTopLevelActivity = activity2 instanceof BaseTopLevelActivity ? (BaseTopLevelActivity) activity2 : null;
                        if (baseTopLevelActivity != null) {
                            baseTopLevelActivity.f33632i.put(1016, new a3.b(kVar2, 5));
                        }
                        Intent intent = new Intent("android.intent.action.OPEN_DOCUMENT_TREE");
                        intent.setFlags(65);
                        kVar2.f26826a.startActivityForResult(intent, 1016);
                    } catch (ActivityNotFoundException unused) {
                        vh.t.a(kVar2);
                    } catch (Exception unused2) {
                        boolean z11 = vh.m1.f35931a;
                        Activity activity3 = kVar2.f26826a;
                        studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                        a3.c.e(R.string.error_occurred, activity3, null);
                    }
                    break;
                } else if (vh.p.k()) {
                    vh.t.b(kVar2);
                } else {
                    vh.t.a(kVar2);
                }
                return cc.r.f5602a;
            case 17:
                return "HTTP User-Agent";
            case 18:
                kg.k kVar3 = (kg.k) obj;
                if (!kVar3.f26832g && !kVar3.f26833h) {
                    if (kg.f3.X.a()) {
                        z10 = true;
                    } else {
                        e2.f761a.getClass();
                        List<ng.c> listJ = i0.j(e2.f765e, 5);
                        if (!(listJ instanceof Collection) || !listJ.isEmpty()) {
                            for (ng.c cVar : listJ) {
                                if (xc.n.z(cVar.f29018b, '|') || xc.n.z(cVar.f29018b, '[') || xc.n.z(cVar.f29018b, ':')) {
                                    z10 = true;
                                }
                            }
                        }
                    }
                }
                return Boolean.valueOf(z10);
            case 19:
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.setting_list_view_title);
            case 20:
                return Integer.valueOf(ag.f13169n);
            case 21:
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.auto_number_fav_channels);
            case 22:
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_channel_manager_channels);
            case 23:
                return new gg.a(68);
            case 24:
                kg.k kVar4 = (kg.k) obj;
                if (kg.g3.D1.l(true)) {
                    og.j.a(kVar4.f26826a);
                }
                return cc.r.f5602a;
            case 25:
                return Boolean.valueOf(((kg.k) obj).f26834i);
            case 26:
                return new gg.a(95);
            case 27:
                return Boolean.valueOf(((kg.k) obj).f26830e);
            default:
                studio.scillarium.ottnavigator.b bVar12 = studio.scillarium.ottnavigator.b.f33462g;
                return com.applovin.impl.mediation.ads.d.c(R.string.pla_menu_type, "…");
        }
    }
}
