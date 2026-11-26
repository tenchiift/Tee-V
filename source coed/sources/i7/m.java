package i7;

import com.google.android.gms.common.Feature;

/* JADX INFO: loaded from: classes.dex */
public final class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Feature f24451a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Feature f24452b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Feature f24453c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Feature f24454d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Feature[] f24455e;

    static {
        Feature feature = new Feature("client_side_logging");
        Feature feature2 = new Feature("cxless_client_minimal");
        f24451a = feature2;
        Feature feature3 = new Feature("cxless_caf_control");
        Feature feature4 = new Feature("module_flag_control");
        f24452b = feature4;
        Feature feature5 = new Feature("discovery_hint_supply");
        Feature feature6 = new Feature("relay_casting_set_active_account");
        Feature feature7 = new Feature("analytics_proto_enum_translation");
        f24453c = feature7;
        Feature feature8 = new Feature("integer_to_integer_map");
        f24454d = feature8;
        f24455e = new Feature[]{feature, feature2, feature3, feature4, feature5, feature6, feature7, feature8, new Feature("relay_casting_set_remote_casting_mode"), new Feature("get_relay_access_token"), new Feature("get_cast_settings"), new Feature("set_bundle_setting")};
    }
}
