package ah;

import android.net.ConnectivityManager;
import android.telephony.TelephonyManager;
import com.huawei.openalliance.ad.ppskit.constant.em;
import java.io.File;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class s3 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1015a;

    public /* synthetic */ s3(int i10) {
        this.f1015a = i10;
    }

    @Override // pc.a
    public final Object invoke() {
        String strF;
        boolean zL;
        int i10 = this.f1015a;
        int i11 = 2;
        int i12 = 0;
        z = false;
        z = false;
        boolean z10 = false;
        String[] strArr = xa.k.f36809a;
        switch (i10) {
            case 0:
                return kg.g3.Z.y(true);
            case 1:
                return cg.r.a.values();
            case 2:
                String strF2 = a.f(34969623724032L, strArr);
                cc.n nVar = vh.p.f35950a;
                if (vh.p.k()) {
                    strF = a.f(34982508625920L, strArr);
                } else if (vh.p.i()) {
                    strF = a.f(34995393527808L, strArr);
                } else {
                    strF = vh.m1.p(null) ? a.f(35008278429696L, strArr) : a.f(35034048233472L, strArr);
                }
                Map<String, String> mapSingletonMap = Collections.singletonMap(strF2, strF);
                ch.o oVar = (ch.o) fh.n.f23013a.getValue();
                String strF3 = a.f(35042638168064L, strArr);
                o5 o5Var = new o5(i11);
                oVar.getClass();
                a.f(144822002253824L, strArr);
                a.f(144852067024896L, strArr);
                a.f(144882131795968L, strArr);
                oVar.c(strF3, mapSingletonMap, o5Var);
                return cc.r.f5602a;
            case 3:
                try {
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    File file = new File(studio.scillarium.ottnavigator.b.a.a().getCacheDir(), "imgepg");
                    if (!file.exists()) {
                        return cc.r.f5602a;
                    }
                    cc.n nVar2 = ag.g0.f588c;
                    long jCurrentTimeMillis = (System.currentTimeMillis() + ag.g0.f586a) - ag.h0.r(7);
                    File[] fileArrListFiles = file.listFiles();
                    if (fileArrListFiles != null) {
                        int i13 = 0;
                        for (File file2 : fileArrListFiles) {
                            if (file2.isFile() && file2.lastModified() < jCurrentTimeMillis && file2.delete()) {
                                i13++;
                            }
                        }
                        i12 = i13;
                    }
                    if (i12 > 0) {
                        cc.n nVar3 = ag.g0.f588c;
                    }
                    return cc.r.f5602a;
                } catch (Exception e10) {
                    ag.g0.b(e10, null);
                }
                break;
            case 4:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return new CopyOnWriteArrayList();
            case 5:
                return new gg.a(91);
            case 6:
                return a.f(152883655868416L, strArr);
            case 7:
                String strF4 = a.f(152093381885952L, strArr);
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.column_1_view);
                a.f(152106266787840L, strArr);
                cc.j jVar = new cc.j(strF4, string);
                String strF5 = a.f(152170691297280L, strArr);
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.row_1_view);
                a.f(152183576199168L, strArr);
                Map mapG = dc.b0.g(jVar, new cc.j(strF5, string2));
                uc.f fVar = new uc.f(2, 20, 1);
                int iC = dc.a0.c(dc.m.O(fVar));
                if (iC < 16) {
                    iC = 16;
                }
                LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
                Iterator it = fVar.iterator();
                while (((uc.e) it).f34761c) {
                    int iNextInt = ((uc.e) it).nextInt();
                    linkedHashMap.put(String.valueOf(iNextInt), String.valueOf(iNextInt));
                }
                return dc.b0.i(mapG, linkedHashMap);
            case 8:
                Boolean bool = p0.f956a;
                if (bool != null) {
                    zL = bool.booleanValue();
                } else {
                    zL = kg.g3.f26666e0.l(true);
                    p0.f956a = Boolean.valueOf(zL);
                }
                if (zL || ((int) kg.g3.f26778y0.t(true)) < 0) {
                    return a.f(158338264334336L, strArr);
                }
                cc.n nVar4 = vh.p.f35950a;
                return vh.p.i() ? a.f(158364034138112L, strArr) : a.f(158394098909184L, strArr);
            case 9:
                kg.g3.f26686i.getClass();
                return kg.g3.a.f().edit();
            case 10:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_search);
                a.f(114911850004480L, strArr);
                return string3;
            case 11:
                kg.g3.a aVar = kg.g3.f26686i;
                kg.g3 g3Var = kg.g3.A4;
                kg.g3.a.c(aVar, g3Var, Boolean.valueOf(!g3Var.l(true)));
                return cc.r.f5602a;
            case 12:
                return new ag.y();
            case 13:
                return Boolean.valueOf(kg.f3.f26633t.a());
            case 14:
                cc.n nVar5 = vh.p.f35950a;
                if (vh.p.d().hasSystemFeature("android.hardware.telephony") && !vh.p.j()) {
                    Object systemService = vh.p.b().getSystemService(em.f14837a);
                    TelephonyManager telephonyManager = systemService instanceof TelephonyManager ? (TelephonyManager) systemService : null;
                    if ((telephonyManager != null ? telephonyManager.getPhoneType() : 0) != 0) {
                        z10 = true;
                    }
                }
                return Boolean.valueOf(z10);
            case 15:
                return a.f(17995912970240L, strArr);
            default:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return (ConnectivityManager) studio.scillarium.ottnavigator.b.a.a().getSystemService("connectivity");
        }
    }
}
