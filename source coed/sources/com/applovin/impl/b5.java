package com.applovin.impl;

/* JADX INFO: loaded from: classes.dex */
public class b5 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final String f6271a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Class f6272b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final b5 f6249c = new b5("com.applovin.sdk.impl.isFirstRun", String.class);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final b5 f6250d = new b5("com.applovin.sdk.launched_before", Boolean.class);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final b5 f6251e = new b5("com.applovin.sdk.launch_count", Long.class);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final b5 f6252f = new b5("com.applovin.sdk.last_launch_timestamp", Long.class);

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final b5 f6253g = new b5("com.applovin.sdk.latest_installed_version", String.class);

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final b5 f6254h = new b5("com.applovin.sdk.install_date", Long.class);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final b5 f6255i = new b5("com.applovin.sdk.av", Boolean.class);
    public static final b5 j = new b5("com.applovin.sdk.save_settings_with_sdk_key_agnostic_name", Boolean.class);

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final b5 f6256k = new b5("com.applovin.sdk.user_id", String.class);

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final b5 f6257l = new b5("com.applovin.sdk.compass_random_token", String.class);

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final b5 f6258m = new b5("com.applovin.sdk.applovin_random_token", String.class);

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final b5 f6259n = new b5("com.applovin.sdk.alart", String.class);

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final b5 f6260o = new b5("com.applovin.sdk.aleid", String.class);

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final b5 f6261p = new b5("com.applovin.sdk.device_test_group", String.class);

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final b5 f6262q = new b5("com.applovin.sdk.compliance.has_user_consent", Boolean.class);

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final b5 f6263r = new b5("com.applovin.sdk.compliance.is_age_restricted_user", Boolean.class);

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final b5 f6264s = new b5("com.applovin.sdk.compliance.is_do_not_sell", Boolean.class);

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final b5 f6265t = new b5("com.applovin.sdk.has_seen_but_not_accepted_privacy_policy", Boolean.class);
    public static final b5 u = new b5("IABTCF_CmpSdkID", Object.class);

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final b5 f6266v = new b5("IABTCF_CmpSdkVersion", Object.class);

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public static final b5 f6267w = new b5("IABTCF_gdprApplies", Object.class);

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final b5 f6268x = new b5("IABTCF_TCString", String.class);

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final b5 f6269y = new b5(com.huawei.openalliance.ad.constant.w.f13341ce, String.class);

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final b5 f6270z = new b5("IABTCF_VendorConsents", String.class);
    public static final b5 A = new b5("IABTCF_VendorLegitimateInterests", String.class);
    public static final b5 B = new b5("IABTCF_PurposeConsents", String.class);
    public static final b5 C = new b5("IABTCF_PurposeLegitimateInterests", String.class);
    public static final b5 D = new b5("IABTCF_SpecialFeaturesOptIns", String.class);
    public static final b5 E = new b5("com.applovin.sdk.impl.ad.persistence.queue", String.class);
    public static final b5 F = new b5("com.applovin.sdk.mediation.signal_providers", String.class);
    public static final b5 G = new b5("com.applovin.sdk.mediation.auto_init_adapters", String.class);
    public static final b5 H = new b5("com.applovin.sdk.persisted_data", String.class);
    public static final b5 I = new b5("com.applovin.sdk.mediation.test_mode_enabled", Boolean.class);
    public static final b5 J = new b5("com.applovin.sdk.mediation.should_use_applovin_adaptive_sizing_formula", Boolean.class);
    public static final b5 K = new b5("com.applovin.sdk.mediation.stats_per_ad_unit_since_install", String.class);
    public static final b5 L = new b5("com.applovin.sdk.mediation.stats_per_ad_format_since_install", String.class);
    public static final b5 M = new b5("com.applovin.sdk.user_agent", String.class);
    public static final b5 N = new b5("com.applovin.sdk.last_fullscreen_ad_timestamp_ms", Long.class);
    public static final b5 O = new b5("com.applovin.sdk.last_fullscreen_ad_duration_ms", Long.class);
    public static final b5 P = new b5("TryRoom", String.class);
    public static final b5 Q = new b5("com.applovin.sdk.app_killed_last_ad_data", String.class);
    public static final b5 R = new b5("com.applovin.sdk.app_killed_last_mediated_ad_tracking_info", String.class);
    public static final b5 S = new b5("com.applovin.sdk.last_mediated_fullscreen_ad_duration_ms", Long.class);
    public static final b5 T = new b5("com.applovin.sdk.template_browser_package_name", String.class);

    public b5(String str, Class cls) {
        this.f6271a = str;
        this.f6272b = cls;
    }

    public String a() {
        return this.f6271a;
    }

    public Class b() {
        return this.f6272b;
    }

    public String toString() {
        return "Key{name='" + this.f6271a + "', type=" + this.f6272b + '}';
    }
}
