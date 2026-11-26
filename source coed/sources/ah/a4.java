package ah;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final class a4 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List<cc.j<a, pc.a<bh.a>>> f643a = Arrays.asList(new cc.j(new a(0, 1070102, false), new l(1)), new cc.j(new a(1070202, 1070105, false), new m0(2)), new cc.j(new a(1070304, 1070401, false), new q0(2)), new cc.j(new a(1070401, 1070501, true), new a3(1)));

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f644a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f645b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final boolean f646c;

        public a(int i10, int i11, boolean z10) {
            this.f644a = i10;
            this.f645b = i11;
            this.f646c = z10;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final ArrayList a(boolean z10) {
        int iD = kg.f3.f26600a.d();
        List<cc.j<a, pc.a<bh.a>>> list = this.f643a;
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            a aVar = (a) ((cc.j) obj).f5588a;
            if (aVar.f645b > iD && aVar.f646c == z10) {
                arrayList.add(obj);
            }
        }
        List listR0 = dc.s.r0(arrayList, new k3(1));
        ArrayList arrayList2 = new ArrayList(dc.m.O(listR0));
        Iterator it = listR0.iterator();
        while (it.hasNext()) {
            arrayList2.add((bh.a) ((pc.a) ((cc.j) it.next()).f5589b).invoke());
        }
        return arrayList2;
    }

    public final void b() {
        int i10 = 0;
        ArrayList arrayListA = a(false);
        int size = arrayListA.size();
        while (i10 < size) {
            Object obj = arrayListA.get(i10);
            i10++;
            bh.a aVar = (bh.a) obj;
            cc.n nVar = ag.g0.f588c;
            try {
                aVar.a();
            } catch (Exception e10) {
                cc.n nVar2 = ag.g0.f588c;
                ag.g0.b(e10, null);
            }
            e2.f761a.getClass();
            e2.f764d.getClass();
            p2.k(true);
        }
        cg.z zVar = kg.f3.f26600a;
        if (zVar.d() < 1070501) {
            zVar.e(1070501L);
        }
    }
}
