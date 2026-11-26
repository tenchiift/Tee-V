###### Class i7.m (i7.m)
.class public final Li7/m;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lcom/google/android/gms/common/Feature;

.field public static final b:Lcom/google/android/gms/common/Feature;

.field public static final c:Lcom/google/android/gms/common/Feature;

.field public static final d:Lcom/google/android/gms/common/Feature;

.field public static final e:[Lcom/google/android/gms/common/Feature;


# direct methods
.method static constructor <clinit>()V
    .registers 14

    new-instance v0, Lcom/google/android/gms/common/Feature;

    const-string v1, "client_side_logging"

    invoke-direct {v0, v1}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;)V

    new-instance v1, Lcom/google/android/gms/common/Feature;

    const-string v2, "cxless_client_minimal"

    invoke-direct {v1, v2}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;)V

    sput-object v1, Li7/m;->a:Lcom/google/android/gms/common/Feature;

    new-instance v2, Lcom/google/android/gms/common/Feature;

    const-string v3, "cxless_caf_control"

    invoke-direct {v2, v3}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;)V

    new-instance v3, Lcom/google/android/gms/common/Feature;

    const-string v4, "module_flag_control"

    invoke-direct {v3, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;)V

    sput-object v3, Li7/m;->b:Lcom/google/android/gms/common/Feature;

    new-instance v4, Lcom/google/android/gms/common/Feature;

    const-string v5, "discovery_hint_supply"

    invoke-direct {v4, v5}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;)V

    new-instance v5, Lcom/google/android/gms/common/Feature;

    const-string v6, "relay_casting_set_active_account"

    invoke-direct {v5, v6}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;)V

    new-instance v6, Lcom/google/android/gms/common/Feature;

    const-string v7, "analytics_proto_enum_translation"

    invoke-direct {v6, v7}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;)V

    sput-object v6, Li7/m;->c:Lcom/google/android/gms/common/Feature;

    new-instance v7, Lcom/google/android/gms/common/Feature;

    const-string v8, "integer_to_integer_map"

    invoke-direct {v7, v8}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;)V

    sput-object v7, Li7/m;->d:Lcom/google/android/gms/common/Feature;

    new-instance v8, Lcom/google/android/gms/common/Feature;

    const-string v9, "relay_casting_set_remote_casting_mode"

    invoke-direct {v8, v9}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;)V

    new-instance v9, Lcom/google/android/gms/common/Feature;

    const-string v10, "get_relay_access_token"

    invoke-direct {v9, v10}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;)V

    new-instance v10, Lcom/google/android/gms/common/Feature;

    const-string v11, "get_cast_settings"

    invoke-direct {v10, v11}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;)V

    new-instance v11, Lcom/google/android/gms/common/Feature;

    const-string v12, "set_bundle_setting"

    invoke-direct {v11, v12}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;)V

    const/16 v12, 0xc

    new-array v12, v12, [Lcom/google/android/gms/common/Feature;

    const/4 v13, 0x0

    aput-object v0, v12, v13

    const/4 v0, 0x1

    aput-object v1, v12, v0

    const/4 v0, 0x2

    aput-object v2, v12, v0

    const/4 v0, 0x3

    aput-object v3, v12, v0

    const/4 v0, 0x4

    aput-object v4, v12, v0

    const/4 v0, 0x5

    aput-object v5, v12, v0

    const/4 v0, 0x6

    aput-object v6, v12, v0

    const/4 v0, 0x7

    aput-object v7, v12, v0

    const/16 v0, 0x8

    aput-object v8, v12, v0

    const/16 v0, 0x9

    aput-object v9, v12, v0

    const/16 v0, 0xa

    aput-object v10, v12, v0

    const/16 v0, 0xb

    aput-object v11, v12, v0

    sput-object v12, Li7/m;->e:[Lcom/google/android/gms/common/Feature;

    return-void
.end method
