###### Class com.huawei.openalliance.ad.ppskit.handlers.al (com.huawei.openalliance.ad.ppskit.handlers.al)
.class public Lcom/huawei/openalliance/ad/ppskit/handlers/al;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/kp;


# static fields
.field private static final a:Ljava/lang/String; = "UaSpHandler"

.field private static final b:Ljava/lang/String; = "last_query_time"

.field private static final c:Ljava/lang/String; = "ua_key"

.field private static final d:Ljava/lang/String; = "HiAdSharedPreferences_ua"

.field private static e:Lcom/huawei/openalliance/ad/ppskit/handlers/al;

.field private static final f:[B


# instance fields
.field private final g:[B

.field private h:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/al;->f:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/al;->g:[B

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/al;->h:Landroid/content/Context;

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/al;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/al;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/al;

    move-result-object p0

    return-object p0
.end method

.method private static b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/al;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/al;->f:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/handlers/al;->e:Lcom/huawei/openalliance/ad/ppskit/handlers/al;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/handlers/al;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/al;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/handlers/al;->e:Lcom/huawei/openalliance/ad/ppskit/handlers/al;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/handlers/al;->e:Lcom/huawei/openalliance/ad/ppskit/handlers/al;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method private c()Landroid/content/SharedPreferences;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/al;->h:Landroid/content/Context;

    const-string v1, "HiAdSharedPreferences_ua"

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public a()J
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/al;->g:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/al;->c()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "last_query_time"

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

.method public a(J)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/al;->g:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/al;->c()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "last_query_time"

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

.method public a(Ljava/lang/String;)V
    .registers 5

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/al;->g:[B

    monitor-enter v0

    :try_start_a
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/al;->c()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "ua_key"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_1d
    move-exception p1

    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_a .. :try_end_1f} :catchall_1d

    throw p1
.end method

.method public b()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/al;->g:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/al;->c()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "ua_key"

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
