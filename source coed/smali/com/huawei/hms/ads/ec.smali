###### Class com.huawei.hms.ads.ec (com.huawei.hms.ads.ec)
.class public Lcom/huawei/hms/ads/ec;
.super Ljava/lang/Object;


# static fields
.field private static final A:Ljava/lang/String; = "swipeDesc"

.field private static final B:Ljava/lang/String; = "location_collected_switch"

.field private static final C:Ljava/lang/String; = "splash_show_time"

.field private static final Code:Ljava/lang/String; = "SpHandler"

.field private static final D:Ljava/lang/String; = "slogan_show_time"

.field private static final E:Ljava/lang/String; = "swipeDp"

.field private static final F:Ljava/lang/String; = "splash_skip_area"

.field private static final G:Ljava/lang/String; = "twistDesc"

.field private static final H:Ljava/lang/String; = "twistDegree"

.field private static final I:Ljava/lang/String; = "location_expire_time"

.field private static final J:Ljava/lang/String; = "twistAcc"

.field private static final K:Ljava/lang/String; = "proHeight"

.field private static final L:Ljava/lang/String; = "cache_slogan_show_time_def"

.field private static final M:Ljava/lang/String; = "proBotMargin"

.field private static final N:Ljava/lang/String; = "proTextSize"

.field private static final O:Ljava/lang/String; = "proRadius"

.field private static final P:Ljava/lang/String; = "preRequest"

.field private static final Q:Ljava/lang/String; = "clctCtxIntvl"

.field private static final R:Ljava/lang/String; = "clctCtxMap"

.field private static final S:Ljava/lang/String; = "splash_show_mode"

.field private static final T:I = 0x3c

.field private static final U:Ljava/lang/String; = "clctCtxSize"

.field private static final V:Ljava/lang/String; = "HiAdSharedPreferences"

.field private static final W:I = 0xc8

.field private static final X:Ljava/lang/String; = "clctCtx"

.field private static final Y:Ljava/lang/String; = "ads_core_selection"

.field private static final Z:Ljava/lang/String; = "location_refresh_interval_time"

.field private static final a:Ljava/lang/String; = "smart_screen_slogan_time"

.field private static final aA:Ljava/lang/String; = "oaid_report_on_npa"

.field private static final aB:Ljava/lang/String; = "shield_other_splash_fashion"

.field private static final aC:Ljava/lang/String; = "splashInteractCloseEffectiveTime"

.field private static final aD:I = 0x55

.field private static final aE:I = 0x77

.field private static final aF:Ljava/lang/String; = "notification_app_list"

.field private static final aG:Ljava/lang/String; = "singleInstanceLSModelList"

.field private static final aH:Ljava/lang/String; = "sha256"

.field private static final aa:Ljava/lang/String; = "test_country_code"

.field private static final ab:Ljava/lang/String; = "exsplash_slogan_start_time"

.field private static final ac:Ljava/lang/String; = "exsplash_slogan_show_time"

.field private static final ad:Ljava/lang/String; = "linked_content_id"

.field private static final ae:Ljava/lang/String; = "exsplash_redundancy_time"

.field private static final af:Ljava/lang/String; = "third_country_code"

.field private static final ag:Ljava/lang/String; = "default_splash_mode"

.field private static final ah:Ljava/lang/String; = "full_screen_notify"

.field private static final ai:Ljava/lang/String; = "activate_notify_style"

.field private static final aj:Ljava/lang/String; = "allow_ad_skip_time"

.field private static final ak:I = 0x0

.field private static final al:Ljava/lang/String; = "auto_open_forbidden"

.field private static final am:Ljava/lang/String; = "has_restore_config"

.field private static final an:Ljava/lang/String; = "ipcFlag"

.field private static final ao:I = 0x1e

.field private static final ap:Ljava/lang/String; = "config_map"

.field private static final aq:Ljava/lang/String; = "remindAgain"

.field private static at:Lcom/huawei/hms/ads/ec; = null

