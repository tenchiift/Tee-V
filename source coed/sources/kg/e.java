package kg;

import android.app.Activity;
import android.os.Build;
import android.view.Display;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class e extends z0 {

    public final class a implements Comparator {
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            Display.Mode modeE = androidx.appcompat.view.menu.r.e(t10);
            Integer numValueOf = Integer.valueOf(modeE.getPhysicalWidth() * modeE.getPhysicalHeight());
            Display.Mode modeE2 = androidx.appcompat.view.menu.r.e(t11);
            return com.google.android.gms.common.api.internal.n.b(numValueOf, Integer.valueOf(modeE2.getPhysicalWidth() * modeE2.getPhysicalHeight()));
        }
    }

    public final class b implements Comparator {
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            Display.Mode modeE = androidx.appcompat.view.menu.r.e(t10);
            Float fValueOf = Float.valueOf(modeE.getRefreshRate() + (modeE.getPhysicalHeight() * 100));
            Display.Mode modeE2 = androidx.appcompat.view.menu.r.e(t11);
            return com.google.android.gms.common.api.internal.n.b(fValueOf, Float.valueOf(modeE2.getRefreshRate() + (modeE2.getPhysicalHeight() * 100)));
        }
    }

    public static cc.r b(k kVar) {
        List<Integer> list = nh.e.f29112a;
        Activity activity = kVar.f26826a;
        Activity activity2 = kVar.f26826a;
        List listB = nh.e.b(activity);
        if (listB.size() < 2) {
            boolean z10 = vh.m1.f35931a;
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            a3.c.e(R.string.not_supported_by_device, activity2, null);
            pc.a<cc.r> aVar = kVar.j;
            if (aVar != null) {
                aVar.invoke();
            }
        } else {
            List<Display.Mode> list2 = listB;
            ArrayList arrayList = new ArrayList(dc.m.O(list2));
            for (Display.Mode mode : list2) {
                arrayList.add(mode.getPhysicalWidth() + "x" + mode.getPhysicalHeight() + "x" + mode.getRefreshRate());
            }
            List listQ0 = dc.s.q0(arrayList);
            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
            studio.scillarium.ottnavigator.b.a.a().getString(R.string.blacklist_afr_modes);
            int i10 = 1;
            lh.t tVar = new lh.t(activity2, listQ0, new ah.p1(kVar, 3), new cg.i(i10));
            String strC = f3.f26613g0.c();
            tVar.b(strC != null ? xc.n.W(strC, new char[]{','}, 6) : dc.u.f21755a, new fh.b0(i10));
        }
        return cc.r.f5602a;
    }

    public static List c(k kVar) {
        if (Build.VERSION.SDK_INT < 23) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            return Collections.singletonList(studio.scillarium.ottnavigator.b.a.a().getString(R.string.not_supported_by_device));
        }
        List<Integer> list = nh.e.f29112a;
        List listB = nh.e.b(kVar.f26826a);
        final kg.b bVar2 = new kg.b();
        List listR0 = dc.s.r0(listB, new Comparator() { // from class: kg.c
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return ((Number) bVar2.invoke(obj, obj2)).intValue();
            }
        });
        studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
        ArrayList arrayListJ = dc.l.J(studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_premium_toggles_try_afr_toast));
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (Object obj : listR0) {
            Display.Mode mode = (Display.Mode) obj;
            String str = mode.getPhysicalWidth() + "×" + mode.getPhysicalHeight();
            Object arrayList = linkedHashMap.get(str);
            if (arrayList == null) {
                arrayList = new ArrayList();
                linkedHashMap.put(str, arrayList);
            }
            ((List) arrayList).add(obj);
        }
        for (Map.Entry entry : linkedHashMap.entrySet()) {
            String str2 = (String) entry.getKey();
            List list2 = (List) entry.getValue();
            if (list2.size() > 1) {
                arrayListJ.add(str2 + ": " + dc.s.h0(list2, ", ", null, null, new d(), 30) + "\n");
            } else {
                arrayListJ.add(str2 + ", " + ((Display.Mode) dc.s.b0(list2)).getRefreshRate() + " fps\n");
            }
        }
        return arrayListJ;
    }

    public static Map d(k kVar) {
        cc.j jVar;
        List<Integer> list = nh.e.f29112a;
        List listB = nh.e.b(kVar.f26826a);
        HashSet hashSet = new HashSet();
        ArrayList arrayList = new ArrayList();
        for (Object obj : listB) {
            Display.Mode mode = (Display.Mode) obj;
            if (hashSet.add(Integer.valueOf(mode.getPhysicalHeight() * mode.getPhysicalWidth()))) {
                arrayList.add(obj);
            }
        }
        List listP0 = dc.s.p0(dc.s.r0(arrayList, new a()));
        if (listP0.size() == 1) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            return Collections.singletonMap("", studio.scillarium.ottnavigator.b.a.a().getString(R.string.not_supported_by_device));
        }
        ArrayList arrayListL0 = dc.s.l0(listP0, Collections.singletonList(null));
        int iC = dc.a0.c(dc.m.O(arrayListL0));
        if (iC < 16) {
            iC = 16;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
        int size = arrayListL0.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj2 = arrayListL0.get(i10);
            i10++;
            Display.Mode mode2 = (Display.Mode) obj2;
            if (mode2 == null) {
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                jVar = new cc.j("", studio.scillarium.ottnavigator.b.a.a().getString(R.string.no));
            } else {
                jVar = new cc.j(mode2.getPhysicalWidth() + "×" + mode2.getPhysicalHeight(), mode2.getPhysicalWidth() + "×" + mode2.getPhysicalHeight());
            }
            linkedHashMap.put(jVar.f5588a, jVar.f5589b);
        }
        return linkedHashMap;
    }

    public static Map e(k kVar) {
        cc.j jVar;
        ArrayList arrayList = new ArrayList();
        arrayList.add(null);
        List<Integer> list = nh.e.f29112a;
        arrayList.addAll(dc.s.p0(dc.s.r0(nh.e.b(kVar.f26826a), new b())));
        if (arrayList.size() == 2) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            return Collections.singletonMap("", studio.scillarium.ottnavigator.b.a.a().getString(R.string.not_supported_by_device));
        }
        int iC = dc.a0.c(dc.m.O(arrayList));
        if (iC < 16) {
            iC = 16;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            Display.Mode mode = (Display.Mode) obj;
            if (mode == null) {
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                jVar = new cc.j("", studio.scillarium.ottnavigator.b.a.a().getString(R.string.no));
            } else {
                jVar = new cc.j(mode.getPhysicalWidth() + "×" + mode.getPhysicalHeight() + "×" + mode.getRefreshRate(), mode.getPhysicalWidth() + "×" + mode.getPhysicalHeight() + "×" + mode.getRefreshRate());
            }
            linkedHashMap.put(jVar.f5588a, jVar.f5589b);
        }
        return linkedHashMap;
    }
}
