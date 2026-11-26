package ah;

import android.app.Activity;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class r0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static b f995a = new b();

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public ng.e f996a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public ArrayList f997b;

        public a() {
            throw null;
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final HashMap f998a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final HashMap<String, a> f999b;

        public /* synthetic */ b() {
            this(new HashMap(), new HashMap());
        }

        public b(HashMap map, HashMap map2) {
            this.f998a = map;
            this.f999b = map2;
        }
    }

    public static ng.e a(ng.e eVar) {
        String str;
        a aVar;
        ArrayList arrayList;
        ng.e eVar2;
        return (f995a.f998a.isEmpty() || (str = (String) f995a.f998a.get(eVar)) == null || (aVar = f995a.f999b.get(str)) == null || (arrayList = aVar.f997b) == null || (eVar2 = (ng.e) dc.s.b0(arrayList)) == null) ? eVar : eVar2;
    }

    public static cc.j b(Activity activity, ng.e eVar, fg.c cVar) {
        int i10;
        Object next;
        if (eVar.f29052k && eVar.p() <= cVar.f22874g) {
            return new cc.j(cVar, eVar);
        }
        List listC = c(eVar);
        if (listC != null) {
            Iterator it = listC.iterator();
            while (true) {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
                if (((ng.e) next).f29052k && eVar.p() <= cVar.f22874g) {
                    break;
                }
            }
            ng.e eVar2 = (ng.e) next;
            if (eVar2 != null) {
                e(6, eVar2);
                return new cc.j(fg.c.b(cVar, eVar2.f29043a, null, 2), eVar2);
            }
        }
        if (!eVar.f29052k) {
            boolean z10 = vh.m1.f35931a;
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            i10 = R.string.error_archive_not_supported_this_channel;
        } else {
            if (eVar.p() <= cVar.f22874g) {
                return null;
            }
            boolean z11 = vh.m1.f35931a;
            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
            i10 = R.string.err_archive_is_shorter;
        }
        a3.c.e(i10, activity, null);
        return null;
    }

    public static List c(ng.e eVar) {
        a aVar;
        ArrayList arrayList;
        if (f995a.f998a.isEmpty()) {
            return null;
        }
        b bVar = f995a;
        HashMap<String, a> map = bVar.f999b;
        String str = (String) bVar.f998a.get(eVar);
        if (str == null || (aVar = map.get(str)) == null || (arrayList = aVar.f997b) == null || arrayList.size() < 2) {
            return null;
        }
        return arrayList;
    }

    public static void d() {
        if (kg.g3.S0.l(true)) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            if (studio.scillarium.ottnavigator.b.a.a().l()) {
                e2.f(e2.f761a, new q0(0));
                return;
            }
        }
        f995a = new b();
    }

    public static void e(int i10, ng.e eVar) {
        String str;
        a aVar;
        boolean z10 = (i10 & 2) == 0;
        boolean z11 = (i10 & 4) == 0;
        if (f995a.f998a.isEmpty() || (str = (String) f995a.f998a.get(eVar)) == null || (aVar = f995a.f999b.get(str)) == null) {
            return;
        }
        if (z11) {
            m1 m1VarQ = eVar.q();
            m1VarQ.getClass();
            m1VarQ.f907p = Boolean.TRUE;
            cc.r rVar = cc.r.f5602a;
            e2.f761a.getClass();
            v1 v1Var = e2.f769i;
            v1Var.getClass();
            cc.n nVar = ag.g0.f588c;
            v1Var.f1057f.a();
            ArrayList arrayList = aVar.f997b;
            ArrayList arrayList2 = new ArrayList();
            int size = arrayList.size();
            int i11 = 0;
            while (i11 < size) {
                Object obj = arrayList.get(i11);
                i11++;
                if (!kotlin.jvm.internal.l.a((ng.e) obj, eVar)) {
                    arrayList2.add(obj);
                }
            }
            int size2 = arrayList2.size();
            int i12 = 0;
            while (i12 < size2) {
                Object obj2 = arrayList2.get(i12);
                i12++;
                m1 m1VarQ2 = ((ng.e) obj2).q();
                if (m1VarQ2.f907p != null) {
                    m1VarQ2.f907p = null;
                    cc.r rVar2 = cc.r.f5602a;
                    e2.f761a.getClass();
                    v1 v1Var2 = e2.f769i;
                    v1Var2.getClass();
                    cc.n nVar2 = ag.g0.f588c;
                    v1Var2.f1057f.a();
                }
            }
        }
        ArrayList arrayList3 = new ArrayList(aVar.f997b);
        if (z10) {
            ng.e eVar2 = (ng.e) dc.s.b0(arrayList3);
            arrayList3.remove(eVar2);
            arrayList3.add(eVar2);
        }
        arrayList3.remove(eVar);
        arrayList3.add(0, eVar);
        aVar.f997b = arrayList3;
    }
}
