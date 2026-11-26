package com.applovin.impl;

import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.mediation.MaxAdFormat;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class k8 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final w2 f7041a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final c4 f7042b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final List f7043c;

    public k8(JSONObject jSONObject, MaxAdFormat maxAdFormat, g3 g3Var, com.applovin.impl.sdk.l lVar) {
        JSONObject jSONObject2 = JsonUtils.getJSONObject(jSONObject, "bidder_placement", (JSONObject) null);
        if (jSONObject2 != null) {
            this.f7042b = new c4(jSONObject2, lVar);
        } else {
            this.f7042b = null;
        }
        this.f7041a = new w2(JsonUtils.getString(jSONObject, "name", ""), JsonUtils.getString(jSONObject, "display_name", ""), jSONObject2 != null, g3Var);
        JSONArray jSONArrayG = androidx.appcompat.widget.y.g(jSONObject, "placements");
        this.f7043c = new ArrayList(jSONArrayG.length());
        for (int i10 = 0; i10 < jSONArrayG.length(); i10++) {
            JSONObject jSONObject3 = JsonUtils.getJSONObject(jSONArrayG, i10, (JSONObject) null);
            if (jSONObject3 != null) {
                this.f7043c.add(new c4(jSONObject3, lVar));
            }
        }
    }

    public c4 a() {
        return this.f7042b;
    }

    public w2 b() {
        return this.f7041a;
    }

    public List c() {
        return this.f7043c;
    }

    public boolean d() {
        return this.f7042b != null;
    }
}
