###### Class com.huawei.openalliance.ad.ppskit.la (com.huawei.openalliance.ad.ppskit.la)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/la;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/ky$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<SERVICE::",
        "Landroid/os/IInterface;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ppskit/ky$a;"
    }
.end annotation


# static fields
.field protected static final a:J = 0xbb8L

.field private static final d:Ljava/lang/String; = "install_service_timeout_task"


# instance fields
.field protected b:Landroid/content/Context;

.field protected c:Lcom/huawei/openalliance/ad/ppskit/ky;

.field private final e:Ljava/lang/String;

.field private f:Landroid/os/IInterface;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TSERVICE;"
        }
    .end annotation
.end field

.field private g:Z

.field private final h:[B

.field private i:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/ppskit/la$a;",
            ">;"
        }
    .end annotation
.end field

.field private j:J

.field private k:Lcom/huawei/openalliance/ad/ppskit/ao;

.field private l:Landroid/content/ServiceConnection;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "install_service_timeout_task"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/la;->e:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/la;->g:Z

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/la;->h:[B

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/la;->i:Ljava/util/Set;

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/la;->j:J

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/la$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/la$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/la;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/la;->l:Landroid/content/ServiceConnection;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/la;->b:Landroid/content/Context;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ao;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/la;->k:Lcom/huawei/openalliance/ad/ppskit/ao;

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/ky;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/la;->a()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0, p0}, Lcom/huawei/openalliance/ad/ppskit/ky;-><init>(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ky$a;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/la;->c:Lcom/huawei/openalliance/ad/ppskit/ky;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/la;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/la;->e:Ljava/lang/String;

    return-object p0
.end method

.method private a(J)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/la;->e:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/la;->a(Z)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/la$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/la$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/la;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/la;->e:Ljava/lang/String;

    invoke-static {v0, v1, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void
.end method

.method private declared-synchronized a(Landroid/os/IInterface;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TSERVICE;)V"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/la;->f:Landroid/os/IInterface;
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

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/la;Landroid/os/IInterface;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/la;->a(Landroid/os/IInterface;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/la;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/la;->a(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/la;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/la;->a(Z)V

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .registers 6

    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/la;->i:Ljava/util/Set;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/la;->i:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_11
    if-ge v2, v1, :cond_21

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lcom/huawei/openalliance/ad/ppskit/la$a;

    invoke-virtual {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/la$a;->a(Ljava/lang/String;)V
    :try_end_1e
    .catchall {:try_start_0 .. :try_end_1e} :catchall_1f

    goto :goto_11

    :catchall_1f
    move-exception p1

    goto :goto_27

    :cond_21
    :goto_21
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/la;->i:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    return-void

    :goto_27
    :try_start_27
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/la;->a()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyServiceCallFail "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_47
    .catchall {:try_start_27 .. :try_end_47} :catchall_48

    goto :goto_21

    :catchall_48
    move-exception p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/la;->i:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    throw p1
.end method

.method private a(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/la;->h:[B

    monitor-enter v0

    :try_start_3
    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/la;->g:Z

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p1
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/la;)Z
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/la;->k()Z

    move-result p0

    return p0
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/la;)Landroid/os/IInterface;
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/la;->m()Landroid/os/IInterface;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/la;)Ljava/util/Set;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/la;->i:Ljava/util/Set;

    return-object p0
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/la;)Lcom/huawei/openalliance/ad/ppskit/ao;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/la;->k:Lcom/huawei/openalliance/ad/ppskit/ao;

    return-object p0
.end method

.method private k()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/la;->h:[B

    monitor-enter v0

    :try_start_3
    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/la;->g:Z

    monitor-exit v0

    return v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method private l()Z
    .registers 12

    const-string v0, "bindService "

    const/4 v1, 0x0

    :try_start_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/la;->a()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/la;->e()V

    new-instance v2, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/la;->b()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/la;->c()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/la;->b:Landroid/content/Context;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_66

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->a(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_66

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/la;->b:Landroid/content/Context;

    invoke-static {v4, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/la;->a()Ljava/lang/String;

    move-result-object v7

    const-string v8, "is sign empty: %s"

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    new-array v10, v5, [Ljava/lang/Object;

    aput-object v9, v10, v1

    invoke-static {v7, v8, v10}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez v6, :cond_66

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/la;->b:Landroid/content/Context;

    invoke-static {v6, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/constant/ga;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_66

    return v1

    :catch_62
    move-exception v2

    goto :goto_8d

    :catch_64
    move-exception v0

    goto :goto_bf

    :cond_66
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/la;->b:Landroid/content/Context;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/la;->l:Landroid/content/ServiceConnection;

    invoke-virtual {v3, v2, v4, v5}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/la;->a()Ljava/lang/String;

    move-result-object v3

    const-string v4, "bind service result: %s"

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v6, v5, v1

    invoke-static {v3, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez v2, :cond_8c

    const-string v3, "bind service failed"

    invoke-direct {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/la;->a(Ljava/lang/String;)V

    const-string v3, "bind result false"

    const/4 v4, 0x0

    invoke-virtual {p0, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/la;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_8c
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_8c} :catch_64
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_8c} :catch_62

    :cond_8c
    return v2

    :goto_8d
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/la;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/la;->a(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/la;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_da

    :goto_bf
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/la;->a()Ljava/lang/String;

    move-result-object v2

    const-string v3, "bindService SecurityException"

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/la;->a(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/la;->a(Ljava/lang/String;Ljava/lang/String;)V

    :goto_da
    return v1
.end method

.method private declared-synchronized m()Landroid/os/IInterface;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TSERVICE;"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/la;->f:Landroid/os/IInterface;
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


# virtual methods
.method public abstract a(Landroid/os/IBinder;)Landroid/os/IInterface;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/IBinder;",
            ")TSERVICE;"
        }
    .end annotation
.end method

.method public a()Ljava/lang/String;
    .registers 2

    const-string v0, ""

    return-object v0
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/la$a;J)V
    .registers 9

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/la;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, "handleTask"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/la;->c:Lcom/huawei/openalliance/ad/ppskit/ky;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/la$a;->a(Lcom/huawei/openalliance/ad/ppskit/ky;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/la;->c:Lcom/huawei/openalliance/ad/ppskit/ky;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/ky;->a()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/la;->m()Landroid/os/IInterface;

    move-result-object v0

    if-nez v0, :cond_3c

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/la;->j:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gez v4, :cond_27

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/la;->j:J

    :cond_27
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/la;->i:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/la;->l()Z

    move-result p1

    if-eqz p1, :cond_3b

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/la;->g()Z

    move-result p1

    if-eqz p1, :cond_3b

    invoke-direct {p0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/la;->a(J)V

    :cond_3b
    return-void

    :cond_3c
    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/la$a;->a(Landroid/os/IInterface;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)V
    .registers 13

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/la;->i()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/huawei/openalliance/ad/ppskit/la;->j:J

    sub-long v6, v0, v2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/la;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const/4 v1, 0x1

    aput-object p2, v2, v1

    const-string v1, "aidl bind duration: %s msg: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/la$3;

    move-object v5, p0

    move-object v8, p1

    move-object v9, p2

    invoke-direct/range {v4 .. v9}, Lcom/huawei/openalliance/ad/ppskit/la$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/la;JLjava/lang/String;Ljava/lang/String;)V

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->f(Ljava/lang/Runnable;)V

    const-wide/16 p1, -0x1

    iput-wide p1, v5, Lcom/huawei/openalliance/ad/ppskit/la;->j:J

    return-void
.end method

.method public abstract b()Ljava/lang/String;
.end method

.method public abstract c()Ljava/lang/String;
.end method

.method public declared-synchronized d()V
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/la;->b:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/la;->l:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/la;->f:Landroid/os/IInterface;
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_d

    monitor-exit p0

    return-void

    :catchall_d
    move-exception v0

    :try_start_e
    monitor-exit p0
    :try_end_f
    .catchall {:try_start_e .. :try_end_f} :catchall_d

    throw v0
.end method

.method public abstract e()V
.end method

.method public abstract f()V
.end method

.method public g()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public abstract h()Ljava/lang/String;
.end method

.method public abstract i()Z
.end method

.method public abstract j()Ljava/lang/String;
.end method

###### Class com.huawei.openalliance.ad.ppskit.la.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.la$1)
.class Lcom/huawei/openalliance/ad/ppskit/la$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/la;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/la;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/la$1;->a:Lcom/huawei/openalliance/ad/ppskit/la;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/la$1;->a:Lcom/huawei/openalliance/ad/ppskit/la;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/la;->a()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "bind timeout "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/la$1;->a:Lcom/huawei/openalliance/ad/ppskit/la;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/la;->a(Lcom/huawei/openalliance/ad/ppskit/la;Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/la$1;->a:Lcom/huawei/openalliance/ad/ppskit/la;

    const-string v1, "service bind timeout"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/la;->a(Lcom/huawei/openalliance/ad/ppskit/la;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.la.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.la$2)
.class Lcom/huawei/openalliance/ad/ppskit/la$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/la;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/la;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/la$2;->a:Lcom/huawei/openalliance/ad/ppskit/la;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 8

    const-string v0, "PPS remote service connected "

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/la$2;->a:Lcom/huawei/openalliance/ad/ppskit/la;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/la;->h()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    const/4 v2, 0x0

    if-eqz p1, :cond_99

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/la$2;->a:Lcom/huawei/openalliance/ad/ppskit/la;

    invoke-virtual {p1, v2, v2}, Lcom/huawei/openalliance/ad/ppskit/la;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/la$2;->a:Lcom/huawei/openalliance/ad/ppskit/la;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/la;->a(Lcom/huawei/openalliance/ad/ppskit/la;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/la$2;->a:Lcom/huawei/openalliance/ad/ppskit/la;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/la;->a()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/la$2;->a:Lcom/huawei/openalliance/ad/ppskit/la;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/la;->a(Landroid/os/IBinder;)Landroid/os/IInterface;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/la$2;->a:Lcom/huawei/openalliance/ad/ppskit/la;

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/la;->a(Lcom/huawei/openalliance/ad/ppskit/la;Landroid/os/IInterface;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/la$2;->a:Lcom/huawei/openalliance/ad/ppskit/la;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/la;->f()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/la$2;->a:Lcom/huawei/openalliance/ad/ppskit/la;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/la;->g()Z

    move-result p1

    if-eqz p1, :cond_69

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/la$2;->a:Lcom/huawei/openalliance/ad/ppskit/la;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/la;->b(Lcom/huawei/openalliance/ad/ppskit/la;)Z

    move-result p1

    if-eqz p1, :cond_69

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/la$2;->a:Lcom/huawei/openalliance/ad/ppskit/la;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/la;->a()Ljava/lang/String;

    move-result-object p1

    const-string p2, "request is already timeout"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_67
    move-exception p1

    goto :goto_a6

    :cond_69
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/la$2;->a:Lcom/huawei/openalliance/ad/ppskit/la;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/la;->c(Lcom/huawei/openalliance/ad/ppskit/la;)Landroid/os/IInterface;

    move-result-object p1

    if-eqz p1, :cond_98

    new-instance p2, Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/la$2;->a:Lcom/huawei/openalliance/ad/ppskit/la;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/la;->d(Lcom/huawei/openalliance/ad/ppskit/la;)Ljava/util/Set;

    move-result-object v0

    invoke-direct {p2, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/la$2;->a:Lcom/huawei/openalliance/ad/ppskit/la;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/la;->d(Lcom/huawei/openalliance/ad/ppskit/la;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    :goto_8a
    if-ge v2, v0, :cond_98

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lcom/huawei/openalliance/ad/ppskit/la$a;

    invoke-virtual {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/la$a;->a(Landroid/os/IInterface;)V

    goto :goto_8a

    :cond_98
    return-void

    :cond_99
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/la$2;->a:Lcom/huawei/openalliance/ad/ppskit/la;

    const-string p2, "pps remote service name not match, disconnect service."

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/la;->a(Lcom/huawei/openalliance/ad/ppskit/la;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/la$2;->a:Lcom/huawei/openalliance/ad/ppskit/la;

    invoke-static {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/la;->a(Lcom/huawei/openalliance/ad/ppskit/la;Landroid/os/IInterface;)V
    :try_end_a5
    .catchall {:try_start_3 .. :try_end_a5} :catchall_67

    return-void

    :goto_a6
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/la$2;->a:Lcom/huawei/openalliance/ad/ppskit/la;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/la;->a()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v1

    const-string p1, "BaseASM Service, service error: %s"

    invoke-static {p2, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/la$2;->a:Lcom/huawei/openalliance/ad/ppskit/la;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/la;->a()Ljava/lang/String;

    move-result-object p1

    const-string v0, "PPS remote service disconnected"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/la$2;->a:Lcom/huawei/openalliance/ad/ppskit/la;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/la;->a(Lcom/huawei/openalliance/ad/ppskit/la;Landroid/os/IInterface;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.la.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.la$3)
.class Lcom/huawei/openalliance/ad/ppskit/la$3;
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

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/la;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/la;JLjava/lang/String;Ljava/lang/String;)V
    .registers 6

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/la$3;->d:Lcom/huawei/openalliance/ad/ppskit/la;

    iput-wide p2, p0, Lcom/huawei/openalliance/ad/ppskit/la$3;->a:J

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/la$3;->b:Ljava/lang/String;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/la$3;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/la$3;->d:Lcom/huawei/openalliance/ad/ppskit/la;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/la;->e(Lcom/huawei/openalliance/ad/ppskit/la;)Lcom/huawei/openalliance/ad/ppskit/ao;

    move-result-object v1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/la$3;->d:Lcom/huawei/openalliance/ad/ppskit/la;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/la;->b:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/la$3;->d:Lcom/huawei/openalliance/ad/ppskit/la;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/la;->j()Ljava/lang/String;

    move-result-object v3

    iget-wide v4, p0, Lcom/huawei/openalliance/ad/ppskit/la$3;->a:J

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/la$3;->b:Ljava/lang/String;

    iget-object v7, p0, Lcom/huawei/openalliance/ad/ppskit/la$3;->c:Ljava/lang/String;

    const/4 v8, -0x1

    invoke-virtual/range {v1 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ao;->a(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.la.a (com.huawei.openalliance.ad.ppskit.la$a)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/la$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<SERVICE::",
        "Landroid/os/IInterface;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private a:Lcom/huawei/openalliance/ad/ppskit/ky;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/la$a;)Lcom/huawei/openalliance/ad/ppskit/ky;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/la$a;->a:Lcom/huawei/openalliance/ad/ppskit/ky;

    return-object p0
.end method


# virtual methods
.method public abstract a(Landroid/os/IInterface;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TSERVICE;)V"
        }
    .end annotation
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/ky;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/la$a;->a:Lcom/huawei/openalliance/ad/ppskit/ky;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public finalize()V
    .registers 2

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/la$a$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/la$a$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/la$a;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.la.a.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.la$a$1)
.class Lcom/huawei/openalliance/ad/ppskit/la$a$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/la$a;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/la$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/la$a$1;->a:Lcom/huawei/openalliance/ad/ppskit/la$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/la$a$1;->a:Lcom/huawei/openalliance/ad/ppskit/la$a;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/la$a;->a(Lcom/huawei/openalliance/ad/ppskit/la$a;)Lcom/huawei/openalliance/ad/ppskit/ky;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/la$a$1;->a:Lcom/huawei/openalliance/ad/ppskit/la$a;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/la$a;->a(Lcom/huawei/openalliance/ad/ppskit/la$a;)Lcom/huawei/openalliance/ad/ppskit/ky;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/ky;->b()V

    :cond_11
    return-void
.end method
