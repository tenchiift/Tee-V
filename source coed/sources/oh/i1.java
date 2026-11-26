package oh;

import ah.c5;
import android.app.Activity;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class i1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Activity f30356a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ng.e f30357b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final hh.v f30358c;

    public static final class a implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ hh.v.b f30360b;

        public a(hh.v.b bVar) {
            this.f30360b = bVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                i1 i1Var = i1.this;
                ag.g0.d(new jh.w(i1Var, this.f30360b, new sh.x(i1Var.f30356a), 3));
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public i1(Activity activity, ng.e eVar) {
        this.f30356a = activity;
        this.f30357b = eVar;
        this.f30358c = new hh.v(eVar);
        ag.g0.d(new c5(this, 6));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void a(ArrayList arrayList, hh.v.b bVar, String str) {
        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_attr_epg), new dh.g(this, 7), 4);
        sh.h.h(hVar, this.f30357b.f29045c, null, 2);
        i1 i1Var = this;
        hh.v.b bVar3 = bVar;
        sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_channel_manager_filters), "A..Z", null, false, false, new gg.a(27), null, null, null, null, null, false, null, null, false, new kg.b0(this, arrayList, bVar, 4, false), 65500);
        hVar.i(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_codec_exo_max));
        List listS0 = dc.s.s0(dc.s.r0(arrayList, new t(1)), 20);
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : listS0) {
            hh.v.a aVar = (hh.v.a) obj;
            if (aVar.a() >= 0.3d) {
                if (str != null) {
                    Iterable iterable = (Iterable) aVar.f24132b;
                    if (!(iterable instanceof Collection) || !((Collection) iterable).isEmpty()) {
                        Iterator it = iterable.iterator();
                        while (it.hasNext()) {
                            if (xc.l.w((String) it.next(), str, false)) {
                            }
                        }
                    }
                }
                arrayList2.add(obj);
                break;
            }
        }
        int i10 = 0;
        for (int size = arrayList2.size(); i10 < size; size = size) {
            hh.v.a aVar2 = (hh.v.a) arrayList2.get(i10);
            sh.h.d(hVar, androidx.appcompat.widget.z.e(a4.b.l(aVar2.a() * ((double) 100)), "%  ", dc.s.h0((Iterable) aVar2.f24132b, null, null, null, null, 63)), aVar2.f24133c, null, false, false, null, null, null, null, null, null, false, null, null, false, new lh.u(i1Var, bVar3, aVar2, 3), 65532);
            i10++;
        }
        int i11 = 0;
        studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
        hVar.i(studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_by_unsorted));
        ArrayList arrayList3 = new ArrayList();
        int size2 = arrayList.size();
        int i12 = 0;
        while (i12 < size2) {
            Object obj2 = arrayList.get(i12);
            i12++;
            hh.v.a aVar3 = (hh.v.a) obj2;
            for (String str2 : (Iterable) aVar3.f24132b) {
                if (str == null || xc.l.w(str2, str, false)) {
                    arrayList3.add(new cc.j(str2, aVar3));
                }
            }
        }
        for (cc.j jVar : dc.s.r0(arrayList3, new gh.m(2))) {
            String str3 = (String) jVar.f5588a;
            hh.v.a aVar4 = (hh.v.a) jVar.f5589b;
            String str4 = aVar4.f24133c;
            d1 d1Var = new d1(i1Var, bVar3, aVar4, i11);
            sh.h hVar2 = hVar;
            sh.h.d(hVar2, str3, str4, null, false, false, null, null, null, null, null, null, false, null, null, false, d1Var, 65532);
            bVar3 = bVar;
            hVar = hVar2;
            i11 = 0;
            i1Var = this;
        }
        hVar.g(i1Var.f30356a);
    }

    public final void b() {
        Collection<hh.v.b> collection;
        og.a0 a0Var = og.a0.f29882a;
        og.m mVarA = og.a0.a(this.f30358c.f24130a);
        if (mVarA == null) {
            collection = dc.u.f21755a;
        } else {
            hh.o oVar = new hh.o(false);
            og.a0.a aVar = mVarA.f30064a;
            if (aVar == null) {
                aVar = null;
            }
            ArrayList arrayListB = hh.z.a.b(oVar, aVar);
            ArrayList arrayList = new ArrayList();
            int size = arrayListB.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayListB.get(i10);
                i10++;
                hh.z zVar = (hh.z) obj;
                if (zVar.f24149a != 3) {
                    List<Integer> list = zVar.f24151c;
                    if (!(list == null || list.isEmpty()) && zVar.f24150b != null) {
                        arrayList.add(obj);
                    }
                }
            }
            LinkedHashSet linkedHashSet = new LinkedHashSet();
            ArrayList arrayList2 = new ArrayList(dc.m.O(arrayList));
            int size2 = arrayList.size();
            int i11 = 0;
            int i12 = 0;
            while (i12 < size2) {
                Object obj2 = arrayList.get(i12);
                i12++;
                int i13 = i11 + 1;
                if (i11 < 0) {
                    dc.l.N();
                    throw null;
                }
                hh.z zVar2 = (hh.z) obj2;
                int i14 = zVar2.f24149a;
                String str = zVar2.f24150b;
                arrayList2.add(i14 == 2 ? new hh.v.b(androidx.appcompat.view.menu.r.f(i13, "Provider "), str) : new hh.v.b(androidx.appcompat.widget.y.e("Provider ", str != null ? xc.n.d0(str, "://") : null), str));
                i11 = i13;
            }
            linkedHashSet.addAll(arrayList2);
            List<hh.z> listA = hh.z.a.a(arrayList, oVar, false);
            ArrayList arrayList3 = new ArrayList(dc.m.O(listA));
            for (hh.z zVar3 : listA) {
                String str2 = zVar3.f24150b;
                arrayList3.add(new hh.v.b(androidx.appcompat.widget.y.e("Global ", str2 != null ? xc.n.d0(str2, "://") : null), zVar3.f24150b));
            }
            linkedHashSet.addAll(arrayList3);
            collection = linkedHashSet;
        }
        boolean zIsEmpty = collection.isEmpty();
        Activity activity = this.f30356a;
        if (zIsEmpty) {
            boolean z10 = vh.m1.f35931a;
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            a3.c.e(R.string.error_search_nothing_found, activity, null);
            return;
        }
        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_attr_epg), (pc.a) null, 6);
        sh.h.h(hVar, this.f30357b.f29045c, null, 2);
        for (hh.v.b bVar3 : collection) {
            sh.h.d(hVar, bVar3.f24135a, null, null, false, false, null, null, null, null, null, null, false, null, null, false, new ag.a(5, this, bVar3), 65534);
        }
        hVar.g(activity);
    }
}
