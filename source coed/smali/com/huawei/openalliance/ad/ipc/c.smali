###### Class com.huawei.openalliance.ad.ipc.c (com.huawei.openalliance.ad.ipc.c)
.class public abstract Lcom/huawei/openalliance/ad/ipc/c;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/a$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<SERVICE::",
        "Landroid/os/IInterface;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ipc/a$a;"
    }
.end annotation


# static fields
.field protected static final Code:J = 0xbb8L

.field private static final Z:Ljava/lang/String; = "install_service_timeout_task"


# instance fields
.field private final B:Ljava/lang/String;

.field private C:Landroid/os/IInterface;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TSERVICE;"
        }
    .end annotation
.end field

.field private D:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/ipc/c$a;",
            ">;"
        }
    .end annotation
.end field

.field private final F:[B

.field protected I:Lcom/huawei/openalliance/ad/ipc/a;

.field private L:Landroid/content/ServiceConnection;

.field private S:Z

.field protected V:Landroid/content/Context;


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

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ipc/c;->B:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ipc/c;->S:Z

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ipc/c;->F:[B

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ipc/c;->D:Ljava/util/Set;

    new-instance v0, Lcom/huawei/openalliance/ad/ipc/c$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ipc/c$2;-><init>(Lcom/huawei/openalliance/ad/ipc/c;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ipc/c;->L:Landroid/content/ServiceConnection;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ipc/c;->V:Landroid/content/Context;

    new-instance v0, Lcom/huawei/openalliance/ad/ipc/a;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ipc/c;->V()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1, p0}, Lcom/huawei/openalliance/ad/ipc/a;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/a$a;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ipc/c;->I:Lcom/huawei/openalliance/ad/ipc/a;

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/ipc/c;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ipc/c;->B:Ljava/lang/String;

    return-object p0
.end method

.method private Code(J)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ipc/c;->B:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ipc/c;->Code(Z)V

    new-instance v0, Lcom/huawei/openalliance/ad/ipc/c$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ipc/c$1;-><init>(Lcom/huawei/openalliance/ad/ipc/c;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ipc/c;->B:Ljava/lang/String;

    invoke-static {v0, v1, p1, p2}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void
.end method

.method private declared-synchronized Code(Landroid/os/IInterface;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TSERVICE;)V"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ipc/c;->C:Landroid/os/IInterface;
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

.method public static synthetic Code(Lcom/huawei/openalliance/ad/ipc/c;Landroid/os/IInterface;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ipc/c;->Code(Landroid/os/IInterface;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/ipc/c;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ipc/c;->Code(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/ipc/c;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ipc/c;->Code(Z)V

    return-void
.end method

.method private Code(Ljava/lang/String;)V
    .registers 6

    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ipc/c;->D:Ljava/util/Set;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ipc/c;->D:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_11
    if-ge v2, v1, :cond_21

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lcom/huawei/openalliance/ad/ipc/c$a;

    invoke-virtual {v3, p1}, Lcom/huawei/openalliance/ad/ipc/c$a;->Code(Ljava/lang/String;)V
    :try_end_1e
    .catchall {:try_start_0 .. :try_end_1e} :catchall_1f

    goto :goto_11

    :catchall_1f
    move-exception p1

    goto :goto_27

    :cond_21
    :goto_21
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ipc/c;->D:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    return-void

    :goto_27
    :try_start_27
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ipc/c;->V()Ljava/lang/String;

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

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_47
    .catchall {:try_start_27 .. :try_end_47} :catchall_48

    goto :goto_21

    :catchall_48
    move-exception p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ipc/c;->D:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    throw p1
.end method

.method private Code(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ipc/c;->F:[B

    monitor-enter v0

    :try_start_3
    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ipc/c;->S:Z

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p1
.end method

.method private D()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ipc/c;->F:[B

    monitor-enter v0

    :try_start_3
    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ipc/c;->S:Z

    monitor-exit v0

    return v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/ipc/c;)Landroid/os/IInterface;
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ipc/c;->a()Landroid/os/IInterface;

    move-result-object p0

    return-object p0
.end method

.method private L()Z
    .registers 12

    const-string v0, "bind service pkg: "

    const-string v1, "bindService "

    const/4 v2, 0x0

    :try_start_5
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ipc/c;->V()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ipc/c;->B()V

    new-instance v3, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ipc/c;->I()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ipc/c;->Z()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ipc/c;->V()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ipc/c;->V:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/hms/ads/cl;->B(Landroid/content/Context;)Z

    move-result v0

    const/4 v5, 0x1

    if-nez v0, :cond_79

    invoke-static {v4}, Lcom/huawei/openalliance/ad/utils/f;->Code(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_79

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ipc/c;->V:Landroid/content/Context;

    invoke-static {v0, v4}, Lcom/huawei/openalliance/ad/utils/f;->B(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ipc/c;->V()Ljava/lang/String;

    move-result-object v7

    const-string v8, "is sign empty: %s"

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    new-array v10, v5, [Ljava/lang/Object;

    aput-object v9, v10, v2

    invoke-static {v7, v8, v10}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez v6, :cond_79

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ipc/c;->V:Landroid/content/Context;

    invoke-static {v6, v4, v0}, Lcom/huawei/openalliance/ad/constant/cu;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_79

    return v2

    :catch_77
    move-exception v0

    goto :goto_9a

    :cond_79
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ipc/c;->V:Landroid/content/Context;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ipc/c;->L:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v3, v4, v5}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ipc/c;->V()Ljava/lang/String;

    move-result-object v3

    const-string v4, "bind service result: %s"

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v6, v5, v2

    invoke-static {v3, v4, v5}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez v0, :cond_99

    const-string v3, "bind service failed"

    invoke-direct {p0, v3}, Lcom/huawei/openalliance/ad/ipc/c;->Code(Ljava/lang/String;)V
    :try_end_99
    .catch Ljava/lang/SecurityException; {:try_start_5 .. :try_end_99} :catch_bd
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_99} :catch_77

    :cond_99
    return v0

    :goto_9a
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ipc/c;->V()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ipc/c;->Code(Ljava/lang/String;)V

    goto :goto_c9

    :catch_bd
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ipc/c;->V()Ljava/lang/String;

    move-result-object v0

    const-string v1, "bindService SecurityException"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ipc/c;->Code(Ljava/lang/String;)V

    :goto_c9
    return v2
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/ipc/c;)Z
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ipc/c;->D()Z

    move-result p0

    return p0
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/ipc/c;)Ljava/util/Set;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ipc/c;->D:Ljava/util/Set;

    return-object p0
.end method

.method private declared-synchronized a()Landroid/os/IInterface;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TSERVICE;"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ipc/c;->C:Landroid/os/IInterface;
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
.method public abstract B()V
.end method

.method public C()V
    .registers 1

    return-void
.end method

.method public abstract Code(Landroid/os/IBinder;)Landroid/os/IInterface;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/IBinder;",
            ")TSERVICE;"
        }
    .end annotation
.end method

.method public declared-synchronized Code()V
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ipc/c;->V:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ipc/c;->L:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ipc/c;->C:Landroid/os/IInterface;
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

.method public abstract Code(Landroid/content/ComponentName;)V
.end method

.method public Code(Lcom/huawei/openalliance/ad/ipc/c$a;J)V
    .registers 6

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ipc/c;->V()Ljava/lang/String;

    move-result-object v0

    const-string v1, "handleTask"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ipc/c;->I:Lcom/huawei/openalliance/ad/ipc/a;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ipc/c$a;->Code(Lcom/huawei/openalliance/ad/ipc/a;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ipc/c;->I:Lcom/huawei/openalliance/ad/ipc/a;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ipc/a;->V()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ipc/c;->a()Landroid/os/IInterface;

    move-result-object v0

    if-nez v0, :cond_2e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ipc/c;->D:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ipc/c;->L()Z

    move-result p1

    if-eqz p1, :cond_2d

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ipc/c;->S()Z

    move-result p1

    if-eqz p1, :cond_2d

    invoke-direct {p0, p2, p3}, Lcom/huawei/openalliance/ad/ipc/c;->Code(J)V

    :cond_2d
    return-void

    :cond_2e
    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ipc/c$a;->Code(Landroid/os/IInterface;)V

    return-void
.end method

.method public abstract F()Ljava/lang/String;
.end method

.method public abstract I()Ljava/lang/String;
.end method

.method public S()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public V()Ljava/lang/String;
    .registers 2

    const-string v0, ""

    return-object v0
.end method

.method public abstract Z()Ljava/lang/String;
.end method

###### Class com.huawei.openalliance.ad.ipc.c.AnonymousClass1 (com.huawei.openalliance.ad.ipc.c$1)
.class Lcom/huawei/openalliance/ad/ipc/c$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/ipc/c;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ipc/c;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ipc/c$1;->Code:Lcom/huawei/openalliance/ad/ipc/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ipc/c$1;->Code:Lcom/huawei/openalliance/ad/ipc/c;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ipc/c;->V()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "bind timeout "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ipc/c$1;->Code:Lcom/huawei/openalliance/ad/ipc/c;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ipc/c;->Code(Lcom/huawei/openalliance/ad/ipc/c;Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ipc/c$1;->Code:Lcom/huawei/openalliance/ad/ipc/c;

    const-string v1, "service bind timeout"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ipc/c;->Code(Lcom/huawei/openalliance/ad/ipc/c;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ipc.c.AnonymousClass2 (com.huawei.openalliance.ad.ipc.c$2)
.class Lcom/huawei/openalliance/ad/ipc/c$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/ipc/c;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ipc/c;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ipc/c$2;->Code:Lcom/huawei/openalliance/ad/ipc/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 10

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_2
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ipc/c$2;->Code:Lcom/huawei/openalliance/ad/ipc/c;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ipc/c;->V()Ljava/lang/String;

    move-result-object v2

    const-string v3, "onServiceConnected comp name: %s pkgName: %s"

    invoke-virtual {p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v4, v6, v1

    aput-object v5, v6, v0

    invoke-static {v2, v3, v6}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ipc/c$2;->Code:Lcom/huawei/openalliance/ad/ipc/c;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ipc/c;->F()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_aa

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ipc/c$2;->Code:Lcom/huawei/openalliance/ad/ipc/c;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ipc/c;->Code(Lcom/huawei/openalliance/ad/ipc/c;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ipc/c$2;->Code:Lcom/huawei/openalliance/ad/ipc/c;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ipc/c;->V()Ljava/lang/String;

    move-result-object v2

    const-string v3, "PPS remote service connected: %d"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    new-array v5, v0, [Ljava/lang/Object;

    aput-object v4, v5, v1

    invoke-static {v2, v3, v5}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ipc/c$2;->Code:Lcom/huawei/openalliance/ad/ipc/c;

    invoke-virtual {v2, p2}, Lcom/huawei/openalliance/ad/ipc/c;->Code(Landroid/os/IBinder;)Landroid/os/IInterface;

    move-result-object p2

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ipc/c$2;->Code:Lcom/huawei/openalliance/ad/ipc/c;

    invoke-static {v2, p2}, Lcom/huawei/openalliance/ad/ipc/c;->Code(Lcom/huawei/openalliance/ad/ipc/c;Landroid/os/IInterface;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ipc/c$2;->Code:Lcom/huawei/openalliance/ad/ipc/c;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ipc/c;->Code(Landroid/content/ComponentName;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ipc/c$2;->Code:Lcom/huawei/openalliance/ad/ipc/c;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ipc/c;->S()Z

    move-result p1

    if-eqz p1, :cond_7a

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ipc/c$2;->Code:Lcom/huawei/openalliance/ad/ipc/c;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ipc/c;->V(Lcom/huawei/openalliance/ad/ipc/c;)Z

    move-result p1

    if-eqz p1, :cond_7a

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ipc/c$2;->Code:Lcom/huawei/openalliance/ad/ipc/c;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ipc/c;->V()Ljava/lang/String;

    move-result-object p1

    const-string p2, "request is already timeout"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_78
    move-exception p1

    goto :goto_b8

    :cond_7a
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ipc/c$2;->Code:Lcom/huawei/openalliance/ad/ipc/c;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ipc/c;->I(Lcom/huawei/openalliance/ad/ipc/c;)Landroid/os/IInterface;

    move-result-object p1

    if-eqz p1, :cond_a9

    new-instance p2, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ipc/c$2;->Code:Lcom/huawei/openalliance/ad/ipc/c;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ipc/c;->Z(Lcom/huawei/openalliance/ad/ipc/c;)Ljava/util/Set;

    move-result-object v2

    invoke-direct {p2, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ipc/c$2;->Code:Lcom/huawei/openalliance/ad/ipc/c;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ipc/c;->Z(Lcom/huawei/openalliance/ad/ipc/c;)Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_9b
    if-ge v3, v2, :cond_a9

    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lcom/huawei/openalliance/ad/ipc/c$a;

    invoke-virtual {v4, p1}, Lcom/huawei/openalliance/ad/ipc/c$a;->Code(Landroid/os/IInterface;)V

    goto :goto_9b

    :cond_a9
    return-void

    :cond_aa
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ipc/c$2;->Code:Lcom/huawei/openalliance/ad/ipc/c;

    const-string p2, "pps remote service name not match, disconnect service."

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ipc/c;->Code(Lcom/huawei/openalliance/ad/ipc/c;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ipc/c$2;->Code:Lcom/huawei/openalliance/ad/ipc/c;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ipc/c;->Code(Lcom/huawei/openalliance/ad/ipc/c;Landroid/os/IInterface;)V
    :try_end_b7
    .catchall {:try_start_2 .. :try_end_b7} :catchall_78

    return-void

    :goto_b8
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ipc/c$2;->Code:Lcom/huawei/openalliance/ad/ipc/c;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/c;->V()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v1

    const-string p1, "BaseASM Service, service error: %s"

    invoke-static {p2, p1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ipc/c$2;->Code:Lcom/huawei/openalliance/ad/ipc/c;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ipc/c;->V()Ljava/lang/String;

    move-result-object p1

    const-string v0, "PPS remote service disconnected"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ipc/c$2;->Code:Lcom/huawei/openalliance/ad/ipc/c;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ipc/c;->Code(Lcom/huawei/openalliance/ad/ipc/c;Landroid/os/IInterface;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ipc/c$2;->Code:Lcom/huawei/openalliance/ad/ipc/c;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ipc/c;->C()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ipc.c.a (com.huawei.openalliance.ad.ipc.c$a)
.class public abstract Lcom/huawei/openalliance/ad/ipc/c$a;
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
.field private Code:Lcom/huawei/openalliance/ad/ipc/a;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/ipc/c$a;)Lcom/huawei/openalliance/ad/ipc/a;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ipc/c$a;->Code:Lcom/huawei/openalliance/ad/ipc/a;

    return-object p0
.end method


# virtual methods
.method public abstract Code(Landroid/os/IInterface;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TSERVICE;)V"
        }
    .end annotation
.end method

.method public Code(Lcom/huawei/openalliance/ad/ipc/a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ipc/c$a;->Code:Lcom/huawei/openalliance/ad/ipc/a;

    return-void
.end method

.method public abstract Code(Ljava/lang/String;)V
.end method

.method public finalize()V
    .registers 2

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    new-instance v0, Lcom/huawei/openalliance/ad/ipc/c$a$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ipc/c$a$1;-><init>(Lcom/huawei/openalliance/ad/ipc/c$a;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ipc.c.a.AnonymousClass1 (com.huawei.openalliance.ad.ipc.c$a$1)
.class Lcom/huawei/openalliance/ad/ipc/c$a$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/ipc/c$a;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ipc/c$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ipc/c$a$1;->Code:Lcom/huawei/openalliance/ad/ipc/c$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ipc/c$a$1;->Code:Lcom/huawei/openalliance/ad/ipc/c$a;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ipc/c$a;->Code(Lcom/huawei/openalliance/ad/ipc/c$a;)Lcom/huawei/openalliance/ad/ipc/a;

    move-result-object v0

    if-eqz v0, :cond_21

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ipc/c$a$1;->Code:Lcom/huawei/openalliance/ad/ipc/c$a;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ipc/c$a;->Code(Lcom/huawei/openalliance/ad/ipc/c$a;)Lcom/huawei/openalliance/ad/ipc/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ipc/a;->Code()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/w;->B(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_21

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ipc/c$a$1;->Code:Lcom/huawei/openalliance/ad/ipc/c$a;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ipc/c$a;->Code(Lcom/huawei/openalliance/ad/ipc/c$a;)Lcom/huawei/openalliance/ad/ipc/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ipc/a;->I()V

    :cond_21
    return-void
.end method
