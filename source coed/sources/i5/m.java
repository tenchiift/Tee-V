package i5;

import c5.t0;
import com.huawei.openalliance.ad.constant.w;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class m {
    public static JSONObject a(t0 t0Var) throws JSONException {
        t0.f fVar = t0Var.f5244b;
        fVar.getClass();
        JSONObject jSONObject = new JSONObject();
        jSONObject.put(w.ck, t0Var.f5246d.f5274a);
        jSONObject.put("uri", fVar.f5267a.toString());
        jSONObject.put("mimeType", fVar.f5268b);
        return jSONObject;
    }
}
