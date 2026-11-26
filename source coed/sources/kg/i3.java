package kg;

import android.app.Activity;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import studio.scillarium.ottnavigator.MainActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.LauncherButtons;

/* JADX INFO: loaded from: classes4.dex */
public final class i3 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Activity f26811a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final pc.a<cc.r> f26812b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final List<cc.j<String, String>> f26813c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final LinkedHashMap f26814d;

    public static final class a<T> implements Comparator {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            String lowerCase = (String) ((cc.j) t10).f5588a;
            if (lowerCase.length() != 0) {
                lowerCase = lowerCase.toLowerCase(Locale.getDefault());
            }
            String lowerCase2 = (String) ((cc.j) t11).f5588a;
            if (lowerCase2.length() != 0) {
                lowerCase2 = lowerCase2.toLowerCase(Locale.getDefault());
            }
            return com.google.android.gms.common.api.internal.n.b(lowerCase, lowerCase2);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public i3(Activity activity, pc.a<cc.r> aVar) {
        this.f26811a = activity;
        this.f26812b = aVar;
        LauncherButtons.f33641f.getClass();
        ArrayList arrayListB = LauncherButtons.a.b();
        ArrayList arrayList = new ArrayList();
        int size = arrayListB.size();
        int i10 = 0;
        int i11 = 0;
        while (i11 < size) {
            Object obj = arrayListB.get(i11);
            i11++;
            if (((Boolean) ((LauncherButtons.i) obj).f33659g.invoke(null)).booleanValue()) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = new ArrayList(dc.m.O(arrayList));
        int size2 = arrayList.size();
        int i12 = 0;
        while (i12 < size2) {
            Object obj2 = arrayList.get(i12);
            i12++;
            LauncherButtons.i iVar = (LauncherButtons.i) obj2;
            arrayList2.add(new cc.j(iVar.f33655c.invoke(), iVar.f33653a));
        }
        ArrayList arrayList3 = new ArrayList();
        int size3 = arrayList2.size();
        while (i10 < size3) {
            Object obj3 = arrayList2.get(i10);
            i10++;
            if (ag.h0.E((String) ((cc.j) obj3).f5588a) != null) {
                arrayList3.add(obj3);
            }
        }
        this.f26813c = dc.s.r0(arrayList3, new a());
        this.f26814d = new LinkedHashMap();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void a() {
        Integer num;
        i3 i3Var = this;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        sh.h hVar = new sh.h(a9.b.c(studio.scillarium.ottnavigator.b.a.a().getString(R.string.launcher_button), ": ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_sort_order)), i3Var.f26812b, 4);
        for (cc.j<String, String> jVar : i3Var.f26813c) {
            String str = (String) jVar.f5588a;
            String str2 = (String) jVar.f5589b;
            LauncherButtons.t tVar = (LauncherButtons.t) i3Var.f26814d.get(str2);
            String string = null;
            String string2 = (tVar == null || (num = tVar.f33663c) == null) ? null : num.toString();
            Boolean bool = tVar != null ? tVar.f33662b : null;
            if (bool != null) {
                if (bool.equals(Boolean.TRUE)) {
                    studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_center_center);
                } else {
                    if (!bool.equals(Boolean.FALSE)) {
                        throw new cc.h();
                    }
                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_center_bottom);
                }
            }
            sh.h hVar2 = hVar;
            sh.h.d(hVar2, str, ag.h0.E(dc.s.h0(dc.k.v(new String[]{string2, string}), "\n", null, null, null, 62)), null, false, false, null, null, null, null, null, null, false, null, null, false, new jg.y(i3Var, str, tVar, str2, 1), 65532);
            i3Var = this;
            hVar = hVar2;
        }
        hVar.g(i3Var.f26811a);
    }

    public final void b(LauncherButtons.t tVar) {
        studio.scillarium.ottnavigator.c cVarP;
        String str = tVar.f33661a;
        LinkedHashMap linkedHashMap = this.f26814d;
        linkedHashMap.put(str, tVar);
        String strH0 = dc.s.h0(linkedHashMap.values(), ",", null, null, new x1(27), 30);
        cc.n nVar = ag.g0.f588c;
        f3.Q.e(strH0);
        Activity activity = this.f26811a;
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity == null || (cVarP = mainActivity.p()) == null) {
            return;
        }
        studio.scillarium.ottnavigator.c.k0(cVarP, false, false, 3);
    }
}
