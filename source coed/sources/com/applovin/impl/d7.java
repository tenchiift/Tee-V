package com.applovin.impl;

import com.applovin.impl.sdk.utils.JsonUtils;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class d7 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final a f6470a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Integer f6471b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final String f6472c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final String f6473d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Boolean f6474e;

    public enum a {
        TCF_VENDOR,
        ATP_NETWORK,
        OTHER;

        /* JADX INFO: Access modifiers changed from: private */
        public static a b(int i10) {
            if (i10 != 0) {
                return i10 != 1 ? OTHER : ATP_NETWORK;
            }
            return TCF_VENDOR;
        }
    }

    public d7(JSONObject jSONObject, String str) {
        this.f6473d = str;
        this.f6470a = a.b(JsonUtils.getInt(jSONObject, "type", a.OTHER.ordinal()));
        this.f6471b = JsonUtils.getInteger(jSONObject, "id", null);
        this.f6472c = JsonUtils.getString(jSONObject, "name", null);
    }

    public Boolean a() {
        return this.f6474e;
    }

    public void a(Boolean bool) {
        this.f6474e = bool;
    }

    public String b() {
        return this.f6473d;
    }

    public String c() {
        return this.f6472c;
    }

    public Integer d() {
        return this.f6471b;
    }

    public String e() {
        Boolean bool = this.f6474e;
        return androidx.appcompat.app.q.c(new StringBuilder("\n"), this.f6473d, " - ", bool != null ? String.valueOf(bool) : q0.b().a(com.applovin.impl.sdk.l.p()));
    }

    public a f() {
        return this.f6470a;
    }
}
