###### Class com.huawei.openalliance.ad.ppskit.xr (com.huawei.openalliance.ad.ppskit.xr)
.class public Lcom/huawei/openalliance/ad/ppskit/xr;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "com.uodis.opendevice.OPENIDS_SERVICE"

.field private static final b:Ljava/lang/String; = "OAIDServiceManager"

.field private static final c:Ljava/lang/String; = "oaid_timeout_task"

.field private static final d:J = 0x190L

.field private static e:Lcom/huawei/openalliance/ad/ppskit/xr; = null

.field private static final f:[B

.field private static final g:[B

.field private static final q:I = 0x186a0


# instance fields
.field private h:Lcom/huawei/openalliance/ad/ppskit/zv;

.field private i:Landroid/content/Context;

.field private j:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/ppskit/xr$b;",
            ">;"
        }
    .end annotation
.end field

.field private k:Z

.field private final l:[B

.field private final m:Ljava/lang/String;

.field private n:J

.field private o:Lcom/huawei/openalliance/ad/ppskit/ay;

.field private p:I

.field private r:Landroid/content/ServiceConnection;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x0

    new-array v1, v0, [B

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/xr;->f:[B

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/xr;->g:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->j:Ljava/util/Set;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->k:Z

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->l:[B

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "oaid_timeout_task"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->m:Ljava/lang/String;

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->n:J

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/xr$5;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/xr$5;-><init>(Lcom/huawei/openalliance/ad/ppskit/xr;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->r:Landroid/content/ServiceConnection;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->i:Landroid/content/Context;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ao;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->o:Lcom/huawei/openalliance/ad/ppskit/ay;

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/xr;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/xr;->f:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/xr;->e:Lcom/huawei/openalliance/ad/ppskit/xr;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/xr;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/xr;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/xr;->e:Lcom/huawei/openalliance/ad/ppskit/xr;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/xr;->e:Lcom/huawei/openalliance/ad/ppskit/xr;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method private a(J)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->m:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/xr;->a(Z)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/xr$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/xr$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/xr;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->m:Ljava/lang/String;

    invoke-static {v0, v1, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/xr;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/xr;->e()V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/xr;Lcom/huawei/openalliance/ad/ppskit/xr$b;J)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/xr;->b(Lcom/huawei/openalliance/ad/ppskit/xr$b;J)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/xr;Lcom/huawei/openalliance/ad/ppskit/zv;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/xr;->a(Lcom/huawei/openalliance/ad/ppskit/zv;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/xr;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/xr;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/xr;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/xr;->a(Z)V

    return-void
.end method

.method private declared-synchronized a(Lcom/huawei/openalliance/ad/ppskit/zv;)V
    .registers 2

    monitor-enter p0

    :try_start_1
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->h:Lcom/huawei/openalliance/ad/ppskit/zv;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-void

    :catchall_5
    move-exception p1

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw p1
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;)V
    .registers 14

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->n:J

    sub-long v6, v0, v2

    const-wide/32 v0, 0x186a0

    cmp-long v2, v6, v0

    if-lez v2, :cond_10

    return-void

    :cond_10
    iget v10, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->p:I

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/4 v0, 0x1

    aput-object p2, v1, v0

    const-string v0, "OAIDServiceManager"

    const-string v2, "aidl bind duration: %s msg: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/xr$4;

    move-object v5, p0

    move-object v8, p1

    move-object v9, p2

    invoke-direct/range {v4 .. v10}, Lcom/huawei/openalliance/ad/ppskit/xr$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/xr;JLjava/lang/String;Ljava/lang/String;I)V

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->f(Ljava/lang/Runnable;)V

    const-wide/16 p1, -0x1

    iput-wide p1, v5, Lcom/huawei/openalliance/ad/ppskit/xr;->n:J

    const/4 p1, -0x1

    iput p1, v5, Lcom/huawei/openalliance/ad/ppskit/xr;->p:I

    return-void
.end method

.method private a(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->l:[B

    monitor-enter v0

    :try_start_3
    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->k:Z

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p1
.end method

.method public static synthetic a()[B
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/xr;->g:[B

    return-object v0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/xr;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->i:Landroid/content/Context;

    return-object p0
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/xr$b;J)V
    .registers 4

    invoke-direct {p0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/xr;->a(J)V

    sget-object p2, Lcom/huawei/openalliance/ad/ppskit/xr;->g:[B

    monitor-enter p2

    :try_start_6
    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->j:Ljava/util/Set;

    invoke-interface {p3, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    monitor-exit p2
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_35

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->i:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/xu;->a(Landroid/content/Context;)Landroid/util/Pair;

    move-result-object p2

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->m:Ljava/lang/String;

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/xr;->b()Z

    move-result p3

    if-eqz p3, :cond_25

    const-string p1, "OAIDServiceManager"

    const-string p2, "provider timeout"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_25
    iget-object p3, p2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p3, Ljava/lang/String;

    iget-object p2, p2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {p1, p3, p2}, Lcom/huawei/openalliance/ad/ppskit/xr$b;->a(Ljava/lang/String;Z)V

    return-void

    :catchall_35
    move-exception p1

    :try_start_36
    monitor-exit p2
    :try_end_37
    .catchall {:try_start_36 .. :try_end_37} :catchall_35

    throw p1
.end method

.method private b()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->l:[B

    monitor-enter v0

    :try_start_3
    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->k:Z

    monitor-exit v0

    return v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/xr;)Lcom/huawei/openalliance/ad/ppskit/ay;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->o:Lcom/huawei/openalliance/ad/ppskit/ay;

    return-object p0
.end method

.method private declared-synchronized c()Lcom/huawei/openalliance/ad/ppskit/zv;
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->h:Lcom/huawei/openalliance/ad/ppskit/zv;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-object v0

    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method private c(Lcom/huawei/openalliance/ad/ppskit/xr$b;J)V
    .registers 9

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/xr;->c()Lcom/huawei/openalliance/ad/ppskit/zv;

    move-result-object v0

    if-nez v0, :cond_30

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->n:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gez v4, :cond_1a

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->n:J

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/xr$b;->b()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->p:I

    :cond_1a
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/xr;->g:[B

    monitor-enter v1

    :try_start_1d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->j:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    monitor-exit v1
    :try_end_23
    .catchall {:try_start_1d .. :try_end_23} :catchall_2d

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/xr;->d()Z

    move-result p1

    if-eqz p1, :cond_2c

    invoke-direct {p0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/xr;->a(J)V

    :cond_2c
    return-void

    :catchall_2d
    move-exception p1

    :try_start_2e
    monitor-exit v1
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_2d

    throw p1

    :cond_30
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/xr$a;

    invoke-direct {p2, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/xr$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/xr$b;Lcom/huawei/openalliance/ad/ppskit/zv;)V

    const/4 p1, 0x2

    const/4 p3, 0x0

    invoke-static {p2, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;IZ)V

    return-void
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/xr;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->m:Ljava/lang/String;

    return-object p0
.end method

.method private d()Z
    .registers 12

    const-string v0, "OAIDServiceManager"

    const-string v1, "bindService "

    const/4 v2, 0x0

    :try_start_5
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, Landroid/content/Intent;

    const-string v4, "com.uodis.opendevice.OPENIDS_SERVICE"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->i:Landroid/content/Context;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->i:Landroid/content/Context;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    move-result v5

    const/4 v6, 0x1

    if-nez v5, :cond_57

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->i:Landroid/content/Context;

    invoke-static {v5, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    const-string v8, "is sign empty: %s"

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    new-array v10, v6, [Ljava/lang/Object;

    aput-object v9, v10, v2

    invoke-static {v0, v8, v10}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez v7, :cond_57

    iget-object v7, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->i:Landroid/content/Context;

    invoke-static {v7, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/constant/ga;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_57

    return v2

    :catch_53
    move-exception v3

    goto :goto_78

    :catch_55
    move-exception v1

    goto :goto_8e

    :cond_57
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->i:Landroid/content/Context;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->r:Landroid/content/ServiceConnection;

    invoke-virtual {v4, v3, v5, v6}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v3

    const-string v4, "bind service result: %s"

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v5, v6, v2

    invoke-static {v0, v4, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez v3, :cond_77

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/xr;->e()V

    const-string v4, "bind result false"

    const/4 v5, 0x0

    invoke-direct {p0, v5, v4}, Lcom/huawei/openalliance/ad/ppskit/xr;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_77
    .catch Ljava/lang/SecurityException; {:try_start_5 .. :try_end_77} :catch_55
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_77} :catch_53

    :cond_77
    return v3

    :goto_78
    invoke-static {v3, v1, v0}, Lcom/applovin/impl/mediation/ads/d;->e(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/xr;->e()V

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    :goto_8a
    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/xr;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_a3

    :goto_8e
    const-string v3, "bindService SecurityException"

    invoke-static {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/xr;->e()V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    goto :goto_8a

    :goto_a3
    return v2
.end method

.method private e()V
    .registers 6

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/xr;->g:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->j:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_24

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/xr$b;

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/xr$3;

    invoke-direct {v3, p0, v2}, Lcom/huawei/openalliance/ad/ppskit/xr$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/xr;Lcom/huawei/openalliance/ad/ppskit/xr$b;)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V
    :try_end_1d
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_1d} :catch_22
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_1d} :catch_20
    .catchall {:try_start_3 .. :try_end_1d} :catchall_1e

    goto :goto_9

    :catchall_1e
    move-exception v1

    goto :goto_6c

    :catch_20
    move-exception v1

    goto :goto_2c

    :catch_22
    move-exception v1

    goto :goto_4b

    :cond_24
    :goto_24
    :try_start_24
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->j:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V
    :try_end_29
    .catchall {:try_start_24 .. :try_end_29} :catchall_2a

    goto :goto_6a

    :catchall_2a
    move-exception v1

    goto :goto_72

    :goto_2c
    :try_start_2c
    const-string v2, "OAIDServiceManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "notifyOaidAcquireFail "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_24

    :goto_4b
    const-string v2, "OAIDServiceManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "notifyOaidAcquireFail RuntimeException "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_69
    .catchall {:try_start_2c .. :try_end_69} :catchall_1e

    goto :goto_24

    :goto_6a
    :try_start_6a
    monitor-exit v0

    return-void

    :goto_6c
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->j:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    throw v1

    :goto_72
    monitor-exit v0
    :try_end_73
    .catchall {:try_start_6a .. :try_end_73} :catchall_2a

    throw v1
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/xr;)Z
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/xr;->b()Z

    move-result p0

    return p0
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/xr;)Lcom/huawei/openalliance/ad/ppskit/zv;
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/xr;->c()Lcom/huawei/openalliance/ad/ppskit/zv;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/ppskit/xr;)Ljava/util/Set;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->j:Ljava/util/Set;

    return-object p0
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/xr$b;)V
    .registers 4

    const-wide/16 v0, 0x190

    invoke-virtual {p0, p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/xr;->a(Lcom/huawei/openalliance/ad/ppskit/xr$b;J)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/xr$b;J)V
    .registers 6

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->i:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->i:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->ca(Ljava/lang/String;)I

    move-result v0

    const-string v1, "OAIDServiceManager"

    if-nez v0, :cond_2d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xr;->i:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/xu;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2d

    const-string v0, "requireOaid via provider"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/xr$1;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/xr$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/xr;Lcom/huawei/openalliance/ad/ppskit/xr$b;J)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    return-void

    :cond_2d
    const-string v0, "requireOaid via aidl"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/xr;->c(Lcom/huawei/openalliance/ad/ppskit/xr$b;J)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.xr.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.xr$1)
.class Lcom/huawei/openalliance/ad/ppskit/xr$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/xr$b;

.field final synthetic b:J

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/xr;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/xr;Lcom/huawei/openalliance/ad/ppskit/xr$b;J)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xr$1;->c:Lcom/huawei/openalliance/ad/ppskit/xr;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/xr$1;->a:Lcom/huawei/openalliance/ad/ppskit/xr$b;

    iput-wide p3, p0, Lcom/huawei/openalliance/ad/ppskit/xr$1;->b:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xr$1;->c:Lcom/huawei/openalliance/ad/ppskit/xr;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xr$1;->a:Lcom/huawei/openalliance/ad/ppskit/xr$b;

    iget-wide v2, p0, Lcom/huawei/openalliance/ad/ppskit/xr$1;->b:J

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/xr;->a(Lcom/huawei/openalliance/ad/ppskit/xr;Lcom/huawei/openalliance/ad/ppskit/xr$b;J)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.xr.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.xr$2)
.class Lcom/huawei/openalliance/ad/ppskit/xr$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/xr;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/xr;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xr$2;->a:Lcom/huawei/openalliance/ad/ppskit/xr;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/xr$2$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/xr$2$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/xr$2;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.xr.AnonymousClass2.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.xr$2$1)
.class Lcom/huawei/openalliance/ad/ppskit/xr$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/xr$2;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/xr$2;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xr$2$1;->a:Lcom/huawei/openalliance/ad/ppskit/xr$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "bind timeout "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OAIDServiceManager"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xr$2$1;->a:Lcom/huawei/openalliance/ad/ppskit/xr$2;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/xr$2;->a:Lcom/huawei/openalliance/ad/ppskit/xr;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/xr;->a(Lcom/huawei/openalliance/ad/ppskit/xr;Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xr$2$1;->a:Lcom/huawei/openalliance/ad/ppskit/xr$2;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/xr$2;->a:Lcom/huawei/openalliance/ad/ppskit/xr;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/xr;->a(Lcom/huawei/openalliance/ad/ppskit/xr;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.xr.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.xr$3)
.class Lcom/huawei/openalliance/ad/ppskit/xr$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/xr$b;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/xr;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/xr;Lcom/huawei/openalliance/ad/ppskit/xr$b;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xr$3;->b:Lcom/huawei/openalliance/ad/ppskit/xr;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/xr$3;->a:Lcom/huawei/openalliance/ad/ppskit/xr$b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xr$3;->a:Lcom/huawei/openalliance/ad/ppskit/xr$b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/xr$b;->a()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.xr.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.xr$4)
.class Lcom/huawei/openalliance/ad/ppskit/xr$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:I

.field final synthetic e:Lcom/huawei/openalliance/ad/ppskit/xr;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/xr;JLjava/lang/String;Ljava/lang/String;I)V
    .registers 7

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xr$4;->e:Lcom/huawei/openalliance/ad/ppskit/xr;

    iput-wide p2, p0, Lcom/huawei/openalliance/ad/ppskit/xr$4;->a:J

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/xr$4;->b:Ljava/lang/String;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/xr$4;->c:Ljava/lang/String;

    iput p6, p0, Lcom/huawei/openalliance/ad/ppskit/xr$4;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xr$4;->e:Lcom/huawei/openalliance/ad/ppskit/xr;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/xr;->c(Lcom/huawei/openalliance/ad/ppskit/xr;)Lcom/huawei/openalliance/ad/ppskit/ay;

    move-result-object v1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xr$4;->e:Lcom/huawei/openalliance/ad/ppskit/xr;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/xr;->b(Lcom/huawei/openalliance/ad/ppskit/xr;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    iget-wide v4, p0, Lcom/huawei/openalliance/ad/ppskit/xr$4;->a:J

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/xr$4;->b:Ljava/lang/String;

    iget-object v7, p0, Lcom/huawei/openalliance/ad/ppskit/xr$4;->c:Ljava/lang/String;

    iget v8, p0, Lcom/huawei/openalliance/ad/ppskit/xr$4;->d:I

    const-string v3, "43"

    invoke-interface/range {v1 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ay;->a(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.xr.AnonymousClass5 (com.huawei.openalliance.ad.ppskit.xr$5)
.class Lcom/huawei/openalliance/ad/ppskit/xr$5;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/xr;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/xr;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xr$5;->a:Lcom/huawei/openalliance/ad/ppskit/xr;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 9

    const-string p1, "OAIDServiceManager"

    const-string v0, "get OpenDeviceIdentifierService error:"

    const-string v1, "OAID service connected "

    :try_start_6
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/xr$5;->a:Lcom/huawei/openalliance/ad/ppskit/xr;

    const/4 v3, 0x0

    invoke-static {v2, v3, v3}, Lcom/huawei/openalliance/ad/ppskit/xr;->a(Lcom/huawei/openalliance/ad/ppskit/xr;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/xr$5;->a:Lcom/huawei/openalliance/ad/ppskit/xr;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/xr;->d(Lcom/huawei/openalliance/ad/ppskit/xr;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_28
    .catchall {:try_start_6 .. :try_end_28} :catchall_3e

    :try_start_28
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/zv$b;->a(Landroid/os/IBinder;)Lcom/huawei/openalliance/ad/ppskit/zv;

    move-result-object v3
    :try_end_2c
    .catch Ljava/lang/RuntimeException; {:try_start_28 .. :try_end_2c} :catch_40
    .catchall {:try_start_28 .. :try_end_2c} :catchall_2d

    goto :goto_4a

    :catchall_2d
    move-exception p2

    :try_start_2e
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    :goto_36
    invoke-virtual {v0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4a

    :catchall_3e
    move-exception p2

    goto :goto_6c

    :catch_40
    move-exception p2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    goto :goto_36

    :goto_4a
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/xr$5;->a:Lcom/huawei/openalliance/ad/ppskit/xr;

    invoke-static {p2, v3}, Lcom/huawei/openalliance/ad/ppskit/xr;->a(Lcom/huawei/openalliance/ad/ppskit/xr;Lcom/huawei/openalliance/ad/ppskit/zv;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/xr$5;->a:Lcom/huawei/openalliance/ad/ppskit/xr;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/xr;->e(Lcom/huawei/openalliance/ad/ppskit/xr;)Z

    move-result p2

    if-eqz p2, :cond_5d

    const-string p2, "oaid require is already timeout"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_7f

    :cond_5d
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/xr$5;->a:Lcom/huawei/openalliance/ad/ppskit/xr;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/xr;->f(Lcom/huawei/openalliance/ad/ppskit/xr;)Lcom/huawei/openalliance/ad/ppskit/zv;

    move-result-object p2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/xr$5$1;

    invoke-direct {v0, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/xr$5$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/xr$5;Lcom/huawei/openalliance/ad/ppskit/zv;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V
    :try_end_6b
    .catchall {:try_start_2e .. :try_end_6b} :catchall_3e

    goto :goto_7f

    :goto_6c
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const-string p2, "Oaid Service, service error: %s"

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_7f
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 3

    const-string p1, "OAIDServiceManager"

    const-string v0, "OAID service disconnected"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xr$5;->a:Lcom/huawei/openalliance/ad/ppskit/xr;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/xr;->a(Lcom/huawei/openalliance/ad/ppskit/xr;Lcom/huawei/openalliance/ad/ppskit/zv;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.xr.AnonymousClass5.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.xr$5$1)
.class Lcom/huawei/openalliance/ad/ppskit/xr$5$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/zv;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/xr$5;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/xr$5;Lcom/huawei/openalliance/ad/ppskit/zv;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xr$5$1;->b:Lcom/huawei/openalliance/ad/ppskit/xr$5;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/xr$5$1;->a:Lcom/huawei/openalliance/ad/ppskit/zv;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xr$5$1;->a:Lcom/huawei/openalliance/ad/ppskit/zv;

    if-eqz v0, :cond_7c

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/xr;->a()[B

    move-result-object v0

    monitor-enter v0

    :try_start_9
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xr$5$1;->a:Lcom/huawei/openalliance/ad/ppskit/zv;

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/zv;->a()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/xr$5$1;->a:Lcom/huawei/openalliance/ad/ppskit/zv;

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ppskit/zv;->b()Z

    move-result v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/xr$5$1;->b:Lcom/huawei/openalliance/ad/ppskit/xr$5;

    iget-object v3, v3, Lcom/huawei/openalliance/ad/ppskit/xr$5;->a:Lcom/huawei/openalliance/ad/ppskit/xr;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/xr;->g(Lcom/huawei/openalliance/ad/ppskit/xr;)Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_21
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_33

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/huawei/openalliance/ad/ppskit/xr$b;

    invoke-virtual {v4, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/xr$b;->a(Ljava/lang/String;Z)V
    :try_end_30
    .catchall {:try_start_9 .. :try_end_30} :catchall_31

    goto :goto_21

    :catchall_31
    move-exception v1

    goto :goto_41

    :cond_33
    :try_start_33
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xr$5$1;->b:Lcom/huawei/openalliance/ad/ppskit/xr$5;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/xr$5;->a:Lcom/huawei/openalliance/ad/ppskit/xr;

    :goto_37
    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/xr;->g(Lcom/huawei/openalliance/ad/ppskit/xr;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->clear()V
    :try_end_3e
    .catchall {:try_start_33 .. :try_end_3e} :catchall_3f

    goto :goto_6b

    :catchall_3f
    move-exception v1

    goto :goto_7a

    :goto_41
    :try_start_41
    const-string v2, "OAIDServiceManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "get oaid Exception: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xr$5$1;->b:Lcom/huawei/openalliance/ad/ppskit/xr$5;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/xr$5;->a:Lcom/huawei/openalliance/ad/ppskit/xr;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/xr;->a(Lcom/huawei/openalliance/ad/ppskit/xr;)V
    :try_end_66
    .catchall {:try_start_41 .. :try_end_66} :catchall_6d

    :try_start_66
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xr$5$1;->b:Lcom/huawei/openalliance/ad/ppskit/xr$5;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/xr$5;->a:Lcom/huawei/openalliance/ad/ppskit/xr;

    goto :goto_37

    :goto_6b
    monitor-exit v0

    return-void

    :catchall_6d
    move-exception v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/xr$5$1;->b:Lcom/huawei/openalliance/ad/ppskit/xr$5;

    iget-object v2, v2, Lcom/huawei/openalliance/ad/ppskit/xr$5;->a:Lcom/huawei/openalliance/ad/ppskit/xr;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/xr;->g(Lcom/huawei/openalliance/ad/ppskit/xr;)Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    throw v1

    :goto_7a
    monitor-exit v0
    :try_end_7b
    .catchall {:try_start_66 .. :try_end_7b} :catchall_3f

    throw v1

    :cond_7c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xr$5$1;->b:Lcom/huawei/openalliance/ad/ppskit/xr$5;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/xr$5;->a:Lcom/huawei/openalliance/ad/ppskit/xr;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/xr;->a(Lcom/huawei/openalliance/ad/ppskit/xr;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.xr.a (com.huawei.openalliance.ad.ppskit.xr$a)
.class Lcom/huawei/openalliance/ad/ppskit/xr$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Lcom/huawei/openalliance/ad/ppskit/xr$b;

.field private b:Lcom/huawei/openalliance/ad/ppskit/zv;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/xr$b;Lcom/huawei/openalliance/ad/ppskit/zv;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xr$a;->a:Lcom/huawei/openalliance/ad/ppskit/xr$b;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/xr$a;->b:Lcom/huawei/openalliance/ad/ppskit/zv;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    const-string v0, "OAIDServiceManager"

    :try_start_2
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xr$a;->a:Lcom/huawei/openalliance/ad/ppskit/xr$b;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/xr$a;->b:Lcom/huawei/openalliance/ad/ppskit/zv;

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ppskit/zv;->a()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/xr$a;->b:Lcom/huawei/openalliance/ad/ppskit/zv;

    invoke-interface {v3}, Lcom/huawei/openalliance/ad/ppskit/zv;->b()Z

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/xr$b;->a(Ljava/lang/String;Z)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_13} :catch_1f
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_13} :catch_14

    return-void

    :catch_14
    const-string v1, "requireOaid exception"

    :goto_16
    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xr$a;->a:Lcom/huawei/openalliance/ad/ppskit/xr$b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/xr$b;->a()V

    goto :goto_22

    :catch_1f
    const-string v1, "requireOaid RemoteException"

    goto :goto_16

    :goto_22
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.xr.b (com.huawei.openalliance.ad.ppskit.xr$b)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/xr$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "b"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract a()V
.end method

.method public abstract a(Ljava/lang/String;Z)V
.end method

.method public b()I
    .registers 2

    const/4 v0, -0x1

    return v0
.end method
