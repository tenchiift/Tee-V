###### Class com.huawei.openalliance.ad.ppskit.handlers.ad (com.huawei.openalliance.ad.ppskit.handlers.ad)
.class public Lcom/huawei/openalliance/ad/ppskit/handlers/ad;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/kj;


# static fields
.field private static final a:Ljava/lang/String; = "ReportSpHandler"

.field private static final b:Ljava/lang/String; = "last_rpt_time_"

.field private static final c:Ljava/lang/String; = "hiad_report"

.field private static final d:Ljava/lang/String; = "minSmartImpDelay"

.field private static final e:Ljava/lang/String; = "maxSmartImpDelay"

.field private static final f:Ljava/lang/String; = "smartImpDelay"

.field private static g:Lcom/huawei/openalliance/ad/ppskit/handlers/ad;

.field private static final h:[B


# instance fields
.field private final i:[B

.field private j:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/ad;->h:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ad;->i:[B

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ad;->j:Landroid/content/Context;

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/ad;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ad;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/ad;

    move-result-object p0

    return-object p0
.end method

.method private static b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/ad;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/ad;->h:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/handlers/ad;->g:Lcom/huawei/openalliance/ad/ppskit/handlers/ad;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/handlers/ad;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ad;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/handlers/ad;->g:Lcom/huawei/openalliance/ad/ppskit/handlers/ad;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ad;->g:Lcom/huawei/openalliance/ad/ppskit/handlers/ad;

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

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ad;->j:Landroid/content/Context;

    const-string v1, "hiad_report"

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public a()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ad;->i:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ad;->c()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "minSmartImpDelay"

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

.method public a(Ljava/lang/String;)J
    .registers 7

    const-string v0, "last_rpt_time_"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ad;->i:[B

    monitor-enter v1

    :try_start_5
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ad;->c()Landroid/content/SharedPreferences;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-wide/16 v3, 0x0

    invoke-interface {v2, p1, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    monitor-exit v1

    return-wide v2

    :catchall_1d
    move-exception p1

    monitor-exit v1
    :try_end_1f
    .catchall {:try_start_5 .. :try_end_1f} :catchall_1d

    throw p1
.end method

.method public a(I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ad;->i:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ad;->c()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "minSmartImpDelay"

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

.method public a(Ljava/lang/String;J)V
    .registers 8

    const-string v0, "last_rpt_time_"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ad;->i:[B

    monitor-enter v1

    :try_start_5
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ad;->c()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v2, p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v1

    return-void

    :catchall_22
    move-exception p1

    monitor-exit v1
    :try_end_24
    .catchall {:try_start_5 .. :try_end_24} :catchall_22

    throw p1
.end method

.method public b()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ad;->i:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ad;->c()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "maxSmartImpDelay"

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

.method public b(I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/ad;->i:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ad;->c()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "maxSmartImpDelay"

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

.method public b(Ljava/lang/String;)V
    .registers 5

    const-string v0, "saveConfigMapSmartImpDelay(), hasSmartImpDelay:"

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "ReportSpHandler"

    if-eqz v1, :cond_10

    const-string p1, "saveConfigMapSmartImpDelay(), configMap is blank"

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    :try_start_10
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "smartImpDelay"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5e

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x1

    if-le v0, v1, :cond_5e

    const/4 v0, 0x0

    aget-object v0, p1, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ad;->a(I)V

    aget-object p1, p1, v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ad;->b(I)V
    :try_end_5b
    .catchall {:try_start_10 .. :try_end_5b} :catchall_5c

    return-void

    :catchall_5c
    move-exception p1

    goto :goto_5f

    :cond_5e
    return-void

    :goto_5f
    const-string v0, "saveConfigMapSmartImpDelay(), exception:"

    invoke-static {v0, v2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
