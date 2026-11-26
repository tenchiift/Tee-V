package com.applovin.impl;

import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import java.util.ArrayList;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class w0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected final com.applovin.impl.sdk.l f8788a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected final JSONObject f8789b;

    public enum a {
        NONE(0),
        IS_AL_GDPR(1000),
        IS_ELIGIBLE_FOR_TERMS_AND_PRIVACY_POLICY_ALERT(1001),
        HAS_TERMS_OF_SERVICE_URI(1002);


        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final int f8795a;

        a(int i10) {
            this.f8795a = i10;
        }

        public int b() {
            return this.f8795a;
        }
    }

    public enum b {
        ALERT,
        POST_ALERT,
        EVENT,
        REINIT,
        CMP_LOAD,
        CMP_SHOW,
        DECISION
    }

    public w0(JSONObject jSONObject, com.applovin.impl.sdk.l lVar) {
        this.f8788a = lVar;
        this.f8789b = jSONObject;
    }

    private static a a(String str) {
        if ("is_al_gdpr".equalsIgnoreCase(str)) {
            return a.IS_AL_GDPR;
        }
        if ("is_eligible_for_terms_and_privacy_policy_alert".equalsIgnoreCase(str)) {
            return a.IS_ELIGIBLE_FOR_TERMS_AND_PRIVACY_POLICY_ALERT;
        }
        return "has_terms_of_service_uri".equalsIgnoreCase(str) ? a.HAS_TERMS_OF_SERVICE_URI : a.NONE;
    }

    public static w0 a(JSONObject jSONObject, com.applovin.impl.sdk.l lVar) {
        b bVarC = c(JsonUtils.getString(jSONObject, "type", null));
        if (bVarC == b.ALERT) {
            return new x0(jSONObject, lVar);
        }
        return bVarC == b.EVENT ? new z0(jSONObject, lVar) : new w0(jSONObject, lVar);
    }

    private static b c(String str) {
        if ("alert".equalsIgnoreCase(str)) {
            return b.ALERT;
        }
        if ("post_alert".equalsIgnoreCase(str)) {
            return b.POST_ALERT;
        }
        if (fv.j.equalsIgnoreCase(str)) {
            return b.EVENT;
        }
        if ("cmp_load".equalsIgnoreCase(str)) {
            return b.CMP_LOAD;
        }
        if ("cmp_show".equalsIgnoreCase(str)) {
            return b.CMP_SHOW;
        }
        if ("decision".equalsIgnoreCase(str)) {
            return b.DECISION;
        }
        if ("reinit".equalsIgnoreCase(str)) {
            return b.REINIT;
        }
        throw new IllegalArgumentException(androidx.appcompat.widget.y.e("Invalid type provided: ", str));
    }

    public int a(Boolean bool) {
        int i10 = JsonUtils.getInt(this.f8789b, "destination_state_id", -1);
        if (i10 > 0) {
            return i10;
        }
        if (bool != null) {
            return bool.booleanValue() ? JsonUtils.getInt(this.f8789b, "destination_state_id_true", -1) : JsonUtils.getInt(this.f8789b, "destination_state_id_false", -1);
        }
        throw new IllegalStateException(androidx.appcompat.view.menu.r.f(i10, "Decision needed for state: "));
    }

    public a a() {
        return a(b());
    }

    public String b() {
        return JsonUtils.getString(this.f8789b, "decision_type", null);
    }

    public String b(String str) {
        JSONObject jSONObject = JsonUtils.getJSONObject(this.f8789b, str, (JSONObject) null);
        JSONArray jSONArrayG = androidx.appcompat.widget.y.g(jSONObject, "replacements");
        ArrayList arrayList = new ArrayList();
        for (int i10 = 0; i10 < jSONArrayG.length(); i10++) {
            String string = JsonUtils.getObjectAtIndex(jSONArrayG, i10, "").toString();
            if ("<APP_NAME>".equalsIgnoreCase(string)) {
                String str2 = (String) this.f8788a.B().M().get("app_name");
                if (StringUtils.isValidString(str2)) {
                    arrayList.add(str2);
                } else {
                    arrayList.add(com.applovin.impl.sdk.l.a("THIS_APP"));
                }
            } else {
                arrayList.add(string);
            }
        }
        return com.applovin.impl.sdk.l.a(JsonUtils.getString(jSONObject, "key", null), arrayList);
    }

    public int c() {
        return JsonUtils.getInt(this.f8789b, "id", -1);
    }

    public b d() {
        return c(e());
    }

    public String e() {
        return JsonUtils.getString(this.f8789b, "type", null);
    }

    public String toString() {
        return "ConsentFlowState{id=" + c() + ", type=" + d() + "}";
    }
}
