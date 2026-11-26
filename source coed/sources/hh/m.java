package hh;

import ah.d1;
import ah.e2;
import ah.i0;
import ah.l0;
import ah.p2;
import ah.s3;
import ah.v0;
import android.util.LruCache;
import android.util.SparseArray;
import com.huawei.openalliance.ad.ppskit.am;
import com.huawei.openalliance.ad.ppskit.constant.et;
import java.io.File;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.CopyOnWriteArrayList;
import kg.f3;
import kg.g3;
import sh.p3;
import studio.scillarium.ottnavigator.R;
import vh.j1;
import vh.m1;
import vh.q1;

/* JADX INFO: loaded from: classes4.dex */
public final class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final o f24093a;

    public interface a {
        void a(List list, ng.e eVar);
    }

    public m(o oVar) {
        boolean zB;
        this.f24093a = oVar;
        try {
            zB = b();
        } catch (Exception e10) {
            this.f24093a.f24108i.add("error with teleguide loading " + e10.getMessage());
            this.f24093a.f24108i.add("FAIL");
            og.b0.b(e10);
            zB = false;
        }
        if (zB) {
            og.b0.a("end_epg_load", new Object[0]);
        }
    }

    public static void c(z zVar, o oVar, k kVar, int i10) {
        SparseArray<List<String>> sparseArray = zVar.f24154f;
        List<String> list = sparseArray != null ? sparseArray.get(i10) : null;
        cc.n nVar = ag.g0.f588c;
        if (list != null) {
            for (String strE : list) {
                String[] strArr = xa.k.f36809a;
                ah.a.f(11901354377216L, strArr);
                if (!xc.n.y(strE, ah.a.f(11918534246400L, strArr), false)) {
                    strE = androidx.appcompat.widget.y.e(et.f14871a, strE);
                }
                oVar.f24108i.add("loading fallback of epg source " + zVar.a() + "…");
                cc.n nVar2 = ag.g0.f588c;
                if (new f(strE).b((g0) kVar.invoke(), oVar, zVar, null) == 0) {
                    return;
                }
            }
        }
    }

    public final void a(o oVar, List<z> list) throws InterruptedException {
        e2 e2Var = e2.f761a;
        dc.r rVar = new dc.r(list);
        i iVar = new i(0, oVar, this);
        int i10 = g3.N0.l(true) ? 4 : 1;
        e2Var.getClass();
        e2.b(rVar, iVar, i10);
    }

    /* JADX WARN: Code duplicated, block: B:109:0x02ac  */
    /* JADX WARN: Code duplicated, block: B:54:0x011c  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r12v13, types: [java.lang.Object, java.util.Map] */
    public final boolean b() throws InterruptedException {
        Boolean bool;
        boolean zBooleanValue;
        int i10;
        CopyOnWriteArrayList<String> copyOnWriteArrayList = this.f24093a.f24108i;
        cc.n nVar = ag.g0.f588c;
        copyOnWriteArrayList.add(androidx.mediarouter.media.x.d("EPG loading started at ", j1.f(System.currentTimeMillis() + ag.g0.f586a, j1.f35898a), " [", j1.c(System.currentTimeMillis() + ag.g0.f586a), "]"));
        e2.f761a.getClass();
        long jH = p2.h(e2.f764d, am.aY);
        List<og.a0.a> list = og.a0.f29884c;
        int i11 = 1;
        if (!(list instanceof Collection) || !list.isEmpty()) {
            Iterator<T> it = list.iterator();
            while (true) {
                if (!it.hasNext()) {
                    bool = Boolean.FALSE;
                    break;
                }
                og.v vVar = ((og.a0.a) it.next()).f29896l;
                if (vVar == null) {
                    vVar = null;
                }
                if (!vVar.a()) {
                    if ((jg.a.f25653b & 2) != 2) {
                        bool = Boolean.FALSE;
                        break;
                    }
                    e2.f761a.getClass();
                    if (e2.f770k && jH <= 0) {
                        bool = Boolean.FALSE;
                        break;
                    }
                    if ((jg.a.f25653b & 32) != 32) {
                        if (!kg.a.f26506n || !f3.f26624m0.a() || q1.a()) {
                            if (f3.V.a() && !vh.p.h()) {
                                bool = Boolean.FALSE;
                                break;
                            }
                            cc.n nVar2 = ag.g0.f588c;
                            if (ag.h0.s(Integer.valueOf((int) g3.M0.t(true))) + jH >= System.currentTimeMillis() + ag.g0.f586a) {
                                bool = null;
                                break;
                            }
                            bool = Boolean.TRUE;
                            break;
                        }
                        bool = Boolean.FALSE;
                        break;
                    }
                    bool = Boolean.TRUE;
                    break;
                }
            }
        } else {
            bool = Boolean.FALSE;
            break;
        }
        if (bool != null) {
            zBooleanValue = bool.booleanValue();
        } else {
            e2.f761a.getClass();
            e2.f766f.getClass();
            v0.a aVarI = v0.i();
            if (aVarI == null || jH <= ag.h0.s(4) + aVarI.f1052c) {
                zBooleanValue = false;
            } else {
                cc.n nVar3 = ag.g0.f588c;
                if (ag.h0.t(30) + jH < System.currentTimeMillis() + ag.g0.f586a) {
                    zBooleanValue = true;
                } else {
                    zBooleanValue = false;
                }
            }
        }
        if (!zBooleanValue) {
            this.f24093a.f24108i.add("no need for update");
            return false;
        }
        int i12 = jg.a.f25653b & (-33);
        if (i12 != jg.a.f25653b) {
            jg.a.f25653b = i12;
            CopyOnWriteArrayList<d1.a> copyOnWriteArrayList2 = d1.f732a;
            d1.b(new bg.d(2));
        }
        e2.f761a.getClass();
        List listJ = i0.j(e2.f765e, 5);
        ArrayList arrayList = new ArrayList();
        for (Object obj : listJ) {
            if (kotlin.jvm.internal.l.a(((ng.c) obj).p().f989c, Boolean.TRUE)) {
                arrayList.add(obj);
            }
        }
        Set setA0 = dc.s.A0(arrayList);
        e2.f761a.getClass();
        List listL = i0.l(e2.f765e, null, false, 51);
        ArrayList arrayList2 = new ArrayList();
        for (Object obj2 : listL) {
            ng.e eVar = (ng.e) obj2;
            if (!dc.s.U(setA0, eVar.f29048f) && eVar.a("ext") == null && !kotlin.jvm.internal.l.a(eVar.q().f910s, Boolean.TRUE)) {
                arrayList2.add(obj2);
            }
        }
        List listR0 = dc.s.r0(arrayList2, new l0(2));
        o oVar = this.f24093a;
        SparseArray sparseArray = new SparseArray();
        List<ng.e> list2 = listR0;
        for (ng.e eVar2 : list2) {
            int i13 = eVar2.f29054m;
            if (i13 != 0) {
                ArrayList arrayList3 = (ArrayList) sparseArray.get(i13);
                if (arrayList3 == null) {
                    arrayList3 = new ArrayList();
                    sparseArray.put(i13, arrayList3);
                }
                arrayList3.add(eVar2);
            }
        }
        int size = sparseArray.size();
        for (int i14 = 0; i14 < size; i14++) {
            oVar.f24104e.put(sparseArray.keyAt(i14), new o.a((List) sparseArray.valueAt(i14), true));
        }
        oVar.f24105f = new o.a(listR0, false);
        ArrayList arrayListB = z.a.b(this.f24093a, null);
        List<z> listA = z.a.a(arrayListB, this.f24093a, true);
        o oVar2 = this.f24093a;
        ArrayList arrayListL0 = dc.s.l0(listA, arrayListB);
        for (ng.e eVar3 : list2) {
            String str = (String) eVar3.q().u.get("epgl");
            cc.j jVar = str == null ? null : new cc.j(xc.n.h0(str, ':'), xc.n.c0(':', str, str));
            if (jVar == null) {
                break;
                break;
            }
            String str2 = (String) jVar.f5588a;
            String str3 = (String) jVar.f5589b;
            if (arrayListL0.isEmpty()) {
                break;
            }
            int size2 = arrayListL0.size();
            int i15 = 0;
            while (true) {
                if (i15 >= size2) {
                    break;
                    break;
                }
                Object obj3 = arrayListL0.get(i15);
                i15++;
                if (kotlin.jvm.internal.l.a(str2, ((z) obj3).f24156h)) {
                    oVar2.f24106g.add(new cc.o(eVar3, str2, str3));
                    break;
                }
            }
        }
        this.f24093a.f24108i.add(androidx.mediarouter.media.x.c("will process ", arrayListB.size(), " provider + ", listA.size(), " extra epg sources"));
        int size3 = listA.size() + arrayListB.size();
        if (size3 < 1) {
            this.f24093a.f24108i.add("Your playlist does not have any EPG source placed by your provider! Contact your provider, asking for an EPG source to configure, or setup a different EPG source.");
            return false;
        }
        og.b0.a("start_epg_load", "manual", Boolean.valueOf(this.f24093a.f24100a));
        if (!arrayListB.isEmpty()) {
            this.f24093a.f24108i.add("load from provider sources…");
            a(this.f24093a, arrayListB);
        }
        if (!listA.isEmpty()) {
            this.f24093a.f24108i.add("load from extra sources…");
            a(this.f24093a, listA);
        }
        ag.z<String, String> zVar = this.f24093a.j;
        if (zVar.f627a == 0) {
            zVar = null;
        }
        if (zVar != null) {
            cg.l lVar = cg.l.f5869e;
            lVar.getClass();
            cg.w wVarB = cg.k.b(lVar, null);
            if (wVarB == null) {
                wVarB = new cg.w((fg.c) null, (Map) null, (cg.r) null, 15);
            }
            LinkedHashMap linkedHashMap = new LinkedHashMap(wVarB.f5919c);
            zVar.c(new gh.h(linkedHashMap, i11));
            lVar.a(new cg.w((fg.c) null, linkedHashMap, (cg.r) null, 11));
        }
        e2 e2Var = e2.f761a;
        e2Var.getClass();
        p2 p2Var = e2.f764d;
        cc.n nVar4 = ag.g0.f588c;
        Long lValueOf = Long.valueOf(System.currentTimeMillis() + ag.g0.f586a);
        p2Var.getClass();
        cg.k.l(am.aY, lValueOf.toString());
        long jCurrentTimeMillis = System.currentTimeMillis() + ag.g0.f586a;
        o oVar3 = this.f24093a;
        long j = 1000;
        long j10 = (jCurrentTimeMillis - oVar3.f24101b) / j;
        int i16 = oVar3.f24107h.get();
        if (i16 > 1000) {
            cg.k.l(am.aC, i16 + "//" + j10 + "/" + ((int) ((System.currentTimeMillis() + ag.g0.f586a) / j)));
            cg.k.l(am.bs, dc.s.h0(og.a0.f29884c, ",", null, null, new ch.a(1), 30));
        }
        this.f24093a.f24108i.add("all data saved, " + i16 + " records processed in " + j10 + " seconds");
        String[] strArr = xa.k.f36809a;
        String strF = ah.a.f(208271554117632L, strArr);
        String strF2 = ah.a.f(208318798757888L, strArr);
        Integer numValueOf = Integer.valueOf(size3);
        String strF3 = ah.a.f(208353158496256L, strArr);
        Long lValueOf2 = Long.valueOf(Math.round(j10 / 60.0d));
        String strF4 = ah.a.f(208387518234624L, strArr);
        int i17 = i16 / 1000;
        og.b0.a(strF, strF2, numValueOf, strF3, lValueOf2, strF4, Integer.valueOf(i17));
        if (this.f24093a.f24100a && !studio.scillarium.ottnavigator.a.f33453f) {
            boolean z10 = m1.f35931a;
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            m1.B(null, studio.scillarium.ottnavigator.b.a.a().getString(R.string.info_teleguide_loaded) + " " + i17 + "K", null);
        }
        if (i16 > 0) {
            this.f24093a.f24108i.add("OK");
        } else {
            this.f24093a.f24108i.add("EMPTY, no EPG data in your sources! Configure an EPG source from your IPTV provider!");
        }
        Long lValueOf3 = Long.valueOf(ag.h0.t(2));
        int i18 = 0;
        ah.s sVar = new ah.s(i18);
        e2Var.getClass();
        e2.e(lValueOf3, sVar);
        if (i16 > 0) {
            ah.k kVar = ah.k.f868a;
            ah.k.a();
        }
        if (i16 > 0) {
            new e(null).a(false);
        }
        if (i16 > 0) {
            LruCache<String, cc.j<Long, ng.h>> lruCache = p3.f33085v;
            p3.a.a();
        }
        if (i16 > 0) {
            ag.g0.d(new s3(3));
        }
        if (g3.O0.l(true)) {
            cc.n nVar5 = hh.a.f24020a;
            try {
                long jCurrentTimeMillis2 = (System.currentTimeMillis() + ag.g0.f586a) - ag.h0.r(1);
                File[] fileArrListFiles = hh.a.a().listFiles();
                if (fileArrListFiles != null) {
                    for (File file : fileArrListFiles) {
                        if (file.lastModified() < jCurrentTimeMillis2) {
                            file.length();
                            file.delete();
                            i18++;
                        }
                    }
                    i10 = i18;
                } else {
                    i10 = 0;
                }
                if (i10 > 0) {
                    cc.n nVar6 = ag.g0.f588c;
                }
            } catch (Exception unused) {
            }
        }
        return true;
    }
}
