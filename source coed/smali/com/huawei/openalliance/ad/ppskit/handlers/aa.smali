###### Class com.huawei.openalliance.ad.ppskit.handlers.aa (com.huawei.openalliance.ad.ppskit.handlers.aa)
.class public Lcom/huawei/openalliance/ad/ppskit/handlers/aa;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/kh;


# static fields
.field private static final a:Ljava/lang/String; = "OaidRecordSpHandler"

.field private static final b:Ljava/lang/String; = "HiAd_OaidRecords"

.field private static d:Lcom/huawei/openalliance/ad/ppskit/kh;

.field private static final e:[B


# instance fields
.field private final c:Landroid/content/SharedPreferences;

.field private final f:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/aa;->e:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v1, v0, [B

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/aa;->f:[B

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    const-string v1, "HiAd_OaidRecords"

    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/aa;->c:Landroid/content/SharedPreferences;

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kh;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/aa;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kh;

    move-result-object p0

    return-object p0
.end method

.method private static b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kh;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/aa;->e:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/handlers/aa;->d:Lcom/huawei/openalliance/ad/ppskit/kh;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/handlers/aa;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/aa;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/handlers/aa;->d:Lcom/huawei/openalliance/ad/ppskit/kh;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/handlers/aa;->d:Lcom/huawei/openalliance/ad/ppskit/kh;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method


# virtual methods
.method public a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/OaidRecord;
    .registers 8

    const-string v0, "oaid record do not exist for: "

    const-string v1, "OaidRecordSpHandler"

    const-string v2, "getOaidRecord, key:%s"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_17

    return-object v2

    :cond_17
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/aa;->f:[B

    monitor-enter v1

    :try_start_1a
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/aa;->c:Landroid/content/SharedPreferences;

    const-string v5, ""

    invoke-interface {v3, p1, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3d

    const-string v3, "OaidRecordSpHandler"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    monitor-exit v1

    return-object v2

    :catchall_3b
    move-exception p1

    goto :goto_49

    :cond_3d
    const-class p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/OaidRecord;

    new-array v0, v4, [Ljava/lang/Class;

    invoke-static {v3, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/OaidRecord;

    monitor-exit v1

    return-object p1

    :goto_49
    monitor-exit v1
    :try_end_4a
    .catchall {:try_start_1a .. :try_end_4a} :catchall_3b

    throw p1
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/OaidRecord;)V
    .registers 7

    const-string v0, "OaidRecordSpHandler"

    const-string v1, "saveOaidRecord, key:%s"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3c

    if-nez p2, :cond_16

    goto :goto_3c

    :cond_16
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_28

    const-string p1, "OaidRecordSpHandler"

    const-string p2, "oaid record is null"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_28
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/aa;->f:[B

    monitor-enter v0

    :try_start_2b
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/aa;->c:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_39
    move-exception p1

    monitor-exit v0
    :try_end_3b
    .catchall {:try_start_2b .. :try_end_3b} :catchall_39

    throw p1

    :cond_3c
    :goto_3c
    return-void
.end method
