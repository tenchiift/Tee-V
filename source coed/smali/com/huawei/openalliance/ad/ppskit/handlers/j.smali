###### Class com.huawei.openalliance.ad.ppskit.handlers.j (com.huawei.openalliance.ad.ppskit.handlers.j)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/handlers/j;
.super Ljava/lang/Object;


# static fields
.field private static final q:Ljava/lang/String; = "HiAd_sp_"

.field private static final r:Ljava/lang/String; = "HiAdSharedPreferences"


# instance fields
.field protected final a:[B

.field protected final b:[B

.field protected final c:[B

.field protected final d:[B

.field protected final e:[B

.field protected final f:[B

.field protected final g:Ljava/lang/String;

.field protected final h:Ljava/lang/String;

.field protected i:Landroid/content/Context;

.field protected j:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageAppWhiteList;

.field protected k:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ExsplashUndismissList;

.field protected l:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ExSplashCacheBlockList;

.field protected m:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageWebBlackList;

.field protected n:Z

.field protected o:Ljava/lang/String;

.field protected p:Ljava/lang/String;

.field private final s:Ljava/lang/String;

.field private final t:Ljava/lang/String;

.field private u:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v1, v0, [B

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a:[B

    new-array v1, v0, [B

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->b:[B

    new-array v2, v0, [B

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->c:[B

    new-array v3, v0, [B

    iput-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->d:[B

    new-array v4, v0, [B

    iput-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->e:[B

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->f:[B

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->u:Ljava/util/Map;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->n:Z

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->i:Landroid/content/Context;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->i:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    const-string v5, "hiad"

    const-string v6, "sp.config"

    invoke-static {p1, v0, v5, v0, v6}, Landroidx/transition/j;->g(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->g:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->i:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "hiad"

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "exsplash.config"

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->s:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->i:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "hiad"

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "exsplashCacheBlock.config"

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->t:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->i:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "hiad"

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "black.config"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->h:Ljava/lang/String;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->i:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->n:Z

    monitor-enter v1

    :try_start_c3
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageAppWhiteList;

    invoke-direct {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageAppWhiteList;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->j:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageAppWhiteList;

    monitor-exit v1
    :try_end_cb
    .catchall {:try_start_c3 .. :try_end_cb} :catchall_110

    monitor-enter v4

    :try_start_cc
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageWebBlackList;

    invoke-direct {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageWebBlackList;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->m:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageWebBlackList;

    monitor-exit v4
    :try_end_d4
    .catchall {:try_start_cc .. :try_end_d4} :catchall_10d

    monitor-enter v2

    :try_start_d5
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ExsplashUndismissList;

    invoke-direct {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ExsplashUndismissList;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->k:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ExsplashUndismissList;

    monitor-exit v2
    :try_end_dd
    .catchall {:try_start_d5 .. :try_end_dd} :catchall_10a

    monitor-enter v3

    :try_start_de
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ExSplashCacheBlockList;

    invoke-direct {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ExSplashCacheBlockList;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->l:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ExSplashCacheBlockList;

    monitor-exit v3
    :try_end_e6
    .catchall {:try_start_de .. :try_end_e6} :catchall_107

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/handlers/j$1;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/j$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/handlers/j;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/handlers/j$2;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/j$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/handlers/j;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/handlers/j$3;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/j$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/handlers/j;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/handlers/j$4;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/j$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/handlers/j;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    return-void

    :catchall_107
    move-exception p1

    :try_start_108
    monitor-exit v3
    :try_end_109
    .catchall {:try_start_108 .. :try_end_109} :catchall_107

    throw p1

    :catchall_10a
    move-exception p1

    :try_start_10b
    monitor-exit v2
    :try_end_10c
    .catchall {:try_start_10b .. :try_end_10c} :catchall_10a

    throw p1

    :catchall_10d
    move-exception p1

    :try_start_10e
    monitor-exit v4
    :try_end_10f
    .catchall {:try_start_10e .. :try_end_10f} :catchall_10d

    throw p1

    :catchall_110
    move-exception p1

    :try_start_111
    monitor-exit v1
    :try_end_112
    .catchall {:try_start_111 .. :try_end_112} :catchall_110

    throw p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/handlers/j;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->s:Ljava/lang/String;

    return-object p0
.end method

.method private a(Ljava/lang/String;Z)Ljava/util/Map;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_c

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    return-object p1

    :cond_c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a:[B

    monitor-enter v0

    :try_start_f
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->u:Ljava/util/Map;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v1

    if-nez v1, :cond_33

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->u:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v1

    if-nez v1, :cond_33

    if-nez p2, :cond_33

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->u:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    monitor-exit v0

    return-object p1

    :catchall_31
    move-exception p1

    goto :goto_57

    :cond_33
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object p2

    const-string v1, "config_map"

    const-string v2, ""

    invoke-interface {p2, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-class v1, Ljava/util/Map;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    invoke-static {p2, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v1

    if-nez v1, :cond_55

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->u:Ljava/util/Map;

    invoke-interface {v1, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_55
    monitor-exit v0

    return-object p2

    :goto_57
    monitor-exit v0
    :try_end_58
    .catchall {:try_start_f .. :try_end_58} :catchall_31

    throw p1
.end method

.method private a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;)V
    .registers 5

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_49

    :try_start_6
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "trustAppList"

    invoke-virtual {p2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->i:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0
    :try_end_1b
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_1b} :catch_40

    const-string v1, "trust_app_list"

    if-eqz v0, :cond_38

    :try_start_1f
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->i:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v1, p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void

    :cond_38
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v1, p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3f
    .catch Lorg/json/JSONException; {:try_start_1f .. :try_end_3f} :catch_40

    return-void

    :catch_40
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a()Ljava/lang/String;

    move-result-object p1

    const-string p2, "putTrustAppList JSONException"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_49
    return-void
.end method

.method private a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;I)V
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

.method private a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    if-eqz p3, :cond_5

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_5
    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 11

    if-nez p2, :cond_c

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a()Ljava/lang/String;

    move-result-object p1

    const-string p2, "allowed video codec is null"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_c
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a()Ljava/lang/String;

    move-result-object p1

    const-string p2, "support video codec is null"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_24
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_59

    const-string v1, "\\|"

    invoke-virtual {p2, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    array-length v1, p2

    if-eqz v1, :cond_59

    array-length v1, p2

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_3b
    if-ge v3, v1, :cond_59

    aget-object v4, p2, v3

    invoke-virtual {p1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_56

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v4, v6, v2

    const-string v7, "support video codec: %s"

    invoke-static {v5, v7, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_56
    add-int/lit8 v3, v3, 0x1

    goto :goto_3b

    :cond_59
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->i:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/handlers/j;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->t:Ljava/lang/String;

    return-object p0
.end method

.method private b(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "config_map"

    if-nez v0, :cond_49

    :try_start_f
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p1, v1, p3}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const-class p3, Ljava/util/Map;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Class;

    invoke-static {p1, p3, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result p3

    if-nez p3, :cond_35

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->u:Ljava/util/Map;

    invoke-interface {p3, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_35
    const-string p1, "allowedVideoCodec"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_3e
    .catch Lorg/json/JSONException; {:try_start_f .. :try_end_3e} :catch_3f

    return-void

    :catch_3f
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a()Ljava/lang/String;

    move-result-object p1

    const-string p2, "putConfigMap JSONException"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_49
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->u:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private e(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "supportVideoCodec"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_1c

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_17

    return-object v1

    :cond_17
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->f(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :catchall_1c
    move-exception p1

    :try_start_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_1d .. :try_end_1e} :catchall_1c

    throw p1
.end method

.method private f(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, "put support video codec"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Landroid/media/MediaCodecList;->getCodecCount()I

    move-result v0

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    const/4 v2, 0x0

    :goto_13
    if-ge v2, v0, :cond_2e

    invoke-static {v2}, Landroid/media/MediaCodecList;->getCodecInfoAt(I)Landroid/media/MediaCodecInfo;

    move-result-object v3

    invoke-virtual {v3}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    move-result v4

    if-nez v4, :cond_20

    goto :goto_2b

    :cond_20
    invoke-virtual {v3}, Landroid/media/MediaCodecInfo;->getSupportedTypes()[Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    :goto_2b
    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    :cond_2e
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const-string v1, ","

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a:[B

    monitor-enter v1

    :try_start_3c
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v2, "supportVideoCodec"

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v1

    return-object v0

    :catchall_4e
    move-exception p1

    monitor-exit v1
    :try_end_50
    .catchall {:try_start_3c .. :try_end_50} :catchall_4e

    throw p1
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a:[B

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_4
    invoke-direct {p0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Ljava/lang/String;Z)Ljava/util/Map;

    move-result-object p1

    if-nez p1, :cond_e

    monitor-exit v0

    return p3

    :catchall_c
    move-exception p1

    goto :goto_1a

    :cond_e
    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->c(Ljava/lang/String;I)I

    move-result p1

    monitor-exit v0

    return p1

    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_4 .. :try_end_1b} :catchall_c

    throw p1
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;J)J
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a:[B

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_4
    invoke-direct {p0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Ljava/lang/String;Z)Ljava/util/Map;

    move-result-object p1

    if-nez p1, :cond_e

    monitor-exit v0

    return-wide p3

    :catchall_c
    move-exception p1

    goto :goto_1a

    :cond_e
    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;J)J

    move-result-wide p1

    monitor-exit v0

    return-wide p1

    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_4 .. :try_end_1b} :catchall_c

    throw p1
.end method

.method public a(Ljava/lang/String;)Landroid/content/SharedPreferences;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->i:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "HiAd_sp_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x4

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    return-object p1
.end method

.method public abstract a()Ljava/lang/String;
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a:[B

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_4
    invoke-direct {p0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Ljava/lang/String;Z)Ljava/util/Map;

    move-result-object p1

    if-nez p1, :cond_e

    :goto_a
    monitor-exit v0

    return-object p3

    :catchall_c
    move-exception p1

    goto :goto_1d

    :cond_e
    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1b

    goto :goto_a

    :cond_1b
    move-object p3, p1

    goto :goto_a

    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_4 .. :try_end_1e} :catchall_c

    throw p1
.end method

.method public a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V
    .registers 4

    if-eqz p3, :cond_9

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    :cond_9
    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;Z)V
    .registers 9
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ApplySharedPref"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->R()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_20

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-lez v3, :cond_20

    const-string v3, "splash_cache_num"

    invoke-virtual {p0, v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_20

    :catchall_1d
    move-exception p1

    goto/16 :goto_282

    :cond_20
    :goto_20
    const-string v2, "validity_splash_event"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->r()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v2, "validity_click_skip"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->s()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v2, "validity_native_event"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->u()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v2, "reduce_disturb_rule"

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v2, "global_switch"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->v()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v2, "gif_size_upper_limit"

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->b(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->c(I)I

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "img_size_upper_limit"

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->c(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->d(I)I

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "splash_show_time_interval"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->c()J

    move-result-wide v3

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string v2, "config_refresh_last_time"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string v2, "config_refresh_interval"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->q()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v2, "show_landing_page_menu"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->m()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v2, "landpage_app_prompt"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->p()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v2, "preload_splash_req_time_interval"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->y()J

    move-result-wide v3

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string v2, "splash_app_day_impfc"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->b()I

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "splash_show_time"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->f()I

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    if-eqz p3, :cond_bc

    const-string p3, "exsplash_show_mode"

    goto :goto_be

    :goto_b8
    invoke-virtual {p0, v1, p3, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_c3

    :cond_bc
    const-string p3, "splash_show_mode"

    :goto_be
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->g()Ljava/lang/Integer;

    move-result-object v2

    goto :goto_b8

    :goto_c3
    const-string p3, "splash_skip_area"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->h()I

    move-result v2

    invoke-interface {v1, p3, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->i:Landroid/content/Context;

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->z(Landroid/content/Context;)Z

    move-result p3

    if-eqz p3, :cond_de

    const-string p3, "slogan_show_time"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->e()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v1, p3, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_e9

    :cond_de
    const-string p3, "slogan_show_time"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->e()Ljava/lang/Integer;

    move-result-object v2

    const/16 v3, 0x7d0

    invoke-direct {p0, v1, p3, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;I)V

    :goto_e9
    const-string p3, "slogan_real_min_show_time"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->d()J

    move-result-wide v2

    invoke-interface {v1, p3, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string p3, "splash_app_day_impfc"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->b()I

    move-result v2

    invoke-interface {v1, p3, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string p3, "location_expire_time"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->E()Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-interface {v1, p3, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string p3, "location_refresh_interval_time"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->G()Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-interface {v1, p3, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string p3, "location_collected_switch"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->F()I

    move-result v2

    invoke-interface {v1, p3, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string p3, "need_notify_kit_when_request"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->H()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v1, p3, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    const-string p3, "ex_splash_delay"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->L()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v1, p3, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    const-string p3, "test_country_code"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->X()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, p3, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->W()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, v1, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->b(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->i:Landroid/content/Context;

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object p3

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->W()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p3, v2}, Lcom/huawei/openalliance/ad/ppskit/jw;->u(Ljava/lang/String;)V

    const-string p3, "app_list"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->Y()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, p3, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string p3, "support_gzip"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->Z()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v1, p3, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    const-string p3, "support_sdk_server_gzip"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->aa()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v1, p3, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    const-string p3, "reward_gain_time_percent"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->ac()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v1, p3, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    const-string p3, "ite_ad_close_tm"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->ad()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v1, p3, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    const-string p3, "ite_ad_fs"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->ae()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v1, p3, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    const-string p3, "ite_ad_exp"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->af()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v1, p3, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    const-string p3, "ite_ad_ca"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->ag()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v1, p3, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    const-string p3, "reward_close_btn_percent"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->ah()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v1, p3, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->a()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, v1, p3}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;)V

    const-string p3, "oaid_report_on_npa"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->ai()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v1, p3, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    const-string p3, "sha256"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->ak()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, p3, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    const-string p3, "splashFeedbackBtnText"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->al()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, p3, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    const-string p3, "splashInteractCloseEffectiveTime"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->am()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v1, p3, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    const-string p3, "fc_switch"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->aq()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v1, p3, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->B()Ljava/util/List;

    move-result-object p3

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-nez v2, :cond_1e7

    const-string v2, "scheme_info"

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3, p3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    goto :goto_1ed

    :cond_1e7
    const-string p3, "scheme_info"

    const/4 v2, 0x0

    invoke-interface {v1, p3, v2}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    :goto_1ed
    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->b:[B

    monitor-enter p3
    :try_end_1f0
    .catchall {:try_start_3 .. :try_end_1f0} :catchall_1d

    :try_start_1f0
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->g:Ljava/lang/String;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cz;->a(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v2

    if-eqz v2, :cond_204

    instance-of v3, v2, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageAppWhiteList;

    if-eqz v3, :cond_204

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageAppWhiteList;

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->j:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageAppWhiteList;

    goto :goto_204

    :catchall_201
    move-exception p1

    goto/16 :goto_280

    :cond_204
    :goto_204
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->j:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageAppWhiteList;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->n()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageAppWhiteList;->a(Ljava/lang/String;)V

    monitor-exit p3
    :try_end_20e
    .catchall {:try_start_1f0 .. :try_end_20e} :catchall_201

    :try_start_20e
    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->e:[B

    monitor-enter p3
    :try_end_211
    .catchall {:try_start_20e .. :try_end_211} :catchall_1d

    :try_start_211
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->m:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageWebBlackList;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->z()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageWebBlackList;->a(Ljava/lang/String;)V

    monitor-exit p3
    :try_end_21b
    .catchall {:try_start_211 .. :try_end_21b} :catchall_27d

    :try_start_21b
    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->c:[B

    monitor-enter p3
    :try_end_21e
    .catchall {:try_start_21b .. :try_end_21e} :catchall_1d

    :try_start_21e
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->k:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ExsplashUndismissList;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->N()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ExsplashUndismissList;->a(Ljava/lang/String;)V

    monitor-exit p3
    :try_end_228
    .catchall {:try_start_21e .. :try_end_228} :catchall_27a

    :try_start_228
    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->d:[B

    monitor-enter p3
    :try_end_22b
    .catchall {:try_start_228 .. :try_end_22b} :catchall_1d

    :try_start_22b
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->l:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ExSplashCacheBlockList;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->P()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ExSplashCacheBlockList;->a(Ljava/lang/String;)V

    monitor-exit p3
    :try_end_235
    .catchall {:try_start_22b .. :try_end_235} :catchall_277

    :try_start_235
    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/handlers/j$5;

    invoke-direct {p3, p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/j$5;-><init>(Lcom/huawei/openalliance/ad/ppskit/handlers/j;)V

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/handlers/j$6;

    invoke-direct {p3, p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/j$6;-><init>(Lcom/huawei/openalliance/ad/ppskit/handlers/j;)V

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/handlers/j$7;

    invoke-direct {p3, p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/j$7;-><init>(Lcom/huawei/openalliance/ad/ppskit/handlers/j;)V

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/handlers/j$8;

    invoke-direct {p3, p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/j$8;-><init>(Lcom/huawei/openalliance/ad/ppskit/handlers/j;)V

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->w()Ljava/util/List;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p3

    if-nez p3, :cond_269

    const-string p3, "def_broswer_pkg_list"

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2, p2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-interface {v1, p3, v2}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    :cond_269
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->i:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/og;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/og;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/og;->a(Ljava/lang/String;)V

    monitor-exit v0
    :try_end_276
    .catchall {:try_start_235 .. :try_end_276} :catchall_1d

    return-void

    :catchall_277
    move-exception p1

    :try_start_278
    monitor-exit p3
    :try_end_279
    .catchall {:try_start_278 .. :try_end_279} :catchall_277

    :try_start_279
    throw p1
    :try_end_27a
    .catchall {:try_start_279 .. :try_end_27a} :catchall_1d

    :catchall_27a
    move-exception p1

    :try_start_27b
    monitor-exit p3
    :try_end_27c
    .catchall {:try_start_27b .. :try_end_27c} :catchall_27a

    :try_start_27c
    throw p1
    :try_end_27d
    .catchall {:try_start_27c .. :try_end_27d} :catchall_1d

    :catchall_27d
    move-exception p1

    :try_start_27e
    monitor-exit p3
    :try_end_27f
    .catchall {:try_start_27e .. :try_end_27f} :catchall_27d

    :try_start_27f
    throw p1
    :try_end_280
    .catchall {:try_start_27f .. :try_end_280} :catchall_1d

    :goto_280
    :try_start_280
    monitor-exit p3
    :try_end_281
    .catchall {:try_start_280 .. :try_end_281} :catchall_201

    :try_start_281
    throw p1

    :goto_282
    monitor-exit v0
    :try_end_283
    .catchall {:try_start_281 .. :try_end_283} :catchall_1d

    throw p1
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a:[B

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_4
    invoke-direct {p0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Ljava/lang/String;Z)Ljava/util/Map;

    move-result-object p1

    if-nez p1, :cond_e

    :goto_a
    monitor-exit v0

    return p3

    :catchall_c
    move-exception p1

    goto :goto_22

    :cond_e
    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1b

    goto :goto_a

    :cond_1b
    const-string p2, "1"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    goto :goto_a

    :goto_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_4 .. :try_end_23} :catchall_c

    throw p1
.end method

.method public b(Ljava/lang/String;)I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v1, "gif_size_upper_limit"

    const/high16 v2, 0x6400000

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    monitor-exit v0

    return p1

    :catchall_11
    move-exception p1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw p1
.end method

.method public b(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a:[B

    monitor-enter v0

    const/4 v1, 0x1

    :try_start_4
    invoke-direct {p0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Ljava/lang/String;Z)Ljava/util/Map;

    move-result-object p1

    if-nez p1, :cond_e

    monitor-exit v0

    return p3

    :catchall_c
    move-exception p1

    goto :goto_1a

    :cond_e
    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->c(Ljava/lang/String;I)I

    move-result p1

    monitor-exit v0

    return p1

    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_4 .. :try_end_1b} :catchall_c

    throw p1
.end method

.method public b(Ljava/lang/String;Ljava/lang/String;J)J
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a:[B

    monitor-enter v0

    const/4 v1, 0x1

    :try_start_4
    invoke-direct {p0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Ljava/lang/String;Z)Ljava/util/Map;

    move-result-object p1

    if-nez p1, :cond_e

    monitor-exit v0

    return-wide p3

    :catchall_c
    move-exception p1

    goto :goto_1a

    :cond_e
    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;J)J

    move-result-wide p1

    monitor-exit v0

    return-wide p1

    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_4 .. :try_end_1b} :catchall_c

    throw p1
.end method

.method public b()Landroid/content/SharedPreferences;
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->i:Landroid/content/Context;

    const-string v1, "HiAdSharedPreferences"

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    return-object v0

    :catchall_a
    move-exception v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a()Ljava/lang/String;

    move-result-object v1

    const-string v2, "getPreferences er: "

    invoke-static {v2, v1, v0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a:[B

    monitor-enter v0

    const/4 v1, 0x1

    :try_start_4
    invoke-direct {p0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Ljava/lang/String;Z)Ljava/util/Map;

    move-result-object p1

    if-nez p1, :cond_e

    :goto_a
    monitor-exit v0

    return-object p3

    :catchall_c
    move-exception p1

    goto :goto_1d

    :cond_e
    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1b

    goto :goto_a

    :cond_1b
    move-object p3, p1

    goto :goto_a

    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_4 .. :try_end_1e} :catchall_c

    throw p1
.end method

.method public b(Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a:[B

    monitor-enter v0

    const/4 v1, 0x1

    :try_start_4
    invoke-direct {p0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Ljava/lang/String;Z)Ljava/util/Map;

    move-result-object p1

    if-nez p1, :cond_e

    :goto_a
    monitor-exit v0

    return p3

    :catchall_c
    move-exception p1

    goto :goto_22

    :cond_e
    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1b

    goto :goto_a

    :cond_1b
    const-string p2, "1"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    goto :goto_a

    :goto_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_4 .. :try_end_23} :catchall_c

    throw p1
.end method

.method public c(Ljava/lang/String;)I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v1, "img_size_upper_limit"

    const/high16 v2, 0x3200000

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    monitor-exit v0

    return p1

    :catchall_11
    move-exception p1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw p1
.end method

.method public d(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v1, "reduce_disturb_rule"

    const/4 v2, 0x0

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    monitor-exit v0

    return-object p1

    :catchall_10
    move-exception p1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.handlers.j.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.handlers.j$1)
.class Lcom/huawei/openalliance/ad/ppskit/handlers/j$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/handlers/j;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j$1;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j$1;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->g:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cz;->a(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v0

    if-eqz v0, :cond_1e

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageAppWhiteList;

    if-eqz v1, :cond_1e

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j$1;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->b:[B

    monitor-enter v1

    :try_start_13
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j$1;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageAppWhiteList;

    iput-object v0, v2, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->j:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageAppWhiteList;

    monitor-exit v1

    return-void

    :catchall_1b
    move-exception v0

    monitor-exit v1
    :try_end_1d
    .catchall {:try_start_13 .. :try_end_1d} :catchall_1b

    throw v0

    :cond_1e
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.handlers.j.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.handlers.j$2)
.class Lcom/huawei/openalliance/ad/ppskit/handlers/j$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/handlers/j;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j$2;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j$2;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cz;->a(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v0

    if-eqz v0, :cond_1e

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageWebBlackList;

    if-eqz v1, :cond_1e

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j$2;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->e:[B

    monitor-enter v1

    :try_start_13
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j$2;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageWebBlackList;

    iput-object v0, v2, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->m:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageWebBlackList;

    monitor-exit v1

    return-void

    :catchall_1b
    move-exception v0

    monitor-exit v1
    :try_end_1d
    .catchall {:try_start_13 .. :try_end_1d} :catchall_1b

    throw v0

    :cond_1e
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.handlers.j.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.handlers.j$3)
.class Lcom/huawei/openalliance/ad/ppskit/handlers/j$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/handlers/j;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j$3;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j$3;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Lcom/huawei/openalliance/ad/ppskit/handlers/j;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cz;->a(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v0

    if-eqz v0, :cond_20

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ExsplashUndismissList;

    if-eqz v1, :cond_20

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j$3;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->c:[B

    monitor-enter v1

    :try_start_15
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j$3;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ExsplashUndismissList;

    iput-object v0, v2, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->k:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ExsplashUndismissList;

    monitor-exit v1

    return-void

    :catchall_1d
    move-exception v0

    monitor-exit v1
    :try_end_1f
    .catchall {:try_start_15 .. :try_end_1f} :catchall_1d

    throw v0

    :cond_20
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.handlers.j.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.handlers.j$4)
.class Lcom/huawei/openalliance/ad/ppskit/handlers/j$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/handlers/j;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j$4;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j$4;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->b(Lcom/huawei/openalliance/ad/ppskit/handlers/j;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cz;->a(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v0

    if-eqz v0, :cond_20

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ExSplashCacheBlockList;

    if-eqz v1, :cond_20

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j$4;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->d:[B

    monitor-enter v1

    :try_start_15
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j$4;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ExSplashCacheBlockList;

    iput-object v0, v2, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->l:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ExSplashCacheBlockList;

    monitor-exit v1

    return-void

    :catchall_1d
    move-exception v0

    monitor-exit v1
    :try_end_1f
    .catchall {:try_start_15 .. :try_end_1f} :catchall_1d

    throw v0

    :cond_20
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.handlers.j.AnonymousClass5 (com.huawei.openalliance.ad.ppskit.handlers.j$5)
.class Lcom/huawei/openalliance/ad/ppskit/handlers/j$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/handlers/j;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j$5;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j$5;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->b:[B

    monitor-enter v0

    :try_start_5
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j$5;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->j:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageAppWhiteList;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->g:Ljava/lang/String;

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cz;->a(Ljava/io/Serializable;Ljava/lang/String;)Z

    monitor-exit v0

    return-void

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_5 .. :try_end_12} :catchall_10

    throw v1
.end method

###### Class com.huawei.openalliance.ad.ppskit.handlers.j.AnonymousClass6 (com.huawei.openalliance.ad.ppskit.handlers.j$6)
.class Lcom/huawei/openalliance/ad/ppskit/handlers/j$6;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/handlers/j;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j$6;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j$6;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->e:[B

    monitor-enter v0

    :try_start_5
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j$6;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->m:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageWebBlackList;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->h:Ljava/lang/String;

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cz;->a(Ljava/io/Serializable;Ljava/lang/String;)Z

    monitor-exit v0

    return-void

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_5 .. :try_end_12} :catchall_10

    throw v1
.end method

###### Class com.huawei.openalliance.ad.ppskit.handlers.j.AnonymousClass7 (com.huawei.openalliance.ad.ppskit.handlers.j$7)
.class Lcom/huawei/openalliance/ad/ppskit/handlers/j$7;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/handlers/j;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j$7;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j$7;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->c:[B

    monitor-enter v0

    :try_start_5
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j$7;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->k:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ExsplashUndismissList;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->a(Lcom/huawei/openalliance/ad/ppskit/handlers/j;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cz;->a(Ljava/io/Serializable;Ljava/lang/String;)Z

    monitor-exit v0

    return-void

    :catchall_12
    move-exception v1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_5 .. :try_end_14} :catchall_12

    throw v1
.end method

###### Class com.huawei.openalliance.ad.ppskit.handlers.j.AnonymousClass8 (com.huawei.openalliance.ad.ppskit.handlers.j$8)
.class Lcom/huawei/openalliance/ad/ppskit/handlers/j$8;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/handlers/j;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j$8;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j$8;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->d:[B

    monitor-enter v0

    :try_start_5
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/j$8;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/j;

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->l:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ExSplashCacheBlockList;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/j;->b(Lcom/huawei/openalliance/ad/ppskit/handlers/j;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cz;->a(Ljava/io/Serializable;Ljava/lang/String;)Z

    monitor-exit v0

    return-void

    :catchall_12
    move-exception v1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_5 .. :try_end_14} :catchall_12

    throw v1
.end method
