###### Class com.huawei.openalliance.ad.ppskit.nt (com.huawei.openalliance.ad.ppskit.nt)
.class public Lcom/huawei/openalliance/ad/ppskit/nt;
.super Ljava/lang/Object;


# static fields
.field private static final a:I = 0x64

.field private static final b:[B

.field private static c:Lcom/huawei/openalliance/ad/ppskit/nt;


# instance fields
.field private d:I

.field private e:Lcom/huawei/openalliance/ad/ppskit/handlers/r;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/nt;->b:[B

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/r;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/r;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/nt;->e:Lcom/huawei/openalliance/ad/ppskit/handlers/r;

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/nt;
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/nt;->b(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/nt;

    move-result-object p0

    return-object p0
.end method

.method private static b(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/nt;
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/nt;->b:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/nt;->c:Lcom/huawei/openalliance/ad/ppskit/nt;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/nt;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/nt;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/nt;->c:Lcom/huawei/openalliance/ad/ppskit/nt;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_23

    :cond_11
    :goto_11
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/nt;->c:Lcom/huawei/openalliance/ad/ppskit/nt;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->I(Ljava/lang/String;)I

    move-result p0

    mul-int/lit8 p0, p0, 0x64

    iput p0, v1, Lcom/huawei/openalliance/ad/ppskit/nt;->d:I

    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/nt;->c:Lcom/huawei/openalliance/ad/ppskit/nt;

    monitor-exit v0

    return-object p0

    :goto_23
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_f

    throw p0
.end method


# virtual methods
.method public declared-synchronized a(ILjava/lang/String;)Z
    .registers 7

    monitor-enter p0

    :try_start_1
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_41

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/nt;->d:I

    if-gtz v0, :cond_d

    goto :goto_41

    :cond_d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/nt;->e:Lcom/huawei/openalliance/ad/ppskit/handlers/r;

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/r;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventMonitorRecord;

    move-result-object v0

    if-nez v0, :cond_31

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventMonitorRecord;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventMonitorRecord;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventMonitorRecord;->a(J)V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventMonitorRecord;->a(I)V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventMonitorRecord;->b(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/nt;->e:Lcom/huawei/openalliance/ad/ppskit/handlers/r;

    iget p2, p0, Lcom/huawei/openalliance/ad/ppskit/nt;->d:I

    invoke-virtual {p1, v0, p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/r;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventMonitorRecord;I)V

    goto :goto_3f

    :catchall_2f
    move-exception p1

    goto :goto_43

    :cond_31
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/nt;->e:Lcom/huawei/openalliance/ad/ppskit/handlers/r;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventMonitorRecord;->d()Ljava/lang/String;

    move-result-object p2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, p2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/r;->a(Ljava/lang/String;J)V
    :try_end_3e
    .catchall {:try_start_1 .. :try_end_3e} :catchall_2f

    const/4 v1, 0x1

    :goto_3f
    monitor-exit p0

    return v1

    :cond_41
    :goto_41
    monitor-exit p0

    return v1

    :goto_43
    :try_start_43
    monitor-exit p0
    :try_end_44
    .catchall {:try_start_43 .. :try_end_44} :catchall_2f

    throw p1
.end method
