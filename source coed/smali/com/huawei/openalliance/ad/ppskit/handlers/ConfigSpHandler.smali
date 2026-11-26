###### Class com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler (com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler)
.class public Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;
.super Lcom/huawei/openalliance/ad/ppskit/handlers/h;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/jw;


# static fields
.field private static final t:Ljava/lang/String; = "ConfigSp"

.field private static final u:[B

.field private static v:Lcom/huawei/openalliance/ad/ppskit/jw;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->u:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;-><init>(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->bl()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->bm()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->bn()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->bo()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->bp()V

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object p0

    return-object p0
.end method

.method private static b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->u:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->v:Lcom/huawei/openalliance/ad/ppskit/jw;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->v:Lcom/huawei/openalliance/ad/ppskit/jw;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->v:Lcom/huawei/openalliance/ad/ppskit/jw;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method private b(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$2;

    invoke-direct {v0, p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method private bl()V
    .registers 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->a(Z)V

    return-void
.end method

.method private bm()V
    .registers 10

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->a(Landroid/content/SharedPreferences;)Z

    move-result v2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a()Ljava/lang/String;

    move-result-object v3

    const-string v4, "need reload openShowSceneList: %s"

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object v5, v7, v8

    invoke-static {v3, v4, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->m:Ljava/util/ArrayList;

    if-eqz v3, :cond_24

    if-eqz v2, :cond_72

    :cond_24
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a()Ljava/lang/String;

    move-result-object v2

    const-string v3, "reload openShowSceneList"

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->m:Ljava/util/ArrayList;
    :try_end_34
    .catchall {:try_start_3 .. :try_end_34} :catchall_74

    :try_start_34
    new-instance v2, Lorg/json/JSONArray;

    const-string v3, "tv_ad_open_show_scene"

    const-string v4, "[]"

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    :goto_42
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_72

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->m:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->getInt(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_55
    .catchall {:try_start_34 .. :try_end_55} :catchall_58

    add-int/lit8 v1, v1, 0x1

    goto :goto_42

    :catchall_58
    move-exception v1

    :try_start_59
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a()Ljava/lang/String;

    move-result-object v2

    const-string v3, "reload openShowSceneList err: %s"

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    new-array v5, v6, [Ljava/lang/Object;

    aput-object v4, v5, v8

    invoke-static {v2, v3, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v2, 0x6

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V

    :cond_72
    monitor-exit v0

    return-void

    :catchall_74
    move-exception v1

    monitor-exit v0
    :try_end_76
    .catchall {:try_start_59 .. :try_end_76} :catchall_74

    throw v1
.end method

.method private bn()V
    .registers 10

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->a(Landroid/content/SharedPreferences;)Z

    move-result v2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a()Ljava/lang/String;

    move-result-object v3

    const-string v4, "need reload showPlayModeList: %s"

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object v5, v7, v8

    invoke-static {v3, v4, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->n:Ljava/util/ArrayList;

    if-eqz v3, :cond_24

    if-eqz v2, :cond_72

    :cond_24
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a()Ljava/lang/String;

    move-result-object v2

    const-string v3, "reload showPlayModeList"

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->n:Ljava/util/ArrayList;
    :try_end_34
    .catchall {:try_start_3 .. :try_end_34} :catchall_74

    :try_start_34
    new-instance v2, Lorg/json/JSONArray;

    const-string v3, "tv_ad_show_play_mode"

    const-string v4, "[]"

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    :goto_42
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_72

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->n:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->getInt(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_55
    .catchall {:try_start_34 .. :try_end_55} :catchall_58

    add-int/lit8 v1, v1, 0x1

    goto :goto_42

    :catchall_58
    move-exception v1

    :try_start_59
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a()Ljava/lang/String;

    move-result-object v2

    const-string v3, "reload showPlayModeList err: %s"

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    new-array v5, v6, [Ljava/lang/Object;

    aput-object v4, v5, v8

    invoke-static {v2, v3, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v2, 0x6

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V

    :cond_72
    monitor-exit v0

    return-void

    :catchall_74
    move-exception v1

    monitor-exit v0
    :try_end_76
    .catchall {:try_start_59 .. :try_end_76} :catchall_74

    throw v1
.end method

.method private bo()V
    .registers 10

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->a(Landroid/content/SharedPreferences;)Z

    move-result v2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a()Ljava/lang/String;

    move-result-object v3

    const-string v4, "need reload adShowBrandList: %s"

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object v5, v7, v8

    invoke-static {v3, v4, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->o:Ljava/util/ArrayList;

    if-eqz v3, :cond_24

    if-eqz v2, :cond_6e

    :cond_24
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a()Ljava/lang/String;

    move-result-object v2

    const-string v3, "reload adShowBrandList"

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->o:Ljava/util/ArrayList;
    :try_end_34
    .catchall {:try_start_3 .. :try_end_34} :catchall_70

    :try_start_34
    new-instance v2, Lorg/json/JSONArray;

    const-string v3, "tv_ad_show_brand_list"

    const-string v4, "[]"

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    :goto_42
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_6e

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->o:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_51
    .catchall {:try_start_34 .. :try_end_51} :catchall_54

    add-int/lit8 v1, v1, 0x1

    goto :goto_42

    :catchall_54
    move-exception v1

    :try_start_55
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a()Ljava/lang/String;

    move-result-object v2

    const-string v3, "reload adShowBrandList err: %s"

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    new-array v5, v6, [Ljava/lang/Object;

    aput-object v4, v5, v8

    invoke-static {v2, v3, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v2, 0x6

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V

    :cond_6e
    monitor-exit v0

    return-void

    :catchall_70
    move-exception v1

    monitor-exit v0
    :try_end_72
    .catchall {:try_start_55 .. :try_end_72} :catchall_70

    throw v1
.end method

.method private bp()V
    .registers 10

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->a(Landroid/content/SharedPreferences;)Z

    move-result v2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a()Ljava/lang/String;

    move-result-object v3

    const-string v4, "need reload tvFailedList: %s"

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object v5, v7, v8

    invoke-static {v3, v4, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->p:Ljava/util/ArrayList;

    if-eqz v3, :cond_24

    if-eqz v2, :cond_7c

    :cond_24
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a()Ljava/lang/String;

    move-result-object v2

    const-string v3, "reload tvFailedList"

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->p:Ljava/util/ArrayList;
    :try_end_34
    .catchall {:try_start_3 .. :try_end_34} :catchall_7e

    :try_start_34
    new-instance v2, Lorg/json/JSONArray;

    const-string v3, "tv_filed_infos"

    const-string v4, "[]"

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->q:Lorg/json/JSONArray;

    const/4 v1, 0x0

    :goto_44
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->q:Lorg/json/JSONArray;

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_7c

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->p:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->q:Lorg/json/JSONArray;

    invoke-virtual {v3, v1}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-class v4, Lcom/huawei/openalliance/ad/ppskit/beans/inner/TvAdFailedInfo;

    new-array v5, v8, [Ljava/lang/Class;

    invoke-static {v3, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_5f
    .catchall {:try_start_34 .. :try_end_5f} :catchall_62

    add-int/lit8 v1, v1, 0x1

    goto :goto_44

    :catchall_62
    move-exception v1

    :try_start_63
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a()Ljava/lang/String;

    move-result-object v2

    const-string v3, "reload adShowBrandList err: %s"

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    new-array v5, v6, [Ljava/lang/Object;

    aput-object v4, v5, v8

    invoke-static {v2, v3, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v2, 0x6

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V

    :cond_7c
    monitor-exit v0

    return-void

    :catchall_7e
    move-exception v1

    monitor-exit v0
    :try_end_80
    .catchall {:try_start_63 .. :try_end_80} :catchall_7e

    throw v1
.end method

.method private bq()I
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e()Ljava/util/Map;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v1

    if-nez v1, :cond_1e

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->l:Ljava/util/Map;

    const-string v2, "learnPeriod"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_1f

    :catchall_1c
    move-exception v1

    goto :goto_32

    :cond_1e
    const/4 v1, 0x0

    :goto_1f
    if-eqz v1, :cond_2e

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-gtz v2, :cond_28

    goto :goto_2e

    :cond_28
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    monitor-exit v0

    return v1

    :cond_2e
    :goto_2e
    const/16 v1, 0xa

    monitor-exit v0

    return v1

    :goto_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_3 .. :try_end_33} :catchall_1c

    throw v1
.end method

.method private w(Ljava/lang/String;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private x(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e()Ljava/util/Map;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v1

    if-nez v1, :cond_11

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_11
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public A()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "last_generate_oaid_key_pair_time"

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public B()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "exsplash_system_slogan"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public C()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "exsplash_horiz_system_slogan"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public D()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "exsplash_preload_interval"

    const/16 v3, 0x1e0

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

.method public E()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "dr1"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public F()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "dr2"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public G()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "dr3"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public H()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "dr4"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public I()Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "kit_exsplash_enable"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-ne v3, v1, :cond_11

    goto :goto_12

    :cond_11
    const/4 v3, 0x0

    :goto_12
    monitor-exit v0

    return v3

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw v1
.end method

.method public J()Ljava/lang/Long;
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "diskcache_valid_time"

    const-wide/16 v3, 0x1680

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_15
    move-exception v1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw v1
.end method

.method public K()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "LAST_USER_DETECT_INITIALIZATION_TIME"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public L()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "kit_daily_active_last_rpt_time"

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public M()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "current_user_id"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public N()Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "is_child_account"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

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

.method public O()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "bi_report_for_oaid"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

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

.method public P()Z
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "kit_analysis_enable"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v1, v0, :cond_f

    return v1

    :cond_f
    return v2
.end method

.method public Q()Ljava/lang/Integer;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "exsplash_polymer_support"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw v1
.end method

.method public R()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "exsplash_last_preload"

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public S()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "exsplash_delete_mode"

    const/4 v3, 0x2

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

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

.method public T()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "exsplash_cache_max_size"

    const-wide/16 v3, 0x12c

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public U()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "exsplash_cache_max_num"

    const/16 v3, 0x12c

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

.method public V()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "exsplash_cache_interval"

    const/16 v3, 0x3c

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

.method public W()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "exsplash_cache_amount"

    const/16 v3, 0xc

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

.method public X()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "exsplash_cache_last_time"

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public Y()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "exsplash_cache_times"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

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

.method public Z()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "exsplash_cache_date"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public a()Ljava/lang/String;
    .registers 2

    const-string v0, "ConfigSp"

    return-object v0
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 13

    invoke-static {p1, p2}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->f:[B

    monitor-enter v1

    :try_start_7
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    monitor-exit v1
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_97

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_92

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->j:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/jn;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jn;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/jn;->a(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v8

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->j:Landroid/content/Context;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/t;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ak;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->j:Landroid/content/Context;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig;->a()Ljava/lang/String;

    move-result-object v5

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig;->c()Ljava/lang/String;

    move-result-object v7

    move-object v6, p2

    invoke-interface/range {v3 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ak;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v3

    if-eqz v3, :cond_65

    const-string v3, "ConfigSp"

    const-string v4, "app: %s service name: %s original url: %s server url from grs: %s"

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig;->a()Ljava/lang/String;

    move-result-object v5

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig;->c()Ljava/lang/String;

    move-result-object v6

    invoke-static {v8}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x4

    new-array v9, v9, [Ljava/lang/Object;

    aput-object v5, v9, v2

    const/4 v5, 0x1

    aput-object v6, v9, v5

    const/4 v5, 0x2

    aput-object v7, v9, v5

    const/4 v5, 0x3

    aput-object v8, v9, v5

    invoke-static {v3, v4, v9}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_65
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_6d

    const/4 p1, 0x0

    return-object p1

    :cond_6d
    invoke-virtual {v1, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/jn;->b(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->f:[B

    monitor-enter v3

    :try_start_78
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e:Ljava/util/Map;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v3

    return-object v1

    :catchall_8e
    move-exception v0

    move-object p1, v0

    monitor-exit v3
    :try_end_91
    .catchall {:try_start_78 .. :try_end_91} :catchall_8e

    throw p1

    :cond_92
    move-object v6, p2

    invoke-direct {p0, p1, v6}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    :catchall_97
    move-exception v0

    move-object p1, v0

    :try_start_99
    monitor-exit v1
    :try_end_9a
    .catchall {:try_start_99 .. :try_end_9a} :catchall_97

    throw p1
.end method

.method public a(I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "exsplash_cache_times"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/TvAdFailedInfo;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    :cond_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->bp()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->p:Ljava/util/ArrayList;

    if-nez v0, :cond_11

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->p:Ljava/util/ArrayList;

    :cond_11
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->p:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->q:Lorg/json/JSONArray;

    if-nez v1, :cond_29

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->q:Lorg/json/JSONArray;

    :cond_29
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->q:Lorg/json/JSONArray;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/TvAdFailedInfo;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->q:Lorg/json/JSONArray;

    invoke-virtual {p1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "tv_filed_infos"

    invoke-virtual {p0, v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->d:[B

    monitor-enter v0

    :try_start_3
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->j:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;)[B

    move-result-object v1

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->a(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "lkl"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_24
    move-exception p1

    monitor-exit v0
    :try_end_26
    .catchall {:try_start_3 .. :try_end_26} :catchall_24

    throw p1
.end method

.method public a(Ljava/lang/Integer;)V
    .registers 5

    if-eqz p1, :cond_25

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-gtz v0, :cond_9

    goto :goto_25

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_c
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "disk_cache_size"

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_22
    move-exception p1

    monitor-exit v0
    :try_end_24
    .catchall {:try_start_c .. :try_end_24} :catchall_22

    throw p1

    :cond_25
    :goto_25
    return-void
.end method

.method public a(Ljava/lang/Long;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "diskcache_valid_time"

    invoke-virtual {p0, v1, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Long;)V

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    monitor-exit v0

    return-void

    :catchall_15
    move-exception p1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw p1
.end method

.method public a(Ljava/lang/String;Z)V
    .registers 11
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ApplySharedPref"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-eqz v1, :cond_20

    const-string v1, "ConfigSp"

    const-string v5, "updateServiceEnableApp packageName: %s enable: %s"

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    new-array v7, v3, [Ljava/lang/Object;

    aput-object p1, v7, v4

    aput-object v6, v7, v2

    invoke-static {v1, v5, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_20

    :catchall_1e
    move-exception p1

    goto :goto_8c

    :cond_20
    :goto_20
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v5, "service_enable_app_list"

    const-string v6, ""

    invoke-interface {v1, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-class v6, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$ServiceEnableAppList;

    new-array v7, v4, [Ljava/lang/Class;

    invoke-static {v5, v6, v7}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$ServiceEnableAppList;

    if-nez v5, :cond_3d

    new-instance v5, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$ServiceEnableAppList;

    invoke-direct {v5}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$ServiceEnableAppList;-><init>()V

    :cond_3d
    iget-object v6, v5, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$ServiceEnableAppList;->apps:Ljava/util/List;

    if-nez v6, :cond_48

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    iput-object v6, v5, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$ServiceEnableAppList;->apps:Ljava/util/List;

    :cond_48
    if-eqz p2, :cond_58

    iget-object p2, v5, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$ServiceEnableAppList;->apps:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_60

    iget-object p2, v5, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$ServiceEnableAppList;->apps:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_60

    :cond_58
    iget-object p2, v5, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$ServiceEnableAppList;->apps:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->w(Ljava/lang/String;)V

    :cond_60
    :goto_60
    const-string p1, "ConfigSp"

    const-string p2, "updateServiceEnableApp set size: %d content: %s"

    iget-object v6, v5, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$ServiceEnableAppList;->apps:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-object v7, v5, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$ServiceEnableAppList;->apps:Ljava/util/List;

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v6, v3, v4

    aput-object v7, v3, v2

    invoke-static {p1, p2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const-string v1, "service_enable_app_list"

    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :goto_8c
    monitor-exit v0
    :try_end_8d
    .catchall {:try_start_3 .. :try_end_8d} :catchall_1e

    throw p1
.end method

.method public a(J)Z
    .registers 10

    const-wide/16 v0, 0x0

    const/4 v2, 0x1

    cmp-long v3, p1, v0

    if-gtz v3, :cond_8

    return v2

    :cond_8
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->o()J

    move-result-wide v3

    const-wide/32 v5, 0xea60

    mul-long v3, v3, v5

    sub-long/2addr v0, p1

    cmp-long p1, v3, v0

    if-gtz p1, :cond_1b

    return v2

    :cond_1b
    const/4 p1, 0x0

    return p1
.end method

.method public a(Ljava/lang/String;)Z
    .registers 8

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->j:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_16

    return v2

    :cond_16
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->j:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_23

    return v2

    :cond_23
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_26
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "service_enable_app_list"

    const-string v5, ""

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "ConfigSp"

    const-string v5, "isAppEnabledPpsService - appList: %s"

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v3, v2, v1

    invoke-static {v4, v5, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$ServiceEnableAppList;

    new-array v4, v1, [Ljava/lang/Class;

    invoke-static {v3, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$ServiceEnableAppList;

    if-eqz v2, :cond_56

    iget-object v2, v2, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$ServiceEnableAppList;->apps:Ljava/util/List;

    if-nez v2, :cond_4e

    goto :goto_56

    :cond_4e
    invoke-interface {v2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    monitor-exit v0

    return p1

    :catchall_54
    move-exception p1

    goto :goto_58

    :cond_56
    :goto_56
    monitor-exit v0

    return v1

    :goto_58
    monitor-exit v0
    :try_end_59
    .catchall {:try_start_26 .. :try_end_59} :catchall_54

    throw p1
.end method

.method public aA()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "tv_cache_ad_trigger_times"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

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

.method public aB()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->d:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "lkl"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_17

    const/4 v1, 0x0

    goto :goto_2c

    :cond_17
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->j:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;)[B

    move-result-object v2

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->b(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object v1

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    :goto_2c
    monitor-exit v0

    return-object v1

    :catchall_2e
    move-exception v1

    monitor-exit v0
    :try_end_30
    .catchall {:try_start_3 .. :try_end_30} :catchall_2e

    throw v1
.end method

.method public aC()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "tv_launcher_package"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public aD()I
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e()Ljava/util/Map;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v2

    if-nez v2, :cond_1c

    const-string v2, "scheRefreshIntvl"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_1d

    :catchall_1a
    move-exception v1

    goto :goto_2f

    :cond_1c
    const/4 v1, 0x0

    :goto_1d
    if-eqz v1, :cond_2b

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-gez v2, :cond_26

    goto :goto_2b

    :cond_26
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_2d

    :cond_2b
    :goto_2b
    const/16 v1, 0x18

    :goto_2d
    monitor-exit v0

    return v1

    :goto_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_3 .. :try_end_30} :catchall_1a

    throw v1
.end method

.method public aE()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "last_ins_app_intvl"

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public aF()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "last_insappstask_time"

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public aG()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "consent_sync_intvl"

    const/16 v3, 0x18

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    int-to-long v1, v1

    const-wide/32 v3, 0x36ee80

    mul-long v1, v1, v3

    monitor-exit v0

    return-wide v1

    :catchall_17
    move-exception v1

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_17

    throw v1
.end method

.method public aH()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "sha256"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public aI()J
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    const-wide/16 v1, 0x96

    :try_start_5
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {p0, v4}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b(Z)Ljava/util/Map;

    move-result-object v4

    if-eqz v4, :cond_2b

    const-string v5, "rewardMaxData"

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_2b

    const-string v3, "rewardMaxData"

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;J)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    goto :goto_2b

    :catchall_29
    move-exception v1

    goto :goto_36

    :cond_2b
    :goto_2b
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    const-wide/32 v3, 0x100000

    mul-long v1, v1, v3

    monitor-exit v0

    return-wide v1

    :goto_36
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_5 .. :try_end_37} :catchall_29

    throw v1
.end method

.method public aJ()Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "support_sdk_server_gzip"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_12

    const/4 v3, 0x1

    :cond_12
    monitor-exit v0

    return v3

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw v1
.end method

.method public aK()J
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    const-string v1, "valityOfBrainSample"

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->x(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->h(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    if-eqz v1, :cond_26

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-gtz v6, :cond_1a

    goto :goto_26

    :cond_1a
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    const-wide/32 v3, 0x5265c00

    mul-long v1, v1, v3

    goto :goto_2b

    :catchall_24
    move-exception v1

    goto :goto_2d

    :cond_26
    :goto_26
    const-wide v1, 0x1cf7c5800L

    :goto_2b
    monitor-exit v0

    return-wide v1

    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_3 .. :try_end_2e} :catchall_24

    throw v1
.end method

.method public aL()I
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    const-string v1, "eptS"

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->x(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "0"

    invoke-static {v2, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    monitor-exit v0

    return v1

    :catchall_13
    move-exception v1

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw v1
.end method

.method public aM()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "privacy_version"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public aN()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "account_info_last_query_time"

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public aO()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    const-string v1, "groupIdWhiteList"

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->x(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw v1
.end method

.method public aP()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    const-string v1, "0"

    const-string v2, "clctPoi"

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->x(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    monitor-exit v0

    return v1

    :catchall_13
    move-exception v1

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw v1
.end method

.method public aQ()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    const-string v1, "maxDbSize"

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->x(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_23

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-gtz v2, :cond_16

    goto :goto_23

    :cond_16
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-long v1, v1

    const-wide/32 v3, 0x100000

    mul-long v1, v1, v3

    goto :goto_26

    :catchall_21
    move-exception v1

    goto :goto_28

    :cond_23
    :goto_23
    const-wide/32 v1, 0xc800000

    :goto_26
    monitor-exit v0

    return-wide v1

    :goto_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_3 .. :try_end_29} :catchall_21

    throw v1
.end method

.method public aR()Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    const-string v1, "1"

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "analysisSwitch"

    const-string v4, "0"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    monitor-exit v0

    return v1

    :catchall_17
    move-exception v1

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_17

    throw v1
.end method

.method public aS()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    const-string v1, "1"

    const-string v2, "enableBrain"

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->x(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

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

.method public aT()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e()Ljava/util/Map;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v1

    if-nez v1, :cond_1e

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->l:Ljava/util/Map;

    const-string v2, "mvConfidenceThreshold"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_1f

    :catchall_1c
    move-exception v1

    goto :goto_3a

    :cond_1e
    const/4 v1, 0x0

    :goto_1f
    if-eqz v1, :cond_36

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ltz v2, :cond_36

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/16 v3, 0x64

    if-le v2, v3, :cond_30

    goto :goto_36

    :cond_30
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    monitor-exit v0

    return v1

    :cond_36
    :goto_36
    const/16 v1, 0x50

    monitor-exit v0

    return v1

    :goto_3a
    monitor-exit v0
    :try_end_3b
    .catchall {:try_start_3 .. :try_end_3b} :catchall_1c

    throw v1
.end method

.method public aU()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e()Ljava/util/Map;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v2

    if-nez v2, :cond_19

    const-string v2, "appTrackTvWhitePkgs"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    :goto_15
    monitor-exit v0

    return-object v1

    :catchall_17
    move-exception v1

    goto :goto_1c

    :cond_19
    const-string v1, ""

    goto :goto_15

    :goto_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_17

    throw v1
.end method

.method public aV()J
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    const-string v1, "oaidWkIntvl"

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->x(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->h(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    if-eqz v1, :cond_26

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-gtz v6, :cond_1a

    goto :goto_26

    :cond_1a
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    const-wide/32 v3, 0x36ee80

    mul-long v1, v1, v3

    goto :goto_29

    :catchall_24
    move-exception v1

    goto :goto_2b

    :cond_26
    :goto_26
    const-wide/32 v1, 0x5265c00

    :goto_29
    monitor-exit v0

    return-wide v1

    :goto_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_24

    throw v1
.end method

.method public aW()J
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    const-string v1, "oaidRfhIntrvl"

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->x(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->h(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    if-eqz v1, :cond_26

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-gtz v6, :cond_1a

    goto :goto_26

    :cond_1a
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    const-wide/32 v3, 0xea60

    mul-long v1, v1, v3

    goto :goto_29

    :catchall_24
    move-exception v1

    goto :goto_2b

    :cond_26
    :goto_26
    const-wide/32 v1, 0x1b7740

    :goto_29
    monitor-exit v0

    return-wide v1

    :goto_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_24

    throw v1
.end method

.method public aX()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    const-string v1, "wx1958092de846ff5b"

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b(Z)Ljava/util/Map;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v2

    if-nez v2, :cond_1d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->l:Ljava/util/Map;

    const-string v2, "wxHmsId"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    goto :goto_1d

    :catchall_1b
    move-exception v1

    goto :goto_27

    :cond_1d
    :goto_1d
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_25

    const-string v1, "wx1958092de846ff5b"

    :cond_25
    monitor-exit v0

    return-object v1

    :goto_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_1b

    throw v1
.end method

.method public aY()Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e()Ljava/util/Map;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_20

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->l:Ljava/util/Map;

    const-string v3, "adsKitTrack"

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/4 v3, 0x1

    invoke-static {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->b(Ljava/lang/String;I)I

    move-result v1

    if-nez v1, :cond_20

    const/4 v2, 0x1

    :cond_20
    monitor-exit v0

    return v2

    :catchall_22
    move-exception v1

    monitor-exit v0
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_22

    throw v1
.end method

.method public aZ()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "last_cnt_provider_time"

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public aa()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "exsplash_cache_app_num"

    const/4 v3, 0x5

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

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

.method public ab()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "exsplash_cache_mode"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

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

.method public ac()J
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    const-wide/32 v1, 0x927c0

    :try_start_6
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e()Ljava/util/Map;

    move-result-object v2

    if-eqz v2, :cond_41

    const-string v3, "cacheRefreshIntvl"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_41

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->l:Ljava/util/Map;

    const-string v3, "cacheRefreshIntvl"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->h(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v2

    if-eqz v2, :cond_41

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-lez v7, :cond_41

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    mul-long v1, v1, v3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    goto :goto_41

    :catchall_3f
    move-exception v1

    goto :goto_47

    :cond_41
    :goto_41
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :goto_47
    monitor-exit v0
    :try_end_48
    .catchall {:try_start_6 .. :try_end_48} :catchall_3f

    throw v1
.end method

.method public ad()F
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    const v1, 0x3e3851ec    # 0.18f

    :try_start_6
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e()Ljava/util/Map;

    move-result-object v2

    if-eqz v2, :cond_2d

    const-string v3, "wisScreenMaxVol"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_2d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->l:Ljava/util/Map;

    const-string v2, "wisScreenMaxVol"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    goto :goto_2d

    :catchall_2b
    move-exception v1

    goto :goto_33

    :cond_2d
    :goto_2d
    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    monitor-exit v0

    return v1

    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_6 .. :try_end_34} :catchall_2b

    throw v1
.end method

.method public ae()Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e()Ljava/util/Map;

    move-result-object v2

    if-eqz v2, :cond_28

    const-string v3, "wisSplashEnable"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_28

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->l:Ljava/util/Map;

    const-string v2, "wisSplashEnable"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    goto :goto_28

    :catchall_26
    move-exception v1

    goto :goto_2e

    :cond_28
    :goto_28
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    monitor-exit v0

    return v1

    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_3 .. :try_end_2f} :catchall_26

    throw v1
.end method

.method public af()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    const/16 v1, 0xbb8

    :try_start_5
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e()Ljava/util/Map;

    move-result-object v2

    if-eqz v2, :cond_2c

    const-string v3, "wisDisplayTimeDelay"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_2c

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->l:Ljava/util/Map;

    const-string v2, "wisDisplayTimeDelay"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_2c

    :catchall_2a
    move-exception v1

    goto :goto_32

    :cond_2c
    :goto_2c
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    monitor-exit v0

    return v1

    :goto_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_5 .. :try_end_33} :catchall_2a

    throw v1
.end method

.method public ag()J
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e()Ljava/util/Map;

    move-result-object v1

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_29

    const-string v4, "userDetectReleaseDelayMills"

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_29

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->l:Ljava/util/Map;

    const-string v4, "userDetectReleaseDelayMills"

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;J)J

    move-result-wide v4

    const-wide/32 v6, 0xea60

    mul-long v4, v4, v6

    goto :goto_2a

    :catchall_27
    move-exception v1

    goto :goto_33

    :cond_29
    move-wide v4, v2

    :goto_2a
    cmp-long v1, v4, v2

    if-gtz v1, :cond_31

    const-wide/32 v4, 0x493e0

    :cond_31
    monitor-exit v0

    return-wide v4

    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_3 .. :try_end_34} :catchall_27

    throw v1
.end method

.method public ah()Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "user_detect_history"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-class v2, Ljava/util/List;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    monitor-exit v0

    return-object v1

    :catchall_21
    move-exception v1

    monitor-exit v0
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_21

    throw v1
.end method

.method public ai()I
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    const/16 v1, 0x1e

    :try_start_5
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e()Ljava/util/Map;

    move-result-object v3

    if-eqz v3, :cond_32

    const-string v4, "kitConfigRandom"

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_32

    const-string v2, "kitConfigRandom"

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_2e

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-gtz v3, :cond_32

    goto :goto_2e

    :catchall_2c
    move-exception v1

    goto :goto_38

    :cond_2e
    :goto_2e
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    :cond_32
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    monitor-exit v0

    return v1

    :goto_38
    monitor-exit v0
    :try_end_39
    .catchall {:try_start_5 .. :try_end_39} :catchall_2c

    throw v1
.end method

.method public aj()I
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    const/16 v1, 0x46

    :try_start_5
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e()Ljava/util/Map;

    move-result-object v3

    if-eqz v3, :cond_32

    const-string v4, "tvMaxSoundPercent"

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_32

    const-string v2, "tvMaxSoundPercent"

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_2e

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-gtz v3, :cond_32

    goto :goto_2e

    :catchall_2c
    move-exception v1

    goto :goto_38

    :cond_2e
    :goto_2e
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    :cond_32
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    monitor-exit v0

    return v1

    :goto_38
    monitor-exit v0
    :try_end_39
    .catchall {:try_start_5 .. :try_end_39} :catchall_2c

    throw v1
.end method

.method public ak()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "rtDevCntLastTime"

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public al()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "systemInstallApp"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public am()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "marketInstallApp"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public an()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "thirdInstallApp"

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public ao()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "marketInstallTime"

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public ap()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "lastStwichTime"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public aq()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "exsplash_unique_id"

    const-string v3, "exsplash_unique_id"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public ar()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "exsplash_current_package"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public as()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "exsplash_discrete_range"

    const/16 v3, 0x3c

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

.method public at()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "tv_allow_ad_skip_time"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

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

.method public au()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "tv_cache_ad_one_day_times"

    const/16 v3, 0xc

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

.method public av()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "tv_cache_ad_interval"

    const/16 v3, 0x3c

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

.method public aw()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "wis_screen_pkg_name"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public ax()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "wis_screen_slot_id"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public ay()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "tv_cache_ad_date"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public az()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "tv_cache_ad_trigger_last_time"

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public b(I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "tv_cache_ad_trigger_times"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public b(J)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "oaid_disable_collection_changes"

    invoke-interface {v1, v2, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_15
    move-exception p1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw p1
.end method

.method public b(Ljava/lang/Integer;)V
    .registers 5

    if-eqz p1, :cond_1f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_5
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "exsplash_preload_interval"

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_1c
    move-exception p1

    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_5 .. :try_end_1e} :catchall_1c

    throw p1

    :cond_1f
    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "exsplash_system_slogan"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public ba()I
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e()Ljava/util/Map;

    move-result-object v1

    if-eqz v1, :cond_2e

    const-string v2, "cntProviderIntvl"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_2e

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->l:Ljava/util/Map;

    const-string v2, "cntProviderIntvl"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_2e

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ltz v2, :cond_2e

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_2f

    :catchall_2c
    move-exception v1

    goto :goto_31

    :cond_2e
    const/4 v1, 0x0

    :goto_2f
    monitor-exit v0

    return v1

    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_3 .. :try_end_32} :catchall_2c

    throw v1
.end method

.method public bb()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "preloadMode"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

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

.method public bc()Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "preloadSchedule"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1a

    const/4 v1, 0x0

    monitor-exit v0

    return-object v1

    :catchall_18
    move-exception v1

    goto :goto_2c

    :cond_1a
    const-class v2, Ljava/util/List;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    monitor-exit v0

    return-object v1

    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_3 .. :try_end_2d} :catchall_18

    throw v1
.end method

.method public bd()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "preloadRandom"

    const/16 v3, 0x3c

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

.method public be()I
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e()Ljava/util/Map;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v1

    if-nez v1, :cond_1e

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->l:Ljava/util/Map;

    const-string v2, "plInterval"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_1f

    :catchall_1c
    move-exception v1

    goto :goto_32

    :cond_1e
    const/4 v1, 0x0

    :goto_1f
    if-eqz v1, :cond_2e

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-gtz v2, :cond_28

    goto :goto_2e

    :cond_28
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    monitor-exit v0

    return v1

    :cond_2e
    :goto_2e
    const/16 v1, 0xf0

    monitor-exit v0

    return v1

    :goto_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_3 .. :try_end_33} :catchall_1c

    throw v1
.end method

.method public bf()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e()Ljava/util/Map;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v1

    if-nez v1, :cond_1e

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->l:Ljava/util/Map;

    const-string v2, "activeUsrLmt"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_1f

    :catchall_1c
    move-exception v1

    goto :goto_49

    :cond_1e
    const/4 v1, 0x0

    :goto_1f
    if-eqz v1, :cond_27

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-gez v2, :cond_2d

    :cond_27
    const/16 v1, 0x3c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :cond_2d
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-nez v2, :cond_38

    :cond_33
    :goto_33
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_47

    :cond_38
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->bq()I

    move-result v2

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ge v3, v2, :cond_33

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_33

    :goto_47
    monitor-exit v0

    return v1

    :goto_49
    monitor-exit v0
    :try_end_4a
    .catchall {:try_start_3 .. :try_end_4a} :catchall_1c

    throw v1
.end method

.method public bg()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e()Ljava/util/Map;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v1

    if-nez v1, :cond_1a

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->l:Ljava/util/Map;

    const-string v2, "privacyCenterPath"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    goto :goto_1b

    :catchall_18
    move-exception v1

    goto :goto_1d

    :cond_1a
    const/4 v1, 0x0

    :goto_1b
    monitor-exit v0

    return-object v1

    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_18

    throw v1
.end method

.method public bh()Ljava/util/HashSet;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "eventTypeBlackList"

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    check-cast v1, Ljava/util/HashSet;

    monitor-exit v0

    return-object v1

    :catchall_16
    move-exception v1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw v1
.end method

.method public bi()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e()Ljava/util/Map;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v1

    const-wide/16 v2, 0xc8

    if-nez v1, :cond_20

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->l:Ljava/util/Map;

    const-string v4, "dsTimeout"

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;J)J

    move-result-wide v2

    goto :goto_20

    :catchall_1e
    move-exception v1

    goto :goto_22

    :cond_20
    :goto_20
    monitor-exit v0

    return-wide v2

    :goto_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_1e

    throw v1
.end method

.method public bj()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e()Ljava/util/Map;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v1

    const/16 v2, 0xa

    if-nez v1, :cond_20

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->l:Ljava/util/Map;

    const-string v3, "dsIntvl"

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->c(Ljava/lang/String;I)I

    move-result v2

    goto :goto_20

    :catchall_1e
    move-exception v1

    goto :goto_22

    :cond_20
    :goto_20
    monitor-exit v0

    return v2

    :goto_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_1e

    throw v1
.end method

.method public bk()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e()Ljava/util/Map;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v1

    if-nez v1, :cond_21

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->l:Ljava/util/Map;

    const-string v2, "openInsList"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "1"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    monitor-exit v0

    return v1

    :catchall_1f
    move-exception v1

    goto :goto_24

    :cond_21
    const/4 v1, 0x0

    monitor-exit v0

    return v1

    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_1f

    throw v1
.end method

.method public c(I)I
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e()Ljava/util/Map;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_12

    :cond_e
    :goto_e
    monitor-exit v0

    return v2

    :catchall_10
    move-exception p1

    goto :goto_5e

    :cond_12
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->l:Ljava/util/Map;

    const-string v3, "plLmt"

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_23

    goto :goto_e

    :cond_23
    const-string v3, ","

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a([Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e

    array-length v3, v1

    const/4 v4, 0x2

    if-ge v3, v4, :cond_34

    goto :goto_e

    :cond_34
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v5, 0x3

    if-ne v5, p1, :cond_42

    aget-object p1, v1, v2

    :goto_3d
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_4f

    :cond_42
    if-ne v4, p1, :cond_48

    const/4 p1, 0x0

    aget-object p1, v1, p1

    goto :goto_3d

    :cond_48
    const-string p1, "ConfigSp"

    const-string v1, "unknown trigger source"

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_4f
    if-eqz v3, :cond_e

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-gtz p1, :cond_58

    goto :goto_e

    :cond_58
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result p1

    monitor-exit v0

    return p1

    :goto_5e
    monitor-exit v0
    :try_end_5f
    .catchall {:try_start_3 .. :try_end_5f} :catchall_10

    throw p1
.end method

.method public c(J)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "origin_hms_version_code"

    invoke-interface {v1, v2, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_15
    move-exception p1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw p1
.end method

.method public c(Ljava/lang/Integer;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    if-eqz p1, :cond_2c

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eqz v2, :cond_1f

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x1

    if-ne v3, v2, :cond_1b

    goto :goto_1f

    :cond_1b
    const/4 p1, 0x0

    goto :goto_23

    :catchall_1d
    move-exception p1

    goto :goto_2e

    :cond_1f
    :goto_1f
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    :goto_23
    const-string v2, "exsplash_polymer_support"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_2c
    monitor-exit v0

    return-void

    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_3 .. :try_end_2f} :catchall_1d

    throw p1
.end method

.method public c(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "exsplash_horiz_system_slogan"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public c(Z)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "is_child_account"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public d()J
    .registers 3

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->d()J

    move-result-wide v0

    return-wide v0
.end method

.method public d(J)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "last_clean_disk_time"

    invoke-interface {v1, v2, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public d(Ljava/lang/Integer;)V
    .registers 6

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_6
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_1f

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_23

    goto :goto_1f

    :catchall_1d
    move-exception p1

    goto :goto_2e

    :cond_1f
    :goto_1f
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :cond_23
    const-string p1, "exsplash_delete_mode"

    invoke-interface {v1, p1, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_6 .. :try_end_2f} :catchall_1d

    throw p1
.end method

.method public d(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "LAST_USER_DETECT_INITIALIZATION_TIME"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public e(J)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "last_detect_sys_integrity_time"

    invoke-interface {v1, v2, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public e(Ljava/lang/Integer;)V
    .registers 7

    if-eqz p1, :cond_27

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-gtz v0, :cond_9

    goto :goto_27

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_c
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "exsplash_cache_max_size"

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    int-to-long v3, p1

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_24
    move-exception p1

    monitor-exit v0
    :try_end_26
    .catchall {:try_start_c .. :try_end_26} :catchall_24

    throw p1

    :cond_27
    :goto_27
    return-void
.end method

.method public e(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "current_user_id"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public f()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "kit_config_refresh_interval"

    const/16 v3, 0x168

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

.method public f(J)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "last_generate_oaid_key_pair_time"

    invoke-interface {v1, v2, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public f(Ljava/lang/Integer;)V
    .registers 5

    if-eqz p1, :cond_26

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-gtz v0, :cond_9

    goto :goto_26

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_c
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "exsplash_cache_max_num"

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_23
    move-exception p1

    monitor-exit v0
    :try_end_25
    .catchall {:try_start_c .. :try_end_25} :catchall_23

    throw p1

    :cond_26
    :goto_26
    return-void
.end method

.method public f(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "exsplash_cache_date"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public g()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "kit_config_refresh_last_time"

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public g(J)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "kit_daily_active_last_rpt_time"

    invoke-interface {v1, v2, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public g(Ljava/lang/Integer;)V
    .registers 5

    if-eqz p1, :cond_26

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-gez v0, :cond_9

    goto :goto_26

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_c
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "exsplash_cache_interval"

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_23
    move-exception p1

    monitor-exit v0
    :try_end_25
    .catchall {:try_start_c .. :try_end_25} :catchall_23

    throw p1

    :cond_26
    :goto_26
    return-void
.end method

.method public g(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "user_detect_history"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_15
    move-exception p1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw p1
.end method

.method public h(J)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "exsplash_last_preload"

    invoke-interface {v1, v2, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public h(Ljava/lang/Integer;)V
    .registers 5

    if-eqz p1, :cond_26

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-gtz v0, :cond_9

    goto :goto_26

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_c
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "exsplash_cache_amount"

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_23
    move-exception p1

    monitor-exit v0
    :try_end_25
    .catchall {:try_start_c .. :try_end_25} :catchall_23

    throw p1

    :cond_26
    :goto_26
    return-void
.end method

.method public h(Ljava/lang/String;)V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "user_detect_history"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-class v2, Ljava/util/List;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-nez v2, :cond_2b

    invoke-interface {v1, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_2b

    :catchall_29
    move-exception p1

    goto :goto_41

    :cond_2b
    :goto_2b
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v2, "user_detect_history"

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :goto_41
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_3 .. :try_end_42} :catchall_29

    throw p1
.end method

.method public h()Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->k:Z

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e()Ljava/util/Map;

    move-result-object v2

    if-eqz v2, :cond_3b

    const-string v3, "clctWifi"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_3b

    const-string v3, "0"

    const-string v4, "clctWifi"

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_28

    const/4 v1, 0x0

    monitor-exit v0

    return v1

    :catchall_26
    move-exception v1

    goto :goto_3d

    :cond_28
    const-string v3, "1"

    const-string v4, "clctWifi"

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v3, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3b

    const/4 v1, 0x1

    monitor-exit v0

    return v1

    :cond_3b
    monitor-exit v0

    return v1

    :goto_3d
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_3 .. :try_end_3e} :catchall_26

    throw v1
.end method

.method public i(J)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "exsplash_cache_last_time"

    invoke-interface {v1, v2, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public i(Ljava/lang/Integer;)V
    .registers 5

    if-eqz p1, :cond_26

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-gtz v0, :cond_9

    goto :goto_26

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_c
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "exsplash_cache_app_num"

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_23
    move-exception p1

    monitor-exit v0
    :try_end_25
    .catchall {:try_start_c .. :try_end_25} :catchall_23

    throw p1

    :cond_26
    :goto_26
    return-void
.end method

.method public i(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "systemInstallApp"

    invoke-virtual {p0, v1, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    monitor-exit v0

    return-void

    :catchall_15
    move-exception p1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw p1
.end method

.method public i()Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->k:Z

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e()Ljava/util/Map;

    move-result-object v2

    if-eqz v2, :cond_3b

    const-string v3, "clctDyncData"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_3b

    const-string v3, "0"

    const-string v4, "clctDyncData"

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_28

    const/4 v1, 0x0

    monitor-exit v0

    return v1

    :catchall_26
    move-exception v1

    goto :goto_3d

    :cond_28
    const-string v3, "1"

    const-string v4, "clctDyncData"

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v3, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3b

    const/4 v1, 0x1

    monitor-exit v0

    return v1

    :cond_3b
    monitor-exit v0

    return v1

    :goto_3d
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_3 .. :try_end_3e} :catchall_26

    throw v1
.end method

.method public j(J)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "rtDevCntLastTime"

    invoke-interface {v1, v2, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_15
    move-exception p1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw p1
.end method

.method public j(Ljava/lang/Integer;)V
    .registers 6

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_6
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v1, :cond_24

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x1

    if-eq v2, v1, :cond_24

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, 0x3

    if-eq v3, v1, :cond_24

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, 0x2

    if-ne v3, v1, :cond_28

    goto :goto_24

    :catchall_22
    move-exception p1

    goto :goto_3b

    :cond_24
    :goto_24
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    :cond_28
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "exsplash_cache_mode"

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :goto_3b
    monitor-exit v0
    :try_end_3c
    .catchall {:try_start_6 .. :try_end_3c} :catchall_22

    throw p1
.end method

.method public j(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "marketInstallApp"

    invoke-virtual {p0, v1, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    monitor-exit v0

    return-void

    :catchall_15
    move-exception p1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw p1
.end method

.method public j()Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->k:Z

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e()Ljava/util/Map;

    move-result-object v2

    if-eqz v2, :cond_3b

    const-string v3, "clctStatData"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_3b

    const-string v3, "0"

    const-string v4, "clctStatData"

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_28

    const/4 v1, 0x0

    monitor-exit v0

    return v1

    :catchall_26
    move-exception v1

    goto :goto_3d

    :cond_28
    const-string v3, "1"

    const-string v4, "clctStatData"

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v3, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3b

    const/4 v1, 0x1

    monitor-exit v0

    return v1

    :cond_3b
    monitor-exit v0

    return v1

    :goto_3d
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_3 .. :try_end_3e} :catchall_26

    throw v1
.end method

.method public k(J)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "thirdInstallApp"

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, v1, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Long;)V

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    monitor-exit v0

    return-void

    :catchall_19
    move-exception p1

    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_19

    throw p1
.end method

.method public k(Ljava/lang/Integer;)V
    .registers 5

    if-eqz p1, :cond_26

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-gtz v0, :cond_9

    goto :goto_26

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_c
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "exsplash_discrete_range"

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_23
    move-exception p1

    monitor-exit v0
    :try_end_25
    .catchall {:try_start_c .. :try_end_25} :catchall_23

    throw p1

    :cond_26
    :goto_26
    return-void
.end method

.method public k(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "lastStwichTime"

    invoke-virtual {p0, v1, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    monitor-exit v0

    return-void

    :catchall_15
    move-exception p1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw p1
.end method

.method public k()Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e()Ljava/util/Map;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_35

    const-string v3, "appDataClct"

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_35

    const-string v3, "0"

    const-string v4, "appDataClct"

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_27

    const/4 v1, 0x0

    monitor-exit v0

    return v1

    :catchall_25
    move-exception v1

    goto :goto_37

    :cond_27
    const-string v3, "1"

    const-string v4, "appDataClct"

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v3, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    :cond_35
    monitor-exit v0

    return v2

    :goto_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_3 .. :try_end_38} :catchall_25

    throw v1
.end method

.method public l(J)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "marketInstallTime"

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, v1, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Long;)V

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    monitor-exit v0

    return-void

    :catchall_19
    move-exception p1

    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_19

    throw p1
.end method

.method public l(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "exsplash_unique_id"

    invoke-virtual {p0, v1, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    monitor-exit v0

    return-void

    :catchall_15
    move-exception p1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw p1
.end method

.method public l()Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->k:Z

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e()Ljava/util/Map;

    move-result-object v2

    if-eqz v2, :cond_3b

    const-string v3, "locClctSwitch"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_3b

    const-string v3, "0"

    const-string v4, "locClctSwitch"

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_28

    const/4 v1, 0x0

    monitor-exit v0

    return v1

    :catchall_26
    move-exception v1

    goto :goto_3d

    :cond_28
    const-string v3, "1"

    const-string v4, "locClctSwitch"

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v3, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3b

    const/4 v1, 0x1

    monitor-exit v0

    return v1

    :cond_3b
    monitor-exit v0

    return v1

    :goto_3d
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_3 .. :try_end_3e} :catchall_26

    throw v1
.end method

.method public l(Ljava/lang/Integer;)Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->bm()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->m:Ljava/util/ArrayList;

    if-eqz v1, :cond_12

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p1

    monitor-exit v0

    return p1

    :catchall_10
    move-exception p1

    goto :goto_15

    :cond_12
    monitor-exit v0

    const/4 p1, 0x0

    return p1

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_10

    throw p1
.end method

.method public m(J)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "tv_cache_ad_trigger_last_time"

    invoke-interface {v1, v2, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public m(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "exsplash_current_package"

    invoke-virtual {p0, v1, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    monitor-exit v0

    return-void

    :catchall_15
    move-exception p1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw p1
.end method

.method public m()Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "app_usage_report"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-ne v3, v1, :cond_11

    goto :goto_12

    :cond_11
    const/4 v3, 0x0

    :goto_12
    monitor-exit v0

    return v3

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw v1
.end method

.method public m(Ljava/lang/Integer;)Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->bn()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->n:Ljava/util/ArrayList;

    if-eqz v1, :cond_12

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p1

    monitor-exit v0

    return p1

    :catchall_10
    move-exception p1

    goto :goto_15

    :cond_12
    monitor-exit v0

    const/4 p1, 0x0

    return p1

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_10

    throw p1
.end method

.method public n()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "app_usage_collect"

    const/4 v3, 0x2

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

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

.method public n(J)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "last_ins_app_intvl"

    invoke-interface {v1, v2, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public n(Ljava/lang/String;)Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->i:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->r:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SleepLightAllowPkgList;

    if-eqz v1, :cond_f

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SleepLightAllowPkgList;->b(Ljava/lang/String;)Z

    move-result p1

    monitor-exit v0

    return p1

    :catchall_d
    move-exception p1

    goto :goto_12

    :cond_f
    monitor-exit v0

    const/4 p1, 0x0

    return p1

    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_d

    throw p1
.end method

.method public o()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "kit_oiad_event_report_interval"

    const-wide/16 v3, 0x2760

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public o(J)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "last_insappstask_time"

    invoke-interface {v1, v2, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public o(Ljava/lang/String;)Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->bo()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->o:Ljava/util/ArrayList;

    if-eqz v1, :cond_12

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p1

    monitor-exit v0

    return p1

    :catchall_10
    move-exception p1

    goto :goto_15

    :cond_12
    monitor-exit v0

    const/4 p1, 0x0

    return p1

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_10

    throw p1
.end method

.method public p()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "disk_cache_size"

    const/16 v3, 0x320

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

.method public p(J)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "kit_config_refresh_last_time"

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, v1, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Long;)V

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_19
    move-exception p1

    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_19

    throw p1
.end method

.method public p(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "tv_cache_ad_date"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public q()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "kit_oaid_mode"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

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

.method public q(J)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "account_info_last_query_time"

    invoke-interface {v1, v2, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public q(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "tv_launcher_package"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public r()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "kit_install_referrer_cache_days"

    const/16 v3, 0x5a

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    mul-int/lit16 v1, v1, 0x5a0

    monitor-exit v0

    return v1

    :catchall_13
    move-exception v1

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw v1
.end method

.method public r(J)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "last_cnt_provider_time"

    invoke-interface {v1, v2, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public r(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "sha256"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public s()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "kit_uuid_white_list"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public s(Ljava/lang/String;)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v2, "analysisSwitch"

    const-string v3, "analysisSwitch"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_20

    goto :goto_36

    :catchall_20
    move-exception p1

    :try_start_21
    const-string v1, "ConfigSp"

    const-string v2, "save analysisSwitch err: %s"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_36
    monitor-exit v0

    return-void

    :catchall_38
    move-exception p1

    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_21 .. :try_end_3a} :catchall_38

    throw p1
.end method

.method public t()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "kit_install_referrer_white_list"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public t(Ljava/lang/String;)Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_e

    :goto_a
    monitor-exit v0

    return v2

    :catchall_c
    move-exception p1

    goto :goto_3f

    :cond_e
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b(Z)Ljava/util/Map;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v3

    if-eqz v3, :cond_1a

    goto :goto_a

    :cond_1a
    const-string v2, "hideSpan"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, ","

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    const-string v3, "showSpan"

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v3, ","

    invoke-static {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    invoke-interface {v1, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    monitor-exit v0

    return p1

    :goto_3f
    monitor-exit v0
    :try_end_40
    .catchall {:try_start_3 .. :try_end_40} :catchall_c

    throw p1
.end method

.method public u()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/TvAdFailedInfo;",
            ">;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->bp()V

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->p:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->p:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->q:Lorg/json/JSONArray;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "tv_filed_infos"

    const-string v3, ""

    invoke-virtual {p0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public u(Ljava/lang/String;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-class v2, Ljava/util/Map;

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-static {p1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v2

    if-nez v2, :cond_4c

    const-string v2, "eventTypeBlackList"

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4c

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v2, ","

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v2, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    const-string p1, "eventTypeBlackList"

    invoke-interface {v1, p1, v2}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_4c

    :catchall_4a
    move-exception p1

    goto :goto_4e

    :cond_4c
    :goto_4c
    monitor-exit v0

    return-void

    :goto_4e
    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_3 .. :try_end_4f} :catchall_4a

    throw p1
.end method

.method public v(Ljava/lang/String;)F
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e()Ljava/util/Map;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    if-nez v1, :cond_1e

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->l:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;F)F

    move-result p1

    goto :goto_20

    :catchall_1c
    move-exception p1

    goto :goto_2b

    :cond_1e
    const/high16 p1, 0x3f800000    # 1.0f

    :goto_20
    const/4 v1, 0x0

    invoke-static {p1, v1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {p1, v2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    monitor-exit v0

    return p1

    :goto_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_1c

    throw p1
.end method

.method public v()Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "kit_enable_report"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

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

.method public w()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "oaid_disable_collection_changes"

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public x()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "origin_hms_version_code"

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public y()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "last_clean_disk_time"

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public z()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->c:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->b()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "last_detect_sys_integrity_time"

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

###### Class com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler$1)
.class Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$1;->b:Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$1;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$1;->b:Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->j:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/m;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$1;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->d(Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler$2)
.class Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$2;->c:Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$2;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$2;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$2;->c:Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->j:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/jn;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jn;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$2;->a:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/jn;->a(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v8

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$2;->c:Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->j:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/t;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ak;

    move-result-object v3

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$2;->c:Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;

    iget-object v4, v1, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->j:Landroid/content/Context;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig;->a()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$2;->b:Ljava/lang/String;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig;->c()Ljava/lang/String;

    move-result-object v7

    invoke-interface/range {v3 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ak;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3b

    const-string v0, "ConfigSp"

    const-string v1, "asyncServerUrl, grs return null or empty"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_3b
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$2;->a:Ljava/lang/String;

    invoke-virtual {v0, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/jn;->b(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$2;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$2;->b:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$2;->c:Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;

    iget-object v3, v3, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->f:[B

    monitor-enter v3

    :try_start_59
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$2;->c:Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;

    iget-object v4, v4, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->e:Ljava/util/Map;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v3
    :try_end_70
    .catchall {:try_start_59 .. :try_end_70} :catchall_8f

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$2;->c:Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;

    iget-object v3, v3, Lcom/huawei/openalliance/ad/ppskit/handlers/h;->g:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void

    :catchall_8f
    move-exception v0

    :try_start_90
    monitor-exit v3
    :try_end_91
    .catchall {:try_start_90 .. :try_end_91} :catchall_8f

    throw v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler.ServiceEnableAppList (com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler$ServiceEnableAppList)
.class public Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$ServiceEnableAppList;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ServiceEnableAppList"
.end annotation


# instance fields
.field apps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler$ServiceEnableAppList;->apps:Ljava/util/List;

    return-void
.end method
