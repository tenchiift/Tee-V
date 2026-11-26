package vg;

import com.applovin.impl.sdk.utils.JsonUtils;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes4.dex */
public final class p0 {

    public static final class a implements e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final boolean f35701a;

        public a(boolean z10) {
            this.f35701a = z10;
        }

        @Override // vg.p0.e
        public final String a(g0 g0Var, jh.j jVar) {
            JSONObject jSONObjectOptJSONObject;
            String strOptString;
            String str = jVar.j;
            if (str == null) {
                return null;
            }
            String strF = g0Var.f(str, jVar);
            if (xc.n.J(strF) || xc.n.y(strF, "cmd\":\"\"", false) || (jSONObjectOptJSONObject = new JSONObject(strF).optJSONObject("js")) == null || (strOptString = jSONObjectOptJSONObject.optString("cmd")) == null) {
                return null;
            }
            if (xc.l.w(strOptString, "http", false)) {
                return strOptString;
            }
            if (this.f35701a || xc.n.y(strOptString, "://localhost", false) || !xc.n.y(strOptString, " http", false)) {
                return null;
            }
            return xc.n.c0(' ', strOptString, strOptString);
        }
    }

    public static final class b implements e {
        @Override // vg.p0.e
        public final String a(g0 g0Var, jh.j jVar) throws JSONException {
            q0 q0Var;
            JSONArray jSONArrayOptJSONArray;
            String str;
            if (jVar == null || (str = jVar.f25976m) == null || !xc.n.Z(str, '{')) {
                q0Var = null;
            } else {
                JSONObject jSONObject = new JSONObject(str);
                q0Var = new q0(jSONObject.optString("id"), ag.h0.E(jSONObject.optString("m")), ag.h0.E(jSONObject.optString("sn")), ag.h0.E(jSONObject.optString("ep")));
            }
            if (q0Var != null && (jSONArrayOptJSONArray = p0.a(g0Var.j(q0Var.f35703a, null, null)).optJSONArray("data")) != null) {
                int length = jSONArrayOptJSONArray.length();
                for (int i10 = 0; i10 < length; i10++) {
                    JSONObject jSONObject2 = jSONArrayOptJSONArray.getJSONObject(i10);
                    String strOptString = jSONObject2.optString("cmd");
                    if (strOptString != null && xc.n.y(strOptString, "://", false)) {
                        String strC0 = xc.n.c0(' ', strOptString, strOptString);
                        if (!xc.n.z(strOptString, '?')) {
                            String strF = g0Var.f("/media/file_" + jSONObject2.getInt("id") + ".mpg", jVar);
                            String strOptString2 = p0.a(xc.n.y(strF, "cmd\":\"", false) ? strF : null).optString("cmd");
                            if (strOptString2 != null && xc.l.w(xc.n.c0(' ', strOptString2, strOptString2), "http", false)) {
                                strC0 = xc.n.c0(' ', strOptString2, strOptString2);
                            }
                        }
                        jVar.j = strC0;
                        return strC0;
                    }
                }
            }
            return null;
        }
    }

    public static final class c implements e {
        @Override // vg.p0.e
        public final String a(g0 g0Var, jh.j jVar) {
            q0 q0Var;
            JSONObject jSONObjectOptJSONObject;
            String strOptString;
            String str;
            if (jVar == null || (str = jVar.f25976m) == null || !xc.n.Z(str, '{')) {
                q0Var = null;
            } else {
                JSONObject jSONObject = new JSONObject(str);
                q0Var = new q0(jSONObject.optString("id"), ag.h0.E(jSONObject.optString("m")), ag.h0.E(jSONObject.optString("sn")), ag.h0.E(jSONObject.optString("ep")));
            }
            if (q0Var != null) {
                String strF = g0Var.f("/media/" + q0Var.f35703a + ".mpg", jVar);
                if (!xc.n.J(strF) && !xc.n.y(strF, "cmd\":\"\"", false) && (jSONObjectOptJSONObject = new JSONObject(strF).optJSONObject("js")) != null && (strOptString = jSONObjectOptJSONObject.optString("cmd")) != null && xc.l.w(strOptString, "http", false)) {
                    return strOptString;
                }
            }
            return null;
        }
    }

    public static final class d implements e {
        @Override // vg.p0.e
        public final String a(g0 g0Var, jh.j jVar) throws JSONException {
            q0 q0Var;
            String str;
            String str2;
            String str3;
            JSONArray jSONArrayOptJSONArray;
            JSONObject jSONObjectOptJSONObject;
            String strOptString;
            String str4;
            if (jVar == null || (str4 = jVar.f25976m) == null || !xc.n.Z(str4, '{')) {
                q0Var = null;
            } else {
                JSONObject jSONObject = new JSONObject(str4);
                q0Var = new q0(jSONObject.optString("id"), ag.h0.E(jSONObject.optString("m")), ag.h0.E(jSONObject.optString("sn")), ag.h0.E(jSONObject.optString("ep")));
            }
            if (q0Var != null && (str = q0Var.f35704b) != null && (str2 = q0Var.f35706d) != null && (str3 = q0Var.f35705c) != null && (jSONArrayOptJSONArray = p0.a(g0Var.j(str, str3, str2)).optJSONArray("data")) != null && jSONArrayOptJSONArray.length() >= 1) {
                String strF = g0Var.f("/media/file_" + jSONArrayOptJSONArray.optJSONObject(0).getString("id") + ".mpg", jVar);
                if (!xc.n.J(strF) && !xc.n.y(strF, "cmd\":\"\"", false) && (jSONObjectOptJSONObject = new JSONObject(strF).optJSONObject("js")) != null && (strOptString = jSONObjectOptJSONObject.optString("cmd")) != null) {
                    if (xc.l.w(strOptString, "http", false)) {
                        return strOptString;
                    }
                    if (xc.n.z(strOptString, ' ') && xc.l.w(xc.n.c0(' ', strOptString, strOptString), "http", false) && xc.n.z(strOptString, '?')) {
                        return xc.n.c0(' ', strOptString, strOptString);
                    }
                }
            }
            return null;
        }
    }

    public interface e {
        String a(g0 g0Var, jh.j jVar);
    }

    public static JSONObject a(String str) {
        String strE = ag.h0.E(str);
        if (strE == null) {
            strE = JsonUtils.EMPTY_JSON;
        }
        Object objOpt = new JSONObject(strE).opt("js");
        if (objOpt == null) {
            return new JSONObject();
        }
        if (objOpt instanceof JSONObject) {
            return (JSONObject) objOpt;
        }
        cc.n nVar = ag.g0.f588c;
        return new JSONObject();
    }
}
