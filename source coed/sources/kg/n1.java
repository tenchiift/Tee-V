package kg;

import java.util.ArrayList;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class n1 {
    public static final void a(k kVar) {
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        int i10 = 4;
        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.user_vod_sources), new dh.h(kVar, i10), i10);
        List<String> listS = g3.s(g3.f26725o4, ';');
        ArrayList arrayList = new ArrayList(dc.m.O(listS));
        for (String str : listS) {
            String strE0 = xc.n.e0(',', str, str);
            String strE = ag.h0.E(xc.n.j0(',', str, ""));
            if (strE == null && (strE = vh.y0.f36030a.f(strE0)) == null) {
                strE = strE0;
            }
            c3 c3Var = new c3();
            c3Var.f26530a = strE;
            c3Var.f26531b = strE0;
            arrayList.add(c3Var);
        }
        ArrayList arrayList2 = new ArrayList(arrayList);
        int size = arrayList2.size();
        int i11 = 0;
        int i12 = 0;
        while (true) {
            int i13 = 1;
            if (i12 >= size) {
                ArrayList arrayList3 = arrayList2;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.append_user_source), null, null, false, !arrayList3.isEmpty(), new gg.a(96), null, null, null, null, null, false, null, null, false, new k1(0, kVar, arrayList3), 65486);
                hVar.g(kVar.f26826a);
                return;
            }
            Object obj = arrayList2.get(i12);
            int i14 = i12 + 1;
            int i15 = i11 + 1;
            if (i11 < 0) {
                dc.l.N();
                throw null;
            }
            c3 c3Var2 = (c3) obj;
            String str2 = c3Var2.f26530a;
            int i16 = size;
            String str3 = c3Var2.f26531b;
            boolean z10 = vh.m1.f35931a;
            sh.h.d(hVar, str2, str3, null, false, false, new gg.a(vh.m1.s(i11)), null, null, null, null, null, false, null, null, false, new ag.i(kVar, c3Var2, arrayList2, i13), 65500);
            i12 = i14;
            i11 = i15;
            size = i16;
            arrayList2 = arrayList2;
        }
    }
}
