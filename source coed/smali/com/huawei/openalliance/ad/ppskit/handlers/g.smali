###### Class com.huawei.openalliance.ad.ppskit.handlers.g (com.huawei.openalliance.ad.ppskit.handlers.g)
.class public Lcom/huawei/openalliance/ad/ppskit/handlers/g;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/ju;


# static fields
.field private static final a:Ljava/lang/String; = "AudIdSpHandler"

.field private static final b:Ljava/lang/String; = "hiad_audids"

.field private static final c:Ljava/lang/String; = "last_query_audid_time"

.field private static final d:Ljava/lang/String; = "aud_id"

.field private static f:Lcom/huawei/openalliance/ad/ppskit/ju;

.field private static final g:[B


# instance fields
.field private final e:Landroid/content/SharedPreferences;

.field private final h:[B

.field private i:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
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

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/g;->g:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v1, v0, [B

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/g;->h:[B

    :try_start_8
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v1, "hiad_audids"

    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1
    :try_end_12
    .catchall {:try_start_8 .. :try_end_12} :catchall_15

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/g;->e:Landroid/content/SharedPreferences;

    return-void

    :catchall_15
    move-exception p1

    const/4 v1, 0x0

    :try_start_17
    const-string v2, "AudIdSpHandler"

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

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/g;->e:Landroid/content/SharedPreferences;

    return-void

    :catchall_2e
    move-exception p1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/g;->e:Landroid/content/SharedPreferences;

    throw p1
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ju;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/g;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ju;

    move-result-object p0

    return-object p0
.end method

.method private static b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ju;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/g;->g:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/handlers/g;->f:Lcom/huawei/openalliance/ad/ppskit/ju;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/handlers/g;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/g;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/handlers/g;->f:Lcom/huawei/openalliance/ad/ppskit/ju;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/handlers/g;->f:Lcom/huawei/openalliance/ad/ppskit/ju;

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

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/g;->h:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/g;->e:Landroid/content/SharedPreferences;

    const-string v2, "last_query_audid_time"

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

.method public a(J)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/g;->h:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/g;->e:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "last_query_audid_time"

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

.method public a(Ljava/lang/String;)V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/g;->h:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/g;->e:Landroid/content/SharedPreferences;

    if-nez v1, :cond_b

    :goto_7
    monitor-exit v0

    return-void

    :catchall_9
    move-exception p1

    goto :goto_38

    :cond_b
    const-string v1, "AudIdSpHandler"

    const-string v2, "save aud id: %s"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    invoke-static {v1, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-class v1, Ljava/util/List;

    new-array v2, v3, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    aput-object v3, v2, v5

    invoke-static {p1, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/g;->i:Ljava/util/List;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/g;->e:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "aud_id"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_7

    :goto_38
    monitor-exit v0
    :try_end_39
    .catchall {:try_start_3 .. :try_end_39} :catchall_9

    throw p1
.end method

.method public b()Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/g;->h:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/g;->e:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    if-nez v1, :cond_c

    :goto_8
    monitor-exit v0

    return-object v2

    :catchall_a
    move-exception v1

    goto :goto_35

    :cond_c
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/g;->i:Ljava/util/List;

    if-eqz v3, :cond_12

    monitor-exit v0

    return-object v3

    :cond_12
    const-string v3, "aud_id"

    const-string v4, ""

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_21

    goto :goto_8

    :cond_21
    const-class v2, Ljava/util/List;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/g;->i:Ljava/util/List;

    monitor-exit v0

    return-object v1

    :goto_35
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_3 .. :try_end_36} :catchall_a

    throw v1
.end method
