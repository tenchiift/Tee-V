package sf;

import androidx.appcompat.widget.i;
import ec.c;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.atomic.AtomicReference;
import org.json.JSONObject;
import tf.d;

/* JADX INFO: loaded from: classes.dex */
public final class a {
    public static void a(JSONObject jSONObject, String str, String str2) {
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("commands");
        if (jSONObjectOptJSONObject == null) {
            return;
        }
        long jOptLong = jSONObjectOptJSONObject.optLong("tagShutdownMs");
        long jOptLong2 = jSONObjectOptJSONObject.optLong("featureShutdownMs");
        Long lValueOf = Long.valueOf(jSONObjectOptJSONObject.optLong("globalShutdownMs"));
        Long lValueOf2 = Long.valueOf(jOptLong2);
        Long lValueOf3 = Long.valueOf(jOptLong);
        c cVar = new c();
        i.b(cVar, "system.shutdown.until.ts", lValueOf);
        i.b(cVar, "system." + str + ".shutdown.until.ts", lValueOf2);
        if (str2 != null) {
            i.b(cVar, "system." + str + '.' + str2 + ".shutdown.until.ts", lValueOf3);
        }
        c cVarK = cVar.k();
        d dVar = uf.a.f34782a;
        if (dVar == null) {
            throw new IllegalStateException("Tracer settings are not initialized.");
        }
        AtomicReference atomicReference = (AtomicReference) dVar.f34437b.getValue();
        loop0: while (true) {
            Map map = (Map) atomicReference.get();
            LinkedHashMap linkedHashMap = new LinkedHashMap(map);
            Object it = ((ec.d) cVarK.entrySet()).iterator();
            while (((c.d) it).hasNext()) {
                Map.Entry entry = (Map.Entry) ((c.b) it).next();
                String str3 = (String) entry.getKey();
                Object value = entry.getValue();
                if (value == null) {
                    linkedHashMap.remove(str3);
                } else {
                    linkedHashMap.put(str3, value);
                }
            }
            do {
                if (atomicReference.compareAndSet(map, linkedHashMap)) {
                    break loop0;
                }
            } while (atomicReference.get() == map);
        }
        d dVar2 = uf.a.f34782a;
        if (dVar2 == null) {
            throw new IllegalStateException("Tracer settings are not initialized.");
        }
        dVar2.b();
    }
}
