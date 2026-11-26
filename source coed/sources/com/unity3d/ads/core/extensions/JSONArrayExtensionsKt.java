package com.unity3d.ads.core.extensions;

import dc.m;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import uc.e;
import uc.f;
import uc.j;

/* JADX INFO: loaded from: classes3.dex */
public final class JSONArrayExtensionsKt {
    public static final Map<String, List<String>> getHeadersMap(JSONArray jSONArray) {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        int length = jSONArray.length();
        for (int i10 = 0; i10 < length; i10++) {
            JSONArray jSONArray2 = (JSONArray) jSONArray.get(i10);
            List arrayList = (List) linkedHashMap.get(jSONArray2.getString(0));
            if (arrayList == null) {
                arrayList = new ArrayList();
            }
            arrayList.add(jSONArray2.getString(1));
            linkedHashMap.put(jSONArray2.getString(0), arrayList);
        }
        return linkedHashMap;
    }

    public static final Object[] toTypedArray(JSONArray jSONArray) {
        f fVarW = j.w(0, jSONArray.length());
        ArrayList arrayList = new ArrayList(m.O(fVarW));
        Iterator it = fVarW.iterator();
        while (((e) it).f34761c) {
            arrayList.add(jSONArray.get(((e) it).nextInt()));
        }
        return arrayList.toArray(new Object[0]);
    }
}
