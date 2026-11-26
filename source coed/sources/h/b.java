package h;

import android.content.Context;
import android.content.Intent;
import cc.j;
import dc.a0;
import dc.b0;
import dc.k;
import dc.m;
import dc.v;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class b extends a {
    @Override // h.a
    public final Intent a(Object obj) {
        return new Intent("androidx.activity.result.contract.action.REQUEST_PERMISSIONS").putExtra("androidx.activity.result.contract.extra.PERMISSIONS", (String[]) obj);
    }

    @Override // h.a
    public final a.C0234a b(Context context, Object obj) {
        String[] strArr = (String[]) obj;
        if (strArr.length == 0) {
            return new a.C0234a(v.f21756a);
        }
        for (String str : strArr) {
            if (j0.a.a(context, str) != 0) {
                return null;
            }
        }
        int iC = a0.c(strArr.length);
        if (iC < 16) {
            iC = 16;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
        for (String str2 : strArr) {
            linkedHashMap.put(str2, Boolean.TRUE);
        }
        return new a.C0234a(linkedHashMap);
    }

    @Override // h.a
    public final Object c(int i10, Intent intent) {
        if (i10 == -1 && intent != null) {
            String[] stringArrayExtra = intent.getStringArrayExtra("androidx.activity.result.contract.extra.PERMISSIONS");
            int[] intArrayExtra = intent.getIntArrayExtra("androidx.activity.result.contract.extra.PERMISSION_GRANT_RESULTS");
            if (intArrayExtra != null && stringArrayExtra != null) {
                ArrayList arrayList = new ArrayList(intArrayExtra.length);
                for (int i11 : intArrayExtra) {
                    arrayList.add(Boolean.valueOf(i11 == 0));
                }
                ArrayList arrayListV = k.v(stringArrayExtra);
                Iterator it = arrayListV.iterator();
                Iterator it2 = arrayList.iterator();
                ArrayList arrayList2 = new ArrayList(Math.min(m.O(arrayListV), m.O(arrayList)));
                while (it.hasNext() && it2.hasNext()) {
                    arrayList2.add(new j(it.next(), it2.next()));
                }
                return b0.n(arrayList2);
            }
        }
        return v.f21756a;
    }
}
