###### Class com.huawei.openalliance.ad.ppskit.handlers.f (com.huawei.openalliance.ad.ppskit.handlers.f)
.class public Lcom/huawei/openalliance/ad/ppskit/handlers/f;
.super Lcom/huawei/openalliance/ad/ppskit/handlers/d;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/jt;


# static fields
.field private static final c:Ljava/lang/String; = "AppDownloadRecordDao"

.field private static d:Lcom/huawei/openalliance/ad/ppskit/handlers/f;

.field private static final e:[B

.field private static final f:[B


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x0

    new-array v1, v0, [B

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/handlers/f;->e:[B

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/f;->f:[B

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/d;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/f;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/f;->e:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/handlers/f;->d:Lcom/huawei/openalliance/ad/ppskit/handlers/f;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/handlers/f;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/f;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/handlers/f;->d:Lcom/huawei/openalliance/ad/ppskit/handlers/f;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/handlers/f;->d:Lcom/huawei/openalliance/ad/ppskit/handlers/f;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method


# virtual methods
.method public a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/AppDownloadRecord;
    .registers 11

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    const-string p1, "AppDownloadRecordDao"

    const-string v0, "fail to query downloadRecord, packageName is null"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_f
    sget-object v5, Lcom/huawei/openalliance/ad/ppskit/handlers/ah;->K:Lcom/huawei/openalliance/ad/ppskit/handlers/ah;

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-class v3, Lcom/huawei/openalliance/ad/ppskit/db/bean/AppDownloadRecord;

    const/4 v4, 0x0

    move-object v2, p0

    invoke-virtual/range {v2 .. v8}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Ljava/lang/Class;[Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/handlers/ah;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2d

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/db/bean/AppDownloadRecord;

    return-object p1

    :cond_2d
    return-object v1
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/AppDownloadRecord;)V
    .registers 6

    if-nez p1, :cond_a

    const-string p1, "AppDownloadRecordDao"

    const-string v0, "fail to insert or update downloadRecord, downloadRecord is null"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/f;->f:[B

    monitor-enter v0

    :try_start_d
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AppDownloadRecord;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/f;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/AppDownloadRecord;

    move-result-object v2

    if-eqz v2, :cond_32

    const-string v2, "AppDownloadRecordDao"

    const-string v3, "update download record"

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/db/bean/AppDownloadRecord;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->b:Landroid/content/Context;

    invoke-virtual {p1, v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->a(Landroid/content/Context;)Landroid/content/ContentValues;

    move-result-object p1

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/handlers/ah;->K:Lcom/huawei/openalliance/ad/ppskit/handlers/ah;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v2, p1, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Ljava/lang/Class;Landroid/content/ContentValues;Lcom/huawei/openalliance/ad/ppskit/handlers/ah;[Ljava/lang/String;)I

    goto :goto_44

    :catchall_30
    move-exception p1

    goto :goto_46

    :cond_32
    const-string v1, "AppDownloadRecordDao"

    const-string v2, "insert download record"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-class v1, Lcom/huawei/openalliance/ad/ppskit/db/bean/AppDownloadRecord;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->b:Landroid/content/Context;

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->a(Landroid/content/Context;)Landroid/content/ContentValues;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Ljava/lang/Class;Landroid/content/ContentValues;)J

    :goto_44
    monitor-exit v0

    return-void

    :goto_46
    monitor-exit v0
    :try_end_47
    .catchall {:try_start_d .. :try_end_47} :catchall_30

    throw p1
.end method

.method public c(Ljava/lang/String;)V
    .registers 4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e

    const-string p1, "AppDownloadRecordDao"

    const-string v0, "fail to delete downloadRecord, packageName is null"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/ah;->K:Lcom/huawei/openalliance/ad/ppskit/handlers/ah;

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    const-class v1, Lcom/huawei/openalliance/ad/ppskit/db/bean/AppDownloadRecord;

    invoke-virtual {p0, v1, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Ljava/lang/Class;Lcom/huawei/openalliance/ad/ppskit/handlers/ah;[Ljava/lang/String;)I

    return-void
.end method

.method public d()V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/ah;->L:Lcom/huawei/openalliance/ad/ppskit/handlers/ah;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/db/bean/AppDownloadRecord;

    invoke-virtual {p0, v2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Ljava/lang/Class;Lcom/huawei/openalliance/ad/ppskit/handlers/ah;[Ljava/lang/String;)I

    return-void
.end method
