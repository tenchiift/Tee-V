package qg;

import bg.f;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;
import og.m;
import xc.l;

/* JADX INFO: loaded from: classes4.dex */
public final class e {
    public static String a(m mVar, String str, HashMap map, ng.e eVar, String str2) {
        String strP;
        Set setEntrySet;
        Object next;
        String str3;
        if (str != null) {
            return str;
        }
        pc.a<String> aVar = f.f4685g;
        if (aVar != null && (str3 = (String) aVar.invoke()) != null) {
            return str3;
        }
        if (map != null && (setEntrySet = map.entrySet()) != null) {
            Iterator it = setEntrySet.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!l.r((String) ((Map.Entry) next).getKey(), "User-Agent"));
            Map.Entry entry = (Map.Entry) next;
            if (entry != null) {
                return (String) entry.getValue();
            }
        }
        if (mVar != null && (strP = mVar.p(eVar)) != null) {
            return strP;
        }
        StringBuilder sb2 = new StringBuilder();
        sb2.append(f.e(f.f4679a, 2));
        if (str2 != null) {
            sb2.append(' ');
            sb2.append(str2);
        }
        return sb2.toString();
    }
}
