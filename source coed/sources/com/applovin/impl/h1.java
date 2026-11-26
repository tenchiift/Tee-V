package com.applovin.impl;

import com.applovin.impl.sdk.utils.JsonUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.LocalChannelInfo;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class h1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final JSONObject f6791a;

    public h1(JSONObject jSONObject) {
        this.f6791a = jSONObject;
    }

    public Integer a() {
        return JsonUtils.getInteger(this.f6791a, "dark_mode_toolbar_color", null);
    }

    public String b() {
        return JsonUtils.getString(this.f6791a, "digital_asset_link_url", null);
    }

    public Boolean c() {
        return JsonUtils.getBoolean(this.f6791a, "instant_apps_enabled", null);
    }

    public String d() {
        return JsonUtils.getString(this.f6791a, LocalChannelInfo.KEY_REFERRER, null);
    }

    public Integer e() {
        return JsonUtils.getInteger(this.f6791a, "session_url_relation", null);
    }

    public Integer f() {
        return JsonUtils.getInteger(this.f6791a, "share_state", null);
    }

    public Boolean g() {
        return JsonUtils.getBoolean(this.f6791a, "should_show_title", null);
    }

    public Integer h() {
        return JsonUtils.getInteger(this.f6791a, "toolbar_color", null);
    }

    public Boolean i() {
        return JsonUtils.getBoolean(this.f6791a, "url_bar_hiding_enabled", null);
    }
}
