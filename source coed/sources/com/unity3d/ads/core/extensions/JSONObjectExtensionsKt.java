package com.unity3d.ads.core.extensions;

import java.util.LinkedHashMap;
import java.util.Map;
import org.json.JSONObject;
import wc.a;
import wc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class JSONObjectExtensionsKt {
    public static final Map<String, Object> toBuiltInMap(JSONObject jSONObject) {
        a aVar = new a(new l(jSONObject.keys()));
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (Object obj : aVar) {
            Object objOpt = jSONObject.opt((String) obj);
            if (objOpt == null || String.valueOf(objOpt).equals("undefined") || String.valueOf(objOpt).equals("null")) {
                objOpt = null;
            }
            linkedHashMap.put(obj, objOpt);
        }
        return linkedHashMap;
    }
}
