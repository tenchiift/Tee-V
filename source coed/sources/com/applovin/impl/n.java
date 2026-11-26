package com.applovin.impl;

import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.mediation.MaxAdFormat;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class n implements Comparable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final String f7632a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final String f7633b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final MaxAdFormat f7634c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final o f7635d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final List f7636e;

    public n(JSONObject jSONObject, Map map, com.applovin.impl.sdk.l lVar) {
        this.f7632a = JsonUtils.getString(jSONObject, "name", "");
        this.f7633b = JsonUtils.getString(jSONObject, "display_name", "");
        this.f7634c = MaxAdFormat.formatFromString(JsonUtils.getString(jSONObject, "format", null));
        JSONArray jSONArrayG = androidx.appcompat.widget.y.g(jSONObject, "waterfalls");
        this.f7636e = new ArrayList(jSONArrayG.length());
        for (int i10 = 0; i10 < jSONArrayG.length(); i10++) {
            JSONObject jSONObject2 = JsonUtils.getJSONObject(jSONArrayG, i10, (JSONObject) null);
            if (jSONObject2 != null) {
                this.f7636e.add(new o(jSONObject2, map, this.f7634c, lVar));
            }
        }
        this.f7635d = this.f7636e.isEmpty() ? null : (o) this.f7636e.get(0);
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(n nVar) {
        return this.f7633b.compareToIgnoreCase(nVar.f7633b);
    }

    public MaxAdFormat a() {
        return this.f7634c;
    }

    public String b() {
        MaxAdFormat maxAdFormat = this.f7634c;
        return maxAdFormat != null ? maxAdFormat.getLabel() : "Unknown";
    }

    public String c() {
        return this.f7632a;
    }

    public String d() {
        return this.f7633b;
    }

    public String e() {
        return "\n---------- " + this.f7633b + " ----------\nIdentifier - " + this.f7632a + "\nFormat     - " + b();
    }

    public o f() {
        return this.f7635d;
    }

    public List g() {
        return this.f7636e;
    }
}