.field private static final av:[B

.field private static final az:Ljava/lang/String; = "trust_app_list"

.field private static final b:Ljava/lang/String; = "clct_ctx_time"

.field private static final c:Ljava/lang/String; = "slogan_real_min_show_time"

.field private static final d:Ljava/lang/String; = "splash_app_day_impfc"

.field private static final e:Ljava/lang/String; = "today_show_times"

.field private static final f:Ljava/lang/String; = "today_date"

.field private static final g:Ljava/lang/String; = "config_refresh_interval"

.field private static final h:Ljava/lang/String; = "config_refresh_last_time"

.field private static final i:Ljava/lang/String; = "enable_user_info"

.field private static final j:Ljava/lang/String; = "enable_share_pd"

.field private static final k:Ljava/lang/String; = "no_show_ad_time"

.field private static final l:Ljava/lang/String; = "img_size_upper_limit"

.field private static final m:Ljava/lang/String; = "global_switch"

.field private static final n:Ljava/lang/String; = "def_broswer_pkg_list"

.field private static final o:Ljava/lang/String; = "ad_preload_interval"

.field private static final p:Ljava/lang/String; = "preload_splash_req_time_interval"

.field private static final q:Ljava/lang/String; = "min_banner_interval"

.field private static final r:Ljava/lang/String; = "max_banner_interval"

.field private static final s:Ljava/lang/String; = "default_banner_interval"

.field private static final t:Ljava/lang/String; = "country_code"

.field private static final u:Ljava/lang/String; = "gif_time_lower_limit_frame"

.field private static final v:Ljava/lang/String; = "limit_of_container_aspect_ratio"

.field private static final w:Ljava/lang/String; = "testDeviceConfigRefreshInterval"

.field private static final x:Ljava/lang/String; = "splashInteractCfg"

.field private static final y:Ljava/lang/String; = "clickDesc"

.field private static final z:Ljava/lang/String; = "clickExtraArea"


# instance fields
.field private final ar:Landroid/content/SharedPreferences;

.field private as:Landroid/content/SharedPreferences;

.field private au:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final aw:[B

.field private ax:Ljava/lang/String;

.field private ay:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/hms/ads/ec;->av:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/ec;->au:Ljava/util/Map;

    const/4 v0, 0x0

    new-array v1, v0, [B

    iput-object v1, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/m;->L(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/hms/ads/ec;->ay:Landroid/content/Context;

    const-string v2, "HiAdSharedPreferences"

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    :try_start_21
    invoke-virtual {p1, v2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/ec;->as:Landroid/content/SharedPreferences;
    :try_end_27
    .catchall {:try_start_21 .. :try_end_27} :catchall_28

    goto :goto_32

    :catchall_28
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/hms/ads/ec;->as:Landroid/content/SharedPreferences;

    const-string p1, "SpHandler"

    const-string v1, "create sp error."

    invoke-static {p1, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :goto_32
    invoke-direct {p0}, Lcom/huawei/hms/ads/ec;->am()V

    new-instance p1, Lcom/huawei/openalliance/ad/utils/k;

    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ay:Landroid/content/Context;

    invoke-direct {p1, v1}, Lcom/huawei/openalliance/ad/utils/k;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/utils/k;->Code()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/ec;->ax:Ljava/lang/String;

    invoke-direct {p0}, Lcom/huawei/hms/ads/ec;->ao()Ljava/lang/String;

    move-result-object p1

    const-class v1, Ljava/util/Map;

    new-array v0, v0, [Ljava/lang/Class;

    invoke-static {p1, v1, v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    iput-object p1, p0, Lcom/huawei/hms/ads/ec;->au:Ljava/util/Map;

    return-void
.end method

.method private B(Z)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "has_restore_config"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_14
    move-exception p1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw p1
.end method

.method public static Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;
    .registers 1

    invoke-static {p0}, Lcom/huawei/hms/ads/ec;->I(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p0

    return-object p0
.end method

.method private Code(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;)V
    .registers 5

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_26

    :try_start_6
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "trustAppList"

    invoke-virtual {p2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "trust_app_list"

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v0, p2}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1e
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_1e} :catch_1f

    return-void

    :catch_1f
    const-string p1, "SpHandler"

    const-string p2, "putTrustAppList JSONException"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    :cond_26
    return-void
.end method

.method private Code(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V
    .registers 4

    if-eqz p3, :cond_9

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    :cond_9
    return-void
.end method

.method private Code(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;I)V
    .registers 5

    if-eqz p3, :cond_a

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    return-void

    :cond_a
    invoke-interface {p1, p2, p4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    return-void
.end method

.method private Code(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Long;)V
    .registers 6

    if-eqz p3, :cond_9

    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-interface {p1, p2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    :cond_9
    return-void
.end method

.method private Code(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    if-eqz p3, :cond_5

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_5
    return-void
.end method

.method private Code(Ljava/util/Map$Entry;Landroid/content/SharedPreferences$Editor;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "*>;",
            "Landroid/content/SharedPreferences$Editor;",
            ")V"
        }
    .end annotation

    if-eqz p1, :cond_5f

    if-nez p2, :cond_5

    goto :goto_5f

    :cond_5
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_1d

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {p2, p1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    return-void

    :cond_1d
    instance-of v1, v0, Ljava/lang/Boolean;

    if-eqz v1, :cond_2b

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-interface {p2, p1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    return-void

    :cond_2b
    instance-of v1, v0, Ljava/lang/Long;

    if-eqz v1, :cond_39

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-interface {p2, p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    return-void

    :cond_39
    instance-of v1, v0, Ljava/lang/Float;

    if-eqz v1, :cond_47

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-interface {p2, p1, v0}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    return-void

    :cond_47
    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_51

    check-cast v0, Ljava/lang/String;

    invoke-interface {p2, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    return-void

    :cond_51
    instance-of v1, v0, Ljava/util/Set;

    if-eqz v1, :cond_5f

    new-instance v1, Ljava/util/HashSet;

    check-cast v0, Ljava/util/Set;

    invoke-direct {v1, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-interface {p2, p1, v1}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    :cond_5f
    :goto_5f
    return-void
.end method

.method private static I(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;
    .registers 3

    sget-object v0, Lcom/huawei/hms/ads/ec;->av:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/hms/ads/ec;->at:Lcom/huawei/hms/ads/ec;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/hms/ads/ec;

    invoke-direct {v1, p0}, Lcom/huawei/hms/ads/ec;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/hms/ads/ec;->at:Lcom/huawei/hms/ads/ec;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/hms/ads/ec;->at:Lcom/huawei/hms/ads/ec;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method private V(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;)V
    .registers 5

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2d

    :try_start_6
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p2, "config_map"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const-class p2, Ljava/util/Map;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Class;

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    iput-object p1, p0, Lcom/huawei/hms/ads/ec;->au:Ljava/util/Map;
    :try_end_25
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_25} :catch_26

    return-void

    :catch_26
    const-string p1, "SpHandler"

    const-string p2, "putConfigMap JSONException"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2d
    return-void
.end method

.method private am()V
    .registers 5

    const-string v0, "SpHandler"

    invoke-direct {p0}, Lcom/huawei/hms/ads/ec;->an()Z

    move-result v1

    if-eqz v1, :cond_9

    goto :goto_5d

    :cond_9
    :try_start_9
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->as:Landroid/content/SharedPreferences;
    :try_end_b
    .catchall {:try_start_9 .. :try_end_b} :catchall_19

    const-string v2, "there is no old config file"

    if-nez v1, :cond_1b

    :try_start_f
    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v1

    if-eqz v1, :cond_5d

    :goto_15
    invoke-static {v0, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_19
    move-exception v1

    goto :goto_5e

    :cond_1b
    invoke-interface {v1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v1

    if-eqz v1, :cond_56

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_28

    goto :goto_56

    :cond_28
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    if-eqz v1, :cond_51

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_51

    iget-object v2, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-direct {p0, v3, v2}, Lcom/huawei/hms/ads/ec;->Code(Ljava/util/Map$Entry;Landroid/content/SharedPreferences$Editor;)V

    goto :goto_3e

    :cond_4e
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_51
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lcom/huawei/hms/ads/ec;->B(Z)V

    return-void

    :cond_56
    :goto_56
    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v1
    :try_end_5a
    .catchall {:try_start_f .. :try_end_5a} :catchall_19

    if-eqz v1, :cond_5d

    goto :goto_15

    :cond_5d
    :goto_5d
    return-void

    :goto_5e
    const-string v2, "restore config error:"

    invoke-static {v2, v0, v1}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private an()Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "has_restore_config"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    monitor-exit v0

    return v1

    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw v1
.end method

.method private ao()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "config_map"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw v1
.end method

.method private ap()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "global_switch"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw v1
.end method

.method private aq()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "default_splash_mode"

    const/4 v3, 0x2

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw v1
.end method


# virtual methods
.method public A()I
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->au:Ljava/util/Map;

    if-eqz v1, :cond_16

    const-string v2, "swipeDp"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/ax;->F(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_17

    :catchall_14
    move-exception v1

    goto :goto_29

    :cond_16
    const/4 v1, 0x0

    :goto_17
    if-eqz v1, :cond_25

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-gtz v2, :cond_20

    goto :goto_25

    :cond_20
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_27

    :cond_25
    :goto_25
    const/16 v1, 0x64

    :goto_27
    monitor-exit v0

    return v1

    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_14

    throw v1
.end method

.method public B(I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    if-lez p1, :cond_17

    :try_start_5
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "exsplash_redundancy_time"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_17

    :catchall_15
    move-exception p1

    goto :goto_19

    :cond_17
    :goto_17
    monitor-exit v0

    return-void

    :goto_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_5 .. :try_end_1a} :catchall_15

    throw p1
.end method

.method public B(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "shield_other_splash_fashion"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_14
    move-exception p1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw p1
.end method

.method public B()Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "location_collected_switch"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_13

    monitor-exit v0

    return v2

    :catchall_11
    move-exception v1

    goto :goto_15

    :cond_13
    monitor-exit v0

    return v3

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_11

    throw v1
.end method

.method public C()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "location_expire_time"

    const-wide/32 v3, 0x1b7740

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public C(I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "splash_skip_area"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_14
    move-exception p1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw p1
.end method

.method public C(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "sha256"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_14
    move-exception p1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw p1
.end method

.method public Code()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "trust_app_list"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw v1
.end method

.method public Code(I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "cache_slogan_show_time_def"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_14
    move-exception p1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw p1
.end method

.method public Code(J)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "config_refresh_last_time"

    invoke-interface {v1, v2, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_14
    move-exception p1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw p1
.end method

.method public Code(Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;)V
    .registers 7
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ApplySharedPref"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "location_expire_time"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->e()Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string v2, "location_refresh_interval_time"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->g()Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string v2, "location_collected_switch"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->f()I

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "splash_show_time"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->C()I

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "splash_show_mode"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->S()Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {p0, v1, v2, v3}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v2, "splash_skip_area"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->F()I

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    iget-object v2, p0, Lcom/huawei/hms/ads/ec;->ay:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/m;->V(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_5c

    const-string v2, "slogan_show_time"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->B()Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {p0, v1, v2, v3}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_67

    :catchall_59
    move-exception p1

    goto/16 :goto_126

    :cond_5c
    const-string v2, "slogan_show_time"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->B()Ljava/lang/Integer;

    move-result-object v3

    const/16 v4, 0x7d0

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;I)V

    :goto_67
    const-string v2, "slogan_real_min_show_time"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->Z()J

    move-result-wide v3

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string v2, "splash_app_day_impfc"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->I()I

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "config_refresh_interval"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->D()Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {p0, v1, v2, v3}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v2, "config_refresh_last_time"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string v2, "global_switch"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->L()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v2, "preload_splash_req_time_interval"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->b()J

    move-result-wide v3

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string v2, "limit_of_container_aspect_ratio"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->h()D

    move-result-wide v3

    double-to-float v3, v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    const-string v2, "min_banner_interval"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->c()Ljava/lang/Long;

    move-result-object v3

    invoke-direct {p0, v1, v2, v3}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Long;)V

    const-string v2, "max_banner_interval"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->d()Ljava/lang/Long;

    move-result-object v3

    invoke-direct {p0, v1, v2, v3}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Long;)V

    const-string v2, "ads_core_selection"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->i()Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {p0, v1, v2, v3}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v2, "test_country_code"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->j()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->k()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/huawei/hms/ads/ec;->V(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;)V

    const-string v2, "default_banner_interval"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->l()Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {p0, v1, v2, v3}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->V()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;)V

    const-string v2, "oaid_report_on_npa"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->m()Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {p0, v1, v2, v3}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v2, "allow_ad_skip_time"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->n()Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {p0, v1, v2, v3}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v2, "splashInteractCloseEffectiveTime"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->o()Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {p0, v1, v2, v3}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->p()Ljava/util/List;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/huawei/hms/ads/ec;->Code(Ljava/util/List;)V

    const-string v2, "sha256"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->q()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v1, v2, v3}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->a()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v2

    if-nez v2, :cond_121

    const-string v2, "def_broswer_pkg_list"

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    :cond_121
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :goto_126
    monitor-exit v0
    :try_end_127
    .catchall {:try_start_3 .. :try_end_127} :catchall_59

    throw p1
.end method

.method public Code(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1b

    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "country_code"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_1b

    :catchall_19
    move-exception p1

    goto :goto_1d

    :cond_1b
    :goto_1b
    monitor-exit v0

    return-void

    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_19

    throw p1
.end method

.method public Code(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_20

    const/4 v1, 0x1

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/List;Z)Ljava/util/Set;

    move-result-object p1

    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "singleInstanceLSModelList"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_20

    :catchall_1e
    move-exception p1

    goto :goto_22

    :cond_20
    :goto_20
    monitor-exit v0

    return-void

    :goto_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_1e

    throw p1
.end method

.method public Code(Ljava/util/Set;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v2

    if-nez v2, :cond_17

    const-string v2, "notification_app_list"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    goto :goto_1d

    :catchall_15
    move-exception p1

    goto :goto_22

    :cond_17
    const-string p1, "notification_app_list"

    const/4 v2, 0x0

    invoke-interface {v1, p1, v2}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    :goto_1d
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :goto_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_15

    throw p1
.end method

.method public Code(Z)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "enable_user_info"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_14
    move-exception p1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw p1
.end method

.method public D()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "cache_slogan_show_time_def"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw v1
.end method

.method public E()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->au:Ljava/util/Map;

    if-eqz v1, :cond_16

    const-string v2, "twistDesc"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_17

    :catchall_14
    move-exception v1

    goto :goto_19

    :cond_16
    const/4 v1, 0x0

    :goto_17
    monitor-exit v0

    return-object v1

    :goto_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_14

    throw v1
.end method

.method public F()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "splash_skip_area"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw v1
.end method

.method public F(I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "activate_notify_style"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_14
    move-exception p1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw p1
.end method

.method public G()I
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->au:Ljava/util/Map;

    if-eqz v1, :cond_16

    const-string v2, "twistDegree"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/ax;->F(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_17

    :catchall_14
    move-exception v1

    goto :goto_29

    :cond_16
    const/4 v1, 0x0

    :goto_17
    if-eqz v1, :cond_25

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-gtz v2, :cond_20

    goto :goto_25

    :cond_20
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_27

    :cond_25
    :goto_25
    const/16 v1, 0xf

    :goto_27
    monitor-exit v0

    return v1

    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_14

    throw v1
.end method

.method public H()I
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->au:Ljava/util/Map;

    if-eqz v1, :cond_16

    const-string v2, "twistAcc"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/ax;->F(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_17

    :catchall_14
    move-exception v1

    goto :goto_28

    :cond_16
    const/4 v1, 0x0

    :goto_17
    if-eqz v1, :cond_25

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-gtz v2, :cond_20

    goto :goto_25

    :cond_20
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_26

    :cond_25
    :goto_25
    const/4 v1, 0x5

    :goto_26
    monitor-exit v0

    return v1

    :goto_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_3 .. :try_end_29} :catchall_14

    throw v1
.end method

.method public I()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "splash_show_mode"

    invoke-direct {p0}, Lcom/huawei/hms/ads/ec;->aq()I

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public I(I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "ad_preload_interval"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_13
    move-exception p1

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw p1
.end method

.method public I(J)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "clct_ctx_time"

    invoke-interface {v1, v2, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_14
    move-exception p1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw p1
.end method

.method public I(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1b

    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "global_switch"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_1b

    :catchall_19
    move-exception p1

    goto :goto_1d

    :cond_1b
    :goto_1b
    monitor-exit v0

    return-void

    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_19

    throw p1
.end method

.method public I(Z)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "full_screen_notify"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_14
    move-exception p1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw p1
.end method

.method public J()I
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->au:Ljava/util/Map;

    if-eqz v1, :cond_16

    const-string v2, "proHeight"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/ax;->F(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_17

    :catchall_14
    move-exception v1

    goto :goto_29

    :cond_16
    const/4 v1, 0x0

    :goto_17
    if-eqz v1, :cond_25

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-gtz v2, :cond_20

    goto :goto_25

    :cond_20
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_27

    :cond_25
    :goto_25
    const/16 v1, 0x38

    :goto_27
    monitor-exit v0

    return v1

    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_14

    throw v1
.end method

.method public K()I
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->au:Ljava/util/Map;

    if-eqz v1, :cond_16

    const-string v2, "proTextSize"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/ax;->F(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_17

    :catchall_14
    move-exception v1

    goto :goto_29

    :cond_16
    const/4 v1, 0x0

    :goto_17
    if-eqz v1, :cond_25

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-gtz v2, :cond_20

    goto :goto_25

    :cond_20
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_27

    :cond_25
    :goto_25
    const/16 v1, 0x10

    :goto_27
    monitor-exit v0

    return v1

    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_14

    throw v1
.end method

.method public L()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "smart_screen_slogan_time"

    const/16 v3, 0x7d0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw v1
.end method

.method public M()I
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->au:Ljava/util/Map;

    if-eqz v1, :cond_16

    const-string v2, "proRadius"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/ax;->F(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_17

    :catchall_14
    move-exception v1

    goto :goto_29

    :cond_16
    const/4 v1, 0x0

    :goto_17
    if-eqz v1, :cond_25

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-gtz v2, :cond_20

    goto :goto_25

    :cond_20
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_27

    :cond_25
    :goto_25
    const/16 v1, 0x24

    :goto_27
    monitor-exit v0

    return v1

    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_14

    throw v1
.end method

.method public N()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v1
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_2d

    :try_start_6
    iget-object v2, p0, Lcom/huawei/hms/ads/ec;->au:Ljava/util/Map;

    if-eqz v2, :cond_19

    const-string v3, "clctCtxIntvl"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/ax;->F(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_1a

    :catchall_17
    move-exception v2

    goto :goto_2f

    :cond_19
    const/4 v2, 0x0

    :goto_1a
    if-eqz v2, :cond_28

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-gez v3, :cond_23

    goto :goto_28

    :cond_23
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_2a

    :cond_28
    :goto_28
    const/16 v2, 0x3c

    :goto_2a
    monitor-exit v1
    :try_end_2b
    .catchall {:try_start_6 .. :try_end_2b} :catchall_17

    :try_start_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2d

    return v2

    :catchall_2d
    move-exception v1

    goto :goto_31

    :goto_2f
    :try_start_2f
    monitor-exit v1
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_17

    :try_start_30
    throw v2

    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_30 .. :try_end_32} :catchall_2d

    throw v1
.end method

.method public O()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v1
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_2d

    :try_start_6
    iget-object v2, p0, Lcom/huawei/hms/ads/ec;->au:Ljava/util/Map;

    if-eqz v2, :cond_19

    const-string v3, "clctCtxSize"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/ax;->F(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_1a

    :catchall_17
    move-exception v2

    goto :goto_2f

    :cond_19
    const/4 v2, 0x0

    :goto_1a
    if-eqz v2, :cond_28

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-gtz v3, :cond_23

    goto :goto_28

    :cond_23
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_2a

    :cond_28
    :goto_28
    const/16 v2, 0xc8

    :goto_2a
    monitor-exit v1
    :try_end_2b
    .catchall {:try_start_6 .. :try_end_2b} :catchall_17

    :try_start_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2d

    return v2

    :catchall_2d
    move-exception v1

    goto :goto_31

    :goto_2f
    :try_start_2f
    monitor-exit v1
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_17

    :try_start_30
    throw v2

    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_30 .. :try_end_32} :catchall_2d

    throw v1
.end method

.method public P()Ljava/util/Map;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v1
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_24

    :try_start_6
    iget-object v2, p0, Lcom/huawei/hms/ads/ec;->au:Ljava/util/Map;

    if-eqz v2, :cond_20

    const-string v3, "clctCtxMap"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-class v3, Ljava/util/Map;

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Class;

    invoke-static {v2, v3, v4}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    goto :goto_21

    :catchall_1e
    move-exception v2

    goto :goto_26

    :cond_20
    const/4 v2, 0x0

    :goto_21
    monitor-exit v1
    :try_end_22
    .catchall {:try_start_6 .. :try_end_22} :catchall_1e

    :try_start_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_22 .. :try_end_23} :catchall_24

    return-object v2

    :catchall_24
    move-exception v1

    goto :goto_28

    :goto_26
    :try_start_26
    monitor-exit v1
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_1e

    :try_start_27
    throw v2

    :goto_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_27 .. :try_end_29} :catchall_24

    throw v1
.end method

.method public Q()Ljava/lang/Long;
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "exsplash_slogan_start_time"

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_13
    move-exception v1

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw v1
.end method

.method public R()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "exsplash_slogan_show_time"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw v1
.end method

.method public S()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "location_refresh_interval_time"

    const-wide/32 v3, 0x1b7740

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    const-wide/32 v3, 0x493e0

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_17
    move-exception v1

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_17

    throw v1
.end method

.method public S(I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "default_splash_mode"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_14
    move-exception p1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw p1
.end method

.method public T()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "linked_content_id"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw v1
.end method

.method public U()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "exsplash_redundancy_time"

    const/16 v3, 0x64

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw v1
.end method

.method public V()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "splash_show_time"

    const/16 v3, 0xbb8

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw v1
.end method

.method public V(Landroid/content/Context;)I
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/w;->g(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_c

    const/16 v1, 0x62

    goto :goto_e

    :cond_c
    const/16 v1, 0x40

    :goto_e
    if-eqz p1, :cond_13

    const/16 p1, 0x77

    goto :goto_15

    :cond_13
    const/16 p1, 0x55

    :goto_15
    iget-object v2, p0, Lcom/huawei/hms/ads/ec;->au:Ljava/util/Map;

    if-eqz v2, :cond_28

    const-string v3, "proBotMargin"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/ax;->F(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_29

    :catchall_26
    move-exception p1

    goto :goto_3e

    :cond_28
    const/4 v2, 0x0

    :goto_29
    if-eqz v2, :cond_3c

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-lez v3, :cond_3c

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-le v3, p1, :cond_38

    goto :goto_3c

    :cond_38
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :cond_3c
    :goto_3c
    monitor-exit v0

    return v1

    :goto_3e
    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_3 .. :try_end_3f} :catchall_26

    throw p1
.end method

.method public V(I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "smart_screen_slogan_time"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_14
    move-exception p1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw p1
.end method

.method public V(J)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    if-lez v3, :cond_1b

    :try_start_9
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "exsplash_slogan_start_time"

    invoke-interface {v1, v2, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_1b

    :catchall_19
    move-exception p1

    goto :goto_1d

    :cond_1b
    :goto_1b
    monitor-exit v0

    return-void

    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_9 .. :try_end_1e} :catchall_19

    throw p1
.end method

.method public V(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1b

    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "linked_content_id"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_1b

    :catchall_19
    move-exception p1

    goto :goto_1d

    :cond_1b
    :goto_1b
    monitor-exit v0

    return-void

    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_19

    throw p1
.end method

.method public V(Z)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "enable_share_pd"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_14
    move-exception p1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw p1
.end method

.method public W()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "third_country_code"

    iget-object v3, p0, Lcom/huawei/hms/ads/ec;->ax:Ljava/lang/String;

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw v1
.end method

.method public X()Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "full_screen_notify"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    monitor-exit v0

    return v1

    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw v1
.end method

.method public Y()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "activate_notify_style"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw v1
.end method

.method public Z()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "splash_show_mode"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-nez v1, :cond_1b

    invoke-direct {p0}, Lcom/huawei/hms/ads/ec;->aq()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_16

    goto :goto_17

    :cond_16
    move v3, v1

    :goto_17
    move v1, v3

    goto :goto_1b

    :catchall_19
    move-exception v1

    goto :goto_1d

    :cond_1b
    :goto_1b
    monitor-exit v0

    return v1

    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_19

    throw v1
.end method

.method public Z(I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    if-lez p1, :cond_17

    :try_start_5
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "exsplash_slogan_show_time"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_17

    :catchall_15
    move-exception p1

    goto :goto_19

    :cond_17
    :goto_17
    monitor-exit v0

    return-void

    :goto_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_5 .. :try_end_1a} :catchall_15

    throw p1
.end method

.method public Z(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1b

    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "third_country_code"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_1b

    :catchall_19
    move-exception p1

    goto :goto_1d

    :cond_1b
    :goto_1b
    monitor-exit v0

    return-void

    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_19

    throw p1
.end method

.method public Z(Z)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "auto_open_forbidden"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_14
    move-exception p1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw p1
.end method

.method public a()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/hms/ads/ec;->I()I

    move-result v1

    const/4 v2, 0x1

    if-ne v2, v1, :cond_11

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ec;->D()I

    move-result v1

    goto :goto_13

    :catchall_f
    move-exception v1

    goto :goto_29

    :cond_11
    const/16 v1, 0x7d0

    :goto_13
    iget-object v2, p0, Lcom/huawei/hms/ads/ec;->ay:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/m;->V(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ec;->L()I

    move-result v1

    :cond_1f
    iget-object v2, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v3, "slogan_show_time"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    monitor-exit v0

    return v1

    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_f

    throw v1
.end method

.method public aa()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ay:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/hms/ads/cl;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object v1

    invoke-interface {v1}, Lcom/huawei/hms/ads/cw;->V()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_14

    monitor-exit v0

    return v2

    :catchall_12
    move-exception v1

    goto :goto_1e

    :cond_14
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v3, "oaid_report_on_npa"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    monitor-exit v0

    return v1

    :goto_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_12

    throw v1
.end method

.method public ab()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "allow_ad_skip_time"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    mul-int/lit16 v1, v1, 0x3e8

    monitor-exit v0

    return v1

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public ac()Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "auto_open_forbidden"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    monitor-exit v0

    return v1

    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw v1
.end method

.method public ad()I
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->au:Ljava/util/Map;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/ai;->Code(Ljava/util/Map;)Z

    move-result v1

    if-nez v1, :cond_1c

    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->au:Ljava/util/Map;

    const-string v2, "preRequest"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/ax;->F(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_1d

    :catchall_1a
    move-exception v1

    goto :goto_28

    :cond_1c
    const/4 v1, 0x0

    :goto_1d
    if-nez v1, :cond_22

    const/4 v1, 0x0

    monitor-exit v0

    return v1

    :cond_22
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    monitor-exit v0

    return v1

    :goto_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_3 .. :try_end_29} :catchall_1a

    throw v1
.end method

.method public ae()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->au:Ljava/util/Map;

    if-eqz v1, :cond_16

    const-string v2, "clctCtx"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/ax;->F(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_17

    :catchall_14
    move-exception v1

    goto :goto_24

    :cond_16
    const/4 v1, 0x0

    :goto_17
    if-eqz v1, :cond_21

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_21

    goto :goto_22

    :cond_21
    const/4 v2, 0x0

    :goto_22
    monitor-exit v0

    return v2

    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_14

    throw v1
.end method

.method public af()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "clct_ctx_time"

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw v1
.end method

.method public ag()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "splashInteractCloseEffectiveTime"

    const/16 v3, 0x1e

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw v1
.end method

.method public ah()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "shield_other_splash_fashion"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw v1
.end method

.method public ai()Ljava/util/Set;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "notification_app_list"

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_12
    move-exception v1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    throw v1
.end method

.method public aj()Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ay:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/m;->V(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_41

    const-string v1, "SpHandler"

    const-string v2, "isSingleMediaPlayerInstance, is tv"

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "singleInstanceLSModelList"

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/m;->Code()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v3

    if-nez v3, :cond_3e

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_30

    goto :goto_3e

    :cond_30
    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/util/Set;Ljava/lang/String;)Z

    move-result v1

    monitor-exit v0

    return v1

    :catchall_3c
    move-exception v1

    goto :goto_44

    :cond_3e
    :goto_3e
    const/4 v1, 0x1

    monitor-exit v0

    return v1

    :cond_41
    const/4 v1, 0x0

    monitor-exit v0

    return v1

    :goto_44
    monitor-exit v0
    :try_end_45
    .catchall {:try_start_3 .. :try_end_45} :catchall_3c

    throw v1
.end method

.method public ak()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->au:Ljava/util/Map;

    const/4 v2, 0x0

    if-eqz v1, :cond_27

    const-string v3, "ipcFlag"

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_27

    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->au:Ljava/util/Map;

    const-string v3, "ipcFlag"

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;I)I

    move-result v1

    goto :goto_28

    :catchall_25
    move-exception v1

    goto :goto_31

    :cond_27
    const/4 v1, 0x0

    :goto_28
    if-eqz v1, :cond_2e

    const/4 v3, 0x1

    if-eq v1, v3, :cond_2e

    goto :goto_2f

    :cond_2e
    move v2, v1

    :goto_2f
    monitor-exit v0

    return v2

    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_3 .. :try_end_32} :catchall_25

    throw v1
.end method

.method public al()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "sha256"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw v1
.end method

.method public b()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "slogan_real_min_show_time"

    const-wide/16 v3, 0x12c

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw v1
.end method

.method public c()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "splash_app_day_impfc"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw v1
.end method

.method public d()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "today_show_times"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw v1
.end method

.method public e()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "today_date"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw v1
.end method

.method public f()Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "enable_user_info"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    monitor-exit v0

    return v1

    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw v1
.end method

.method public g()Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "enable_share_pd"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    monitor-exit v0

    return v1

    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw v1
.end method

.method public h()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "no_show_ad_time"

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw v1
.end method

.method public i()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "config_refresh_interval"

    const/16 v3, 0x168

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw v1
.end method

.method public j()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "config_refresh_last_time"

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw v1
.end method

.method public k()Z
    .registers 3

    invoke-direct {p0}, Lcom/huawei/hms/ads/ec;->ap()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/ay;->Code(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v1, :cond_12

    return v1

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method public l()Ljava/util/Set;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "def_broswer_pkg_list"

    sget-object v3, Lcom/huawei/openalliance/ad/constant/z;->Code:Ljava/util/Set;

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw v1
.end method

.method public m()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "ad_preload_interval"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw v1
.end method

.method public n()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "min_banner_interval"

    const-wide/16 v3, 0x1e

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw v1
.end method

.method public o()J
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "default_banner_interval"

    const/16 v3, 0x3c

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    int-to-long v1, v1

    monitor-exit v0

    return-wide v1

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public p()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "max_banner_interval"

    const-wide/16 v3, 0x78

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw v1
.end method

.method public q()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "img_size_upper_limit"

    const/high16 v3, 0x3200000

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw v1
.end method

.method public r()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "country_code"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw v1
.end method

.method public s()F
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "limit_of_container_aspect_ratio"

    const v3, 0x3d4ccccd    # 0.05f

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    monitor-exit v0

    return v1

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public t()I
    .registers 7

    :try_start_0
    const-class v0, Lcom/huawei/openalliance/ad/ppskit/utils/SdkSpFunctionWrapper;

    const-string v1, "getAdsCoreSelection"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v2, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_13
    .catchall {:try_start_0 .. :try_end_13} :catchall_14

    return v0

    :catchall_14
    nop

    const-string v0, "SpHandler"

    const-string v1, "function wrapper not found"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->ay:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/hms/ads/cl;->V(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_32

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->ay:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/hms/ads/cl;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/hms/ads/cw;->V()Z

    move-result v0

    if-eqz v0, :cond_32

    return v1

    :cond_32
    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_35
    iget-object v2, p0, Lcom/huawei/hms/ads/ec;->ay:Landroid/content/Context;

    const-string v3, "ads_sdk_selector"

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_6a

    const-string v3, "full_sdk"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    const/4 v5, -0x1

    if-eqz v3, :cond_4f

    const/4 v2, 0x1

    goto :goto_64

    :cond_4f
    const-string v3, "lite_sdk"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_59

    const/4 v2, 0x0

    goto :goto_64

    :cond_59
    const-string v3, "dyn_sdk"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_63

    const/4 v2, 0x2

    goto :goto_64

    :cond_63
    const/4 v2, -0x1

    :goto_64
    if-eq v2, v5, :cond_6a

    monitor-exit v0

    return v2

    :catchall_68
    move-exception v1

    goto :goto_8a

    :cond_6a
    iget-object v2, p0, Lcom/huawei/hms/ads/ec;->ay:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/hms/ads/cl;->V(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_80

    iget-object v2, p0, Lcom/huawei/hms/ads/ec;->ay:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/hms/ads/cl;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/hms/ads/cw;->V()Z

    move-result v2

    if-eqz v2, :cond_7f

    goto :goto_80

    :cond_7f
    const/4 v1, 0x0

    :cond_80
    :goto_80
    iget-object v2, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v3, "ads_core_selection"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    monitor-exit v0

    return v1

    :goto_8a
    monitor-exit v0
    :try_end_8b
    .catchall {:try_start_35 .. :try_end_8b} :catchall_68

    throw v1
.end method

.method public u()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->ar:Landroid/content/SharedPreferences;

    const-string v2, "test_country_code"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw v1
.end method

.method public v()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v1
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_2d

    :try_start_6
    iget-object v2, p0, Lcom/huawei/hms/ads/ec;->au:Ljava/util/Map;

    if-eqz v2, :cond_19

    const-string v3, "testDeviceConfigRefreshInterval"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/ax;->F(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_1a

    :catchall_17
    move-exception v2

    goto :goto_2f

    :cond_19
    const/4 v2, 0x0

    :goto_1a
    if-eqz v2, :cond_28

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-gtz v3, :cond_23

    goto :goto_28

    :cond_23
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_2a

    :cond_28
    :goto_28
    const/16 v2, 0xa

    :goto_2a
    monitor-exit v1
    :try_end_2b
    .catchall {:try_start_6 .. :try_end_2b} :catchall_17

    :try_start_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2d

    return v2

    :catchall_2d
    move-exception v1

    goto :goto_31

    :goto_2f
    :try_start_2f
    monitor-exit v1
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_17

    :try_start_30
    throw v2

    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_30 .. :try_end_32} :catchall_2d

    throw v1
.end method

.method public w()I
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->au:Ljava/util/Map;

    if-eqz v1, :cond_16

    const-string v2, "splashInteractCfg"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/ax;->F(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_17

    :catchall_14
    move-exception v1

    goto :goto_30

    :cond_16
    const/4 v1, 0x0

    :goto_17
    const/4 v2, 0x0

    if-eqz v1, :cond_2e

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-gez v3, :cond_21

    goto :goto_2e

    :cond_21
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x4

    if-gt v3, v4, :cond_2e

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    monitor-exit v0

    return v1

    :cond_2e
    :goto_2e
    monitor-exit v0

    return v2

    :goto_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_3 .. :try_end_31} :catchall_14

    throw v1
.end method

.method public x()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->au:Ljava/util/Map;

    if-eqz v1, :cond_16

    const-string v2, "clickDesc"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_17

    :catchall_14
    move-exception v1

    goto :goto_19

    :cond_16
    const/4 v1, 0x0

    :goto_17
    monitor-exit v0

    return-object v1

    :goto_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_14

    throw v1
.end method

.method public y()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->au:Ljava/util/Map;

    if-eqz v1, :cond_16

    const-string v2, "clickExtraArea"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/ax;->F(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_17

    :catchall_14
    move-exception v1

    goto :goto_30

    :cond_16
    const/4 v1, 0x0

    :goto_17
    if-eqz v1, :cond_2d

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ltz v2, :cond_2d

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/16 v3, 0x18

    if-le v2, v3, :cond_28

    goto :goto_2d

    :cond_28
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_2e

    :cond_2d
    :goto_2d
    const/4 v1, 0x3

    :goto_2e
    monitor-exit v0

    return v1

    :goto_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_3 .. :try_end_31} :catchall_14

    throw v1
.end method

.method public z()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/ec;->aw:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/hms/ads/ec;->au:Ljava/util/Map;

    if-eqz v1, :cond_16

    const-string v2, "swipeDesc"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_17

    :catchall_14
    move-exception v1

    goto :goto_19

    :cond_16
    const/4 v1, 0x0

    :goto_17
    monitor-exit v0

    return-object v1

    :goto_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_14

    throw v1
.end method
