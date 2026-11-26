package fh;

import ah.d1;
import android.app.Activity;
import android.content.Intent;
import com.applovin.impl.v8;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import kg.f3;
import kg.g3;
import kg.v0;
import oh.h3;
import studio.scillarium.ottnavigator.R;
import vh.j1;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class d implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f22914a;

    public /* synthetic */ d(int i10) {
        this.f22914a = i10;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:73:0x0265  */
    /* JADX WARN: Code duplicated, block: B:75:0x026d  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    @Override // pc.l
    public final Object invoke(Object obj) {
        boolean z10 = false;
        switch (this.f22914a) {
            case 0:
                return Boolean.TRUE;
            case 1:
                ((d1.a) obj).j();
                return cc.r.f5602a;
            case 2:
                return new gg.a(44);
            case 3:
                return Boolean.valueOf(!((kg.k) obj).f26831f);
            case 4:
                String[] strArr = xa.k.f36809a;
                ah.a.f(203508435386368L, strArr);
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_backup_load);
                ah.a.f(203525615255552L, strArr);
                return string;
            case 5:
                kg.k kVar = (kg.k) obj;
                String[] strArr2 = xa.k.f36809a;
                ah.a.f(201996606898176L, strArr2);
                Intent intent = new Intent(ah.a.f(202013786767360L, strArr2));
                intent.addCategory(ah.a.f(202176995524608L, strArr2));
                intent.setType(ah.a.f(202318729445376L, strArr2));
                String strF = ah.a.f(202365974085632L, strArr2);
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                String strReplace = studio.scillarium.ottnavigator.b.a.a().f().replace(' ', '_');
                if (strReplace.length() != 0) {
                    Locale locale = Locale.getDefault();
                    ah.a.f(202481938202624L, strArr2);
                    strReplace = strReplace.toLowerCase(locale);
                    ah.a.f(202550657679360L, strArr2);
                }
                cc.n nVar = ag.g0.f588c;
                intent.putExtra(strF, v8.d(strReplace, aw.ky, j1.b(System.currentTimeMillis() + ag.g0.f586a), ".backup"));
                try {
                    kVar.f26826a.startActivityForResult(intent, 1012);
                    break;
                } catch (Exception unused) {
                    boolean z11 = m1.f35931a;
                    Activity activity = kVar.f26826a;
                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                    String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred);
                    ah.a.f(202627967090688L, strArr2);
                    m1.B(activity, string2, null);
                }
                return cc.r.f5602a;
            case 6:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j("-1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.do_not_show)), new cc.j("0", studio.scillarium.ottnavigator.b.a.a().getString(R.string.enable)), new cc.j("1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.save_between_launch)));
            case 7:
                return Boolean.valueOf(!((kg.k) obj).f26833h);
            case 8:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.auto_select_vtrack_by_resolution);
            case 9:
                String strC = f3.G.c();
                if (strC != null) {
                    switch (strC.hashCode()) {
                        case 113668:
                            if (!strC.equals("sbs")) {
                                og.a0 a0Var = og.a0.f29882a;
                                if (og.a0.f()) {
                                    z10 = true;
                                }
                            }
                            break;
                        case 109237997:
                            if (!strC.equals("sbs_h")) {
                                og.a0 a0Var2 = og.a0.f29882a;
                                if (og.a0.f()) {
                                    z10 = true;
                                }
                            }
                            break;
                        case 109238001:
                            if (!strC.equals("sbs_l")) {
                                og.a0 a0Var3 = og.a0.f29882a;
                                if (og.a0.f()) {
                                    z10 = true;
                                }
                            }
                            break;
                        case 109238008:
                            if (!strC.equals("sbs_s")) {
                                og.a0 a0Var4 = og.a0.f29882a;
                                if (og.a0.f()) {
                                    z10 = true;
                                }
                            }
                            break;
                        default:
                            og.a0 a0Var5 = og.a0.f29882a;
                            if (og.a0.f()) {
                                z10 = true;
                            }
                            break;
                    }
                } else {
                    og.a0 a0Var6 = og.a0.f29882a;
                    if (og.a0.f()) {
                        z10 = true;
                    }
                }
                return Boolean.valueOf(z10);
            case 10:
                return dc.b0.g(new cc.j("-1", "tvg-name"), new cc.j("0", "tvg-id  OR  tvg-name"), new cc.j("1", "tvg-id  AND  tvg-name"), new cc.j("2", "tvg-id"));
            case 11:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_no_teleguide);
            case 12:
                return (List) obj;
            case 13:
                new h3().m(((kg.k) obj).f26826a);
                return cc.r.f5602a;
            case 14:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_settings);
            case 15:
                String[] strArr3 = xa.k.f36809a;
                ah.a.f(150431229542400L, strArr3);
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_enter_child_mode);
                ah.a.f(150448409411584L, strArr3);
                return string3;
            case 16:
                String[] strArr4 = xa.k.f36809a;
                ah.a.f(151200028688384L, strArr4);
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cat_vr_continue);
                ah.a.f(151217208557568L, strArr4);
                String string5 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_desc_exact_tv_shows);
                ah.a.f(151285928034304L, strArr4);
                return v8.d(string4, " (", string5, ")");
            case 17:
                String[] strArr5 = xa.k.f36809a;
                ah.a.f(149593710919680L, strArr5);
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                String string6 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_channel_manager);
                ah.a.f(149610890788864L, strArr5);
                return string6;
            case 18:
                boolean z12 = m1.f35931a;
                Activity activity2 = ((kg.k) obj).f26826a;
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                a3.c.e(R.string.feature_requires_restart, activity2, null);
                return cc.r.f5602a;
            case 19:
                og.a0 a0Var7 = og.a0.f29882a;
                return Boolean.valueOf(og.a0.e());
            case 20:
                return new gg.a(56);
            case 21:
                studio.scillarium.ottnavigator.b bVar12 = studio.scillarium.ottnavigator.b.f33462g;
                Map mapSingletonMap = Collections.singletonMap("0", studio.scillarium.ottnavigator.b.a.a().getString(R.string.no));
                uc.f fVar = new uc.f(1, 23, 1);
                int iC = dc.a0.c(dc.m.O(fVar));
                if (iC < 16) {
                    iC = 16;
                }
                LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
                Iterator it = fVar.iterator();
                while (((uc.e) it).f34761c) {
                    int iNextInt = ((uc.e) it).nextInt();
                    String strValueOf = String.valueOf(iNextInt);
                    studio.scillarium.ottnavigator.b bVar13 = studio.scillarium.ottnavigator.b.f33462g;
                    linkedHashMap.put(strValueOf, aw.ky + iNextInt + " " + studio.scillarium.ottnavigator.b.a.a().getString(R.string.hours));
                }
                return dc.b0.i(mapSingletonMap, linkedHashMap);
            case 22:
                boolean z13 = m1.f35931a;
                Activity activity3 = ((kg.k) obj).f26826a;
                studio.scillarium.ottnavigator.b bVar14 = studio.scillarium.ottnavigator.b.f33462g;
                a3.c.e(R.string.feature_requires_restart, activity3, null);
                return cc.r.f5602a;
            case 23:
                studio.scillarium.ottnavigator.b bVar15 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.use_spacing_between_elem);
            case 24:
                vh.c0.f35794c = g3.f26649a3.l(true);
                return cc.r.f5602a;
            case 25:
                return Boolean.valueOf(((int) g3.f26730p3.t(true)) >= 0);
            case 26:
                return Boolean.valueOf(((int) g3.S.t(true)) == 0);
            case 27:
                studio.scillarium.ottnavigator.b bVar16 = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j("internal", studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_use_internal)), new cc.j("chooser", studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_ext_player_chooser)), new cc.j("external", studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_external_player)));
            case 28:
                return Boolean.valueOf(v0.a.f26949m);
            default:
                return 1111;
        }
    }
}
