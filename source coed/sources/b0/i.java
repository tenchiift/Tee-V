package b0;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class i {
    public static o a(a0.h hVar, int i10, ArrayList<o> arrayList, o oVar) {
        int i11;
        int i12 = i10 == 0 ? hVar.f76p0 : hVar.f78q0;
        if (i12 != -1 && (oVar == null || i12 != oVar.f4386b)) {
            for (int i13 = 0; i13 < arrayList.size(); i13++) {
                o oVar2 = arrayList.get(i13);
                if (oVar2.f4386b == i12) {
                    if (oVar != null) {
                        oVar.c(i10, oVar2);
                        arrayList.remove(oVar);
                    }
                    oVar = oVar2;
                    break;
                }
            }
        } else if (i12 != -1) {
            return oVar;
        }
        if (oVar == null) {
            if (hVar instanceof a0.l) {
                a0.l lVar = (a0.l) hVar;
                int i14 = 0;
                while (true) {
                    if (i14 >= lVar.f127s0) {
                        i11 = -1;
                        break;
                    }
                    a0.h hVar2 = lVar.f126r0[i14];
                    if ((i10 == 0 && (i11 = hVar2.f76p0) != -1) || (i10 == 1 && (i11 = hVar2.f78q0) != -1)) {
                        break;
                    }
                    i14++;
                }
                if (i11 != -1) {
                    for (int i15 = 0; i15 < arrayList.size(); i15++) {
                        o oVar3 = arrayList.get(i15);
                        if (oVar3.f4386b == i11) {
                            oVar = oVar3;
                            break;
                        }
                    }
                }
            }
            if (oVar == null) {
                oVar = new o();
                oVar.f4385a = new ArrayList<>();
                oVar.f4388d = null;
                oVar.f4389e = -1;
                int i16 = o.f4384f;
                o.f4384f = i16 + 1;
                oVar.f4386b = i16;
                oVar.f4387c = i10;
            }
            arrayList.add(oVar);
        }
        int i17 = oVar.f4386b;
        ArrayList<a0.h> arrayList2 = oVar.f4385a;
        if (arrayList2.contains(hVar)) {
            return oVar;
        }
        arrayList2.add(hVar);
        if (hVar instanceof a0.k) {
            a0.k kVar = (a0.k) hVar;
            kVar.f123u0.c(kVar.f124v0 == 0 ? 1 : 0, oVar, arrayList);
        }
        if (i10 == 0) {
            hVar.f76p0 = i17;
            hVar.J.c(i10, oVar, arrayList);
            hVar.L.c(i10, oVar, arrayList);
        } else {
            hVar.f78q0 = i17;
            hVar.K.c(i10, oVar, arrayList);
            hVar.N.c(i10, oVar, arrayList);
            hVar.M.c(i10, oVar, arrayList);
        }
        hVar.Q.c(i10, oVar, arrayList);
        return oVar;
    }

    public static boolean b(a0.h.a aVar, a0.h.a aVar2, a0.h.a aVar3, a0.h.a aVar4) {
        a0.h.a aVar5 = a0.h.a.f90d;
        a0.h.a aVar6 = a0.h.a.f88b;
        a0.h.a aVar7 = a0.h.a.f87a;
        return (aVar3 == aVar7 || aVar3 == aVar6 || (aVar3 == aVar5 && aVar != aVar6)) || (aVar4 == aVar7 || aVar4 == aVar6 || (aVar4 == aVar5 && aVar2 != aVar6));
    }
}
