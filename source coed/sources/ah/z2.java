package ah;

import android.content.Intent;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import java.io.File;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class z2 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1133a;

    public /* synthetic */ z2(int i10) {
        this.f1133a = i10;
    }

    /* JADX WARN: Code duplicated, block: B:56:0x021c  */
    /* JADX WARN: Code duplicated, block: B:58:0x0222  */
    @Override // pc.l
    public final Object invoke(Object obj) {
        cc.j jVar;
        int i10 = this.f1133a;
        int i11 = 2;
        String[] strArr = xa.k.f36809a;
        boolean z10 = false;
        switch (i10) {
            case 0:
                ((sh.h.c) obj).a(kg.f3.R.a());
                return cc.r.f5602a;
            case 1:
                File file = (File) obj;
                a.f(24056111824896L, strArr);
                if (file.isFile()) {
                    String name = file.getName();
                    a.f(24068996726784L, strArr);
                    if (!xc.l.q(name, a.f(24124831301632L, strArr), false)) {
                        z10 = true;
                    }
                }
                return Boolean.valueOf(z10);
            case 2:
                return Boolean.valueOf(((cg.z) obj).j);
            case 3:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.hint_long_ok_menu);
            case 4:
                ((d1.a) obj).h();
                return cc.r.f5602a;
            case 5:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                a.f(28033251540992L, strArr);
                ((d1.a) obj).getClass();
                return cc.r.f5602a;
            case 6:
                kg.k kVar = (kg.k) obj;
                if (kVar.f26833h) {
                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                    return "v".concat(studio.scillarium.ottnavigator.b.a.a().k());
                }
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                String strE = a9.a.e("v", studio.scillarium.ottnavigator.b.a.a().k(), " ", kVar.f26828c ? (String) vh.f1.D.getValue() : "");
                boolean z11 = kg.a.f26494a;
                cc.n nVar = ag.g0.f588c;
                return dc.s.h0(dc.k.v(new String[]{strE, androidx.appcompat.app.q.b(7, ((long) kg.f3.f26604c.d()) * 1000) < System.currentTimeMillis() + ag.g0.f586a ? studio.scillarium.ottnavigator.b.a.a().getString(R.string.premium_note_dev) : null}), "\n", null, null, null, 62);
            case 7:
                List listAsList = Arrays.asList(5, 10, 15, 20, 25, 30, 35, 40, 45, 50, 55, 60, 70, 80, 90, 100, 110, 120, 150, 180, 210, Integer.valueOf(ct.f14579i), 270, 300);
                int iC = dc.a0.c(dc.m.O(listAsList));
                LinkedHashMap linkedHashMap = new LinkedHashMap(iC >= 16 ? iC : 16);
                Iterator it = listAsList.iterator();
                while (it.hasNext()) {
                    int iIntValue = ((Number) it.next()).intValue();
                    String strValueOf = String.valueOf(iIntValue);
                    studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                    linkedHashMap.put(strValueOf, iIntValue + " " + studio.scillarium.ottnavigator.b.a.a().getString(R.string.seconds));
                }
                return linkedHashMap;
            case 8:
                kg.k kVar2 = (kg.k) obj;
                a.f(203426831007744L, strArr);
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_field_url);
                a.f(203444010876928L, strArr);
                new sh.a3(string, false, null, 14).q(kVar2.f26826a, null, new ch.h(kVar2, i11));
                return cc.r.f5602a;
            case 9:
                return 239;
            case 10:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j("1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.no)), new cc.j("2", studio.scillarium.ottnavigator.b.a.a().getString(R.string.profile_speed_q)), new cc.j("3", studio.scillarium.ottnavigator.b.a.a().getString(R.string.profile_middle_q)), new cc.j("4", studio.scillarium.ottnavigator.b.a.a().getString(R.string.profile_high_q)));
            case 11:
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j("-1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.selection_bitrate_lowest)), new cc.j("0", studio.scillarium.ottnavigator.b.a.a().getString(R.string.auto_detected)), new cc.j("1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.selection_bitrate_highest)));
            case 12:
                uc.f fVar = new uc.f(-1, 20, 1);
                int iC2 = dc.a0.c(dc.m.O(fVar));
                LinkedHashMap linkedHashMap2 = new LinkedHashMap(iC2 >= 16 ? iC2 : 16);
                Iterator it2 = fVar.iterator();
                while (((uc.e) it2).f34761c) {
                    int iNextInt = ((uc.e) it2).nextInt();
                    if (iNextInt == -1) {
                        studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                        jVar = new cc.j("-1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.auto_detected));
                    } else if (iNextInt != 0) {
                        jVar = new cc.j(String.valueOf(iNextInt), String.valueOf(iNextInt));
                    } else {
                        studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                        jVar = new cc.j("0", studio.scillarium.ottnavigator.b.a.a().getString(R.string.no));
                    }
                    linkedHashMap2.put(jVar.f5588a, jVar.f5589b);
                }
                return linkedHashMap2;
            case 13:
                return new gg.a(56);
            case 14:
                kg.k kVar3 = (kg.k) obj;
                if (kVar3.f26830e && !kVar3.f26833h) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 15:
                kg.k kVar4 = (kg.k) obj;
                if (!kVar4.f26834i) {
                    z10 = true;
                } else if (kVar4.f26832g) {
                    studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                    if (!studio.scillarium.ottnavigator.b.a.a().l()) {
                        boolean z12 = kg.a.f26494a;
                        if (!kVar4.f26829d) {
                            z10 = true;
                        }
                    }
                } else {
                    boolean z13 = kg.a.f26494a;
                    if (!kVar4.f26829d) {
                        z10 = true;
                    }
                }
                return Boolean.valueOf(z10);
            case 16:
                a.f(150418344640512L, strArr);
                p0.a(((kg.k) obj).f26826a);
                return cc.r.f5602a;
            case 17:
                a.f(149361782685696L, strArr);
                studio.scillarium.ottnavigator.b bVar12 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_settings);
                a.f(149378962554880L, strArr);
                return "Android ".concat(string2);
            case 18:
                a.f(149469156868096L, strArr);
                ((kg.k) obj).f26826a.startActivity(new Intent(a.f(149482041769984L, strArr)));
                return cc.r.f5602a;
            case 19:
                cc.n nVar2 = vh.p.f35950a;
                return Boolean.valueOf(!vh.p.i());
            case 20:
                kg.z0 z0Var = kg.e1.f26549x;
                return 1103;
            case 21:
                studio.scillarium.ottnavigator.b bVar13 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_ch_icons_dir);
            case 22:
                return 106;
            case 23:
                return Boolean.valueOf(!((kg.k) obj).f26833h);
            case 24:
                List listAsList2 = Arrays.asList(20, 25, 30, 35, 40, 45, 50, 55, 60, 65, 70, 75, 80, 85, 90, 95, 100);
                int iC3 = dc.a0.c(dc.m.O(listAsList2));
                LinkedHashMap linkedHashMap3 = new LinkedHashMap(iC3 >= 16 ? iC3 : 16);
                Iterator it3 = listAsList2.iterator();
                while (it3.hasNext()) {
                    int iIntValue2 = ((Number) it3.next()).intValue();
                    linkedHashMap3.put(String.valueOf(iIntValue2), iIntValue2 + "%");
                }
                return linkedHashMap3;
            case 25:
                studio.scillarium.ottnavigator.b bVar14 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.allow_changing_system_cat_order);
            case 26:
                studio.scillarium.ottnavigator.b bVar15 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.use_local_ch_numbers);
            case 27:
                studio.scillarium.ottnavigator.b bVar16 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.fold_duplicate_channels);
            case 28:
                kg.k kVar5 = (kg.k) obj;
                if (kg.v0.a.f26940c && kVar5.f26834i && !kVar5.f26832g && kg.g3.H1.l(true)) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            default:
                studio.scillarium.ottnavigator.b bVar17 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_pip_title);
        }
    }
}
