package ah;

import android.app.Activity;
import android.os.Build;
import android.os.Handler;
import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class d4 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f740a;

    public /* synthetic */ d4(int i10) {
        this.f740a = i10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.l
    public final Object invoke(Object obj) {
        String string;
        String strI;
        String str;
        String string2;
        int i10 = 0;
        z = false;
        boolean z10 = false;
        int i11 = 0;
        z = false;
        boolean z11 = false;
        z = false;
        z = false;
        z = false;
        boolean z12 = false;
        z = false;
        boolean z13 = false;
        switch (this.f740a) {
            case 0:
                cc.n nVar = ag.g0.f588c;
                return Boolean.valueOf((androidx.appcompat.app.q.b(14, ((long) ((jh.j) obj).f25967c.f22884r) * 1000) < System.currentTimeMillis() + ag.g0.f586a ? 1 : 0) ^ 1);
            case 1:
                return Boolean.valueOf(!((q5.a) obj).f986b);
            case 2:
                Byte b10 = (Byte) obj;
                b10.byteValue();
                String[] strArr = xa.k.f36809a;
                String str2 = String.format(a.f(145036750618624L, strArr), Arrays.copyOf(new Object[]{b10}, 1));
                a.f(145058225455104L, strArr);
                return str2;
            case 3:
                fh.c.a aVar = (fh.c.a) obj;
                if (!aVar.f22909a && !aVar.f22910b) {
                    z13 = true;
                }
                return Boolean.valueOf(z13);
            case 4:
                kg.k kVar = (kg.k) obj;
                if (!kVar.f26833h && Build.VERSION.SDK_INT >= 28) {
                    cc.n nVar2 = vh.p.f35950a;
                    if (!vh.p.i()) {
                        List<Integer> list = nh.e.f29112a;
                        if (nh.e.b(kVar.f26826a).size() <= 1) {
                            z12 = true;
                        }
                    }
                }
                return Boolean.valueOf(z12);
            case 5:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.use_fixed_screen_res);
            case 6:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.show_installation_number);
            case 7:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.reopen_stream_if_paused_for_a_while);
            case 8:
                String[] strArr2 = xa.k.f36809a;
                a.f(201902117617664L, strArr2);
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_backup_data);
                a.f(201919297486848L, strArr2);
                return string3;
            case 9:
                a.f(203310866890752L, xa.k.f36809a);
                if (kg.a.f26494a) {
                    cc.n nVar3 = vh.p.f35950a;
                    if (!vh.p.k() || ((int) kg.g3.f26778y0.t(true)) > 0) {
                        z11 = true;
                    }
                }
                return Boolean.valueOf(z11);
            case 10:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_prov_categories_merge);
            case 11:
                kg.g3.f26686i.getClass();
                Map mapG = kg.g3.a.g();
                ArrayList arrayList = new ArrayList(mapG.size());
                for (Map.Entry entry : mapG.entrySet()) {
                    Object key = entry.getKey();
                    int iIntValue = ((Number) ((cc.j) entry.getValue()).f5589b).intValue();
                    if (iIntValue == 0) {
                        string = "";
                    } else {
                        studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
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
            case 12:
                return new gg.a(72);
            case 13:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.current_epg_info);
            case 14:
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_epg);
            case 15:
                a.f(150633093005312L, xa.k.f36809a);
                return new gg.a(40);
            case 16:
                String[] strArr3 = xa.k.f36809a;
                a.f(151676770058240L, strArr3);
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.atv_split_to_different_channels);
                a.f(151693949927424L, strArr3);
                return string4;
            case 17:
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_field_login);
            case 18:
                kg.k kVar2 = (kg.k) obj;
                if (kg.v0.a.f26951o && kVar2.f26831f) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 19:
                kg.k kVar3 = (kg.k) obj;
                androidx.lifecycle.x<hh.o> xVar = studio.scillarium.ottnavigator.a.f33450c;
                if (((hh.o) xVar.d()) == null) {
                    pc.a<cc.r> aVar2 = kVar3.j;
                    if (aVar2 != null) {
                        aVar2.invoke();
                    }
                } else {
                    hh.o oVar = (hh.o) xVar.d();
                    if (oVar == null) {
                        return cc.r.f5602a;
                    }
                    Activity activity = kVar3.f26826a;
                    cc.n nVar4 = ag.g0.f588c;
                    Integer num = -1;
                    long jLongValue = num.longValue();
                    kg.o oVar2 = new kg.o(activity, oVar);
                    if (jLongValue <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(oVar2);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(oVar2, jLongValue);
                    }
                }
                return cc.r.f5602a;
            case 20:
                String strY = kg.g3.f26677g1.y(true);
                if (strY == null || xc.n.J(strY)) {
                    studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                    File file = new File(studio.scillarium.ottnavigator.b.a.a().getCacheDir(), "logopack");
                    if (file.exists()) {
                        File[] fileArrListFiles = file.listFiles();
                        if (fileArrListFiles != null) {
                            for (File file2 : fileArrListFiles) {
                                file2.delete();
                            }
                        }
                        file.delete();
                    }
                    cg.l lVar = cg.l.f5886x;
                    lVar.getClass();
                    cg.k.h(lVar, null);
                    vh.a0.f35777a = false;
                    e2 e2Var = e2.f761a;
                    s sVar = new s(i10);
                    e2Var.getClass();
                    e2.e(500, sVar);
                } else {
                    vh.a0.b(strY, new c4(18));
                }
                return cc.r.f5602a;
            case 21:
                return new gg.a(33);
            case 22:
                uc.d dVarU = uc.j.u(new uc.f(-720, 720, 1), 30);
                int iC = dc.a0.c(dc.m.O(dVarU));
                if (iC < 16) {
                    iC = 16;
                }
                LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
                Iterator it = dVarU.iterator();
                while (((uc.e) it).f34761c) {
                    int iNextInt = ((uc.e) it).nextInt();
                    String strValueOf = String.valueOf(iNextInt);
                    if (Integer.MIN_VALUE > iNextInt || iNextInt >= 0) {
                        if (iNextInt == 0) {
                            studio.scillarium.ottnavigator.b bVar12 = studio.scillarium.ottnavigator.b.f33462g;
                            string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.no);
                        } else {
                            strI = vh.j1.i(((long) iNextInt) * 1000);
                            str = "+ ";
                        }
                        linkedHashMap.put(strValueOf, string2);
                    } else {
                        strI = vh.j1.i(((long) iNextInt) * (-1000));
                        str = "- ";
                    }
                    string2 = androidx.appcompat.widget.y.e(str, strI);
                    linkedHashMap.put(strValueOf, string2);
                }
                return linkedHashMap;
            case 23:
                return new gg.a(3);
            case 24:
                return 1211;
            case 25:
                studio.scillarium.ottnavigator.b bVar13 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_extended);
            case 26:
                studio.scillarium.ottnavigator.b bVar14 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_extended);
            case 27:
                studio.scillarium.ottnavigator.b bVar15 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_media_library_dnla);
            default:
                studio.scillarium.ottnavigator.b bVar16 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.radio_stations);
        }
    }
}
