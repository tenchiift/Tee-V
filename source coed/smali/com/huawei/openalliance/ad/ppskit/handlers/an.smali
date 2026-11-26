###### Class com.huawei.openalliance.ad.ppskit.handlers.an (com.huawei.openalliance.ad.ppskit.handlers.an)
.class public Lcom/huawei/openalliance/ad/ppskit/handlers/an;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/kr;


# static fields
.field private static final a:Ljava/lang/String; = "UserTagSpHandler"

.field private static final b:Ljava/lang/String; = "hiad_user_tags_sp"

.field private static final c:Ljava/lang/String; = "last_query_tag_time"

.field private static final d:Ljava/lang/String; = "user_tag"

.field private static f:Lcom/huawei/openalliance/ad/ppskit/kr;

.field private static final g:[B


# instance fields
.field private final e:Landroid/content/SharedPreferences;

.field private final h:[B

.field private i:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/an;->g:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v1, v0, [B

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/an;->h:[B

    :try_start_8
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v1, "hiad_user_tags_sp"

    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1
    :try_end_12
    .catchall {:try_start_8 .. :try_end_12} :catchall_15

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/an;->e:Landroid/content/SharedPreferences;

    return-void

    :catchall_15
    move-exception p1

    const/4 v1, 0x0

    :try_start_17
    const-string v2, "UserTagSpHandler"

    const-string v3, "get SharedPreference exception: %s"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p1, v4, v0

    invoke-static {v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_2b
    .catchall {:try_start_17 .. :try_end_2b} :catchall_2e

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/an;->e:Landroid/content/SharedPreferences;

    return-void

    :catchall_2e
    move-exception p1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/an;->e:Landroid/content/SharedPreferences;

    throw p1
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kr;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/an;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kr;

    move-result-object p0

    return-object p0
.end method

.method private static b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kr;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/an;->g:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/handlers/an;->f:Lcom/huawei/openalliance/ad/ppskit/kr;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/handlers/an;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/an;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/handlers/an;->f:Lcom/huawei/openalliance/ad/ppskit/kr;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/handlers/an;->f:Lcom/huawei/openalliance/ad/ppskit/kr;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method


# virtual methods
.method public a()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/an;->h:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/an;->e:Landroid/content/SharedPreferences;

    const-wide/16 v2, 0x0

    if-nez v1, :cond_d

    monitor-exit v0

    return-wide v2

    :catchall_b
    move-exception v1

    goto :goto_15

    :cond_d
    const-string v4, "last_query_tag_time"

    invoke-interface {v1, v4, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_b

    throw v1
.end method

.method public a(J)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/an;->h:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/an;->e:Landroid/content/SharedPreferences;

    if-nez v1, :cond_b

    :goto_7
    monitor-exit v0

    return-void

    :catchall_9
    move-exception p1

    goto :goto_19

    :cond_b
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "last_query_tag_time"

    invoke-interface {v1, v2, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_7

    :goto_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_9

    throw p1
.end method

.method public a(Ljava/lang/String;)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/an;->h:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/an;->e:Landroid/content/SharedPreferences;

    if-nez v1, :cond_b

    :goto_7
    monitor-exit v0

    return-void

    :catchall_9
    move-exception p1

    goto :goto_34

    :cond_b
    const-string v1, "UserTagSpHandler"

    const-string v2, "save user tag: %s"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-class v1, Ljava/util/Map;

    new-array v2, v4, [Ljava/lang/Class;

    invoke-static {p1, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/an;->i:Ljava/util/Map;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/an;->e:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "user_tag"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_7

    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_3 .. :try_end_35} :catchall_9

    throw p1
.end method

.method public b()Ljava/util/Map;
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

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/an;->h:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/an;->e:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    if-nez v1, :cond_c

    :goto_8
    monitor-exit v0

    return-object v2

    :catchall_a
    move-exception v1

    goto :goto_30

    :cond_c
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/an;->i:Ljava/util/Map;

    if-eqz v3, :cond_12

    monitor-exit v0

    return-object v3

    :cond_12
    const-string v3, "user_tag"

    const-string v4, ""

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_21

    goto :goto_8

    :cond_21
    const-class v2, Ljava/util/Map;

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/an;->i:Ljava/util/Map;

    monitor-exit v0

    return-object v1

    :goto_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_3 .. :try_end_31} :catchall_a

    throw v1
.end method
