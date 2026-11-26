package fh;

import ah.r0;
import android.app.Activity;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import studio.scillarium.ottnavigator.R;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class i {
    public static ng.e a(Activity activity, ng.e eVar, List list) {
        og.m mVarA;
        Object next;
        int iW;
        Integer num;
        if (eVar == null) {
            return null;
        }
        if (!list.isEmpty() && (mVarA = og.a0.a(eVar)) != null) {
            HashMap map = new HashMap();
            ArrayList arrayList = new ArrayList();
            Iterator it = list.iterator();
            while (it.hasNext()) {
                og.m mVarA2 = og.a0.a((ng.e) it.next());
                if (mVarA2 != null) {
                    arrayList.add(mVarA2);
                }
            }
            int size = arrayList.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayList.get(i10);
                i10++;
                og.m mVar = (og.m) obj;
                og.a0.a aVar = mVar.f30064a;
                if (aVar == null) {
                    aVar = null;
                }
                Integer numValueOf = Integer.valueOf(aVar.f29886a);
                og.a0.a aVar2 = mVar.f30064a;
                if (aVar2 == null) {
                    aVar2 = null;
                }
                Integer num2 = (Integer) map.get(Integer.valueOf(aVar2.f29886a));
                map.put(numValueOf, Integer.valueOf((num2 != null ? num2.intValue() : 0) + 1));
            }
            og.a0.a aVar3 = mVarA.f30064a;
            if (aVar3 == null) {
                aVar3 = null;
            }
            Integer num3 = (Integer) map.get(Integer.valueOf(aVar3.f29886a));
            int iIntValue = num3 != null ? num3.intValue() : 0;
            int iW2 = mVarA.w();
            if (iW2 <= iIntValue) {
                r0.b bVar = r0.f995a;
                List listC = r0.c(eVar);
                if (listC != null) {
                    Iterator it2 = listC.iterator();
                    do {
                        if (!it2.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it2.next();
                        og.m mVarA3 = og.a0.a((ng.e) next);
                        if (mVarA3 == null) {
                            break;
                        }
                        iW = mVarA3.w();
                        og.a0.a aVar4 = mVarA3.f30064a;
                        if (aVar4 == null) {
                            aVar4 = null;
                        }
                        num = (Integer) map.get(Integer.valueOf(aVar4.f29886a));
                    } while (iW <= (num != null ? num.intValue() : 0));
                    ng.e eVar2 = (ng.e) next;
                    if (eVar2 != null) {
                        r0.e(6, eVar2);
                        return eVar2;
                    }
                }
                boolean z10 = m1.f35931a;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                m1.B(activity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_connections_reached) + " [" + iIntValue + "/" + iW2 + "]", null);
                return null;
            }
        }
        return eVar;
    }
}
