package ah;

import android.app.Activity;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import studio.scillarium.ottnavigator.ui.BaseTopLevelActivity;

/* JADX INFO: loaded from: classes4.dex */
public final class d1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final CopyOnWriteArrayList<a> f732a = new CopyOnWriteArrayList<>();

    public interface a {
        void a();

        void b(Activity activity);

        void c();

        void d();

        void e();

        void f();

        void g();

        void h();

        void i();

        void j();

        void k(ng.h hVar);

        void l(String str, String str2);

        void m();

        void n(BaseTopLevelActivity baseTopLevelActivity);

        void o();

        void p();
    }

    public static void a(a aVar) {
        f732a.add(aVar);
    }

    public static void b(pc.l lVar) {
        Iterator<a> it = f732a.iterator();
        while (it.hasNext()) {
            e2.f(e2.f761a, new b1(0, lVar, it.next()));
        }
    }

    public static void c(ng.e eVar, ng.h hVar, Long l10) {
        if (hVar != null) {
            e2.f(e2.f761a, new x0(0, hVar, l10));
            k5.d(null, hVar.A(), null, Integer.valueOf((int) (l10.longValue() / 1000)), 5);
        }
        if (hVar != null) {
            Iterator<a> it = f732a.iterator();
            while (it.hasNext()) {
                e2.f(e2.f761a, new y0(it.next(), eVar, hVar, l10));
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:12:0x003a  */
    /* JADX WARN: Code duplicated, block: B:26:0x0049 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:28:0x0034 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:9:0x0027  */
    public static void d(ng.e eVar, ng.c cVar, ng.h hVar) {
        ArrayList arrayList;
        e2.f761a.getClass();
        i0 i0Var = e2.f765e;
        if (!kotlin.jvm.internal.l.a(dc.s.c0(i0Var.f825c), eVar.f29043a)) {
            if (eVar.r()) {
                kg.g3.f26686i.getClass();
                if (kg.g3.a.k()) {
                    List<String> list = i0Var.f825c;
                    arrayList = new ArrayList();
                    for (Object obj : list) {
                        if (!kotlin.jvm.internal.l.a((String) obj, eVar.f29043a)) {
                            arrayList.add(obj);
                        }
                    }
                    ArrayList arrayList2 = new ArrayList(dc.s.s0(arrayList, 20));
                    arrayList2.add(0, eVar.f29043a);
                    i0Var.f825c = arrayList2;
                    e2.f761a.getClass();
                    p2 p2Var = e2.f764d;
                    String strH0 = dc.s.h0(arrayList2, ",", null, null, null, 62);
                    p2Var.getClass();
                    cg.k.l("119", strH0);
                }
            } else {
                List<String> list2 = i0Var.f825c;
                arrayList = new ArrayList();
                while (r1.hasNext()) {
                    if (!kotlin.jvm.internal.l.a((String) obj, eVar.f29043a)) {
                        arrayList.add(obj);
                    }
                }
                ArrayList arrayList3 = new ArrayList(dc.s.s0(arrayList, 20));
                arrayList3.add(0, eVar.f29043a);
                i0Var.f825c = arrayList3;
                e2.f761a.getClass();
                p2 p2Var2 = e2.f764d;
                String strH1 = dc.s.h0(arrayList3, ",", null, null, null, 62);
                p2Var2.getClass();
                cg.k.l("119", strH1);
            }
        }
        if (hVar == null) {
            k5.c(new cc.j(eVar, cVar), null, null, 6);
        } else {
            k5.c(null, new cc.o(eVar, cVar, hVar.A()), null, 5);
        }
        Iterator<a> it = f732a.iterator();
        while (it.hasNext()) {
            e2.f(e2.f761a, new z0(it.next(), eVar, hVar));
        }
    }

    public static void e(int i10, ng.c cVar, ng.e eVar) {
        if ((i10 & 2) != 0) {
            cVar = eVar.f29048f;
        }
        d(eVar, cVar, null);
    }

    public static void f(ng.e eVar) {
        Iterator<a> it = f732a.iterator();
        while (it.hasNext()) {
            e2.f(e2.f761a, new a1(it.next(), eVar));
        }
    }
}
