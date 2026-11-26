###### Class com.huawei.openalliance.ad.ppskit.ma (com.huawei.openalliance.ad.ppskit.ma)
.class public Lcom/huawei/openalliance/ad/ppskit/ma;
.super Lcom/huawei/openalliance/ad/ppskit/lu;


# static fields
.field private static final b:I = 0x3c

.field private static final c:Ljava/lang/String; = "LogExecutor"


# instance fields
.field private final d:Lcom/huawei/openalliance/ad/ppskit/mc;

.field private final e:Ljava/util/concurrent/Executor;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mc;)V
    .registers 10

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/lu;-><init>()V

    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v6}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v7, Lcom/huawei/openalliance/ad/ppskit/xw;

    const-string v1, "FileLog"

    invoke-direct {v7, v1}, Lcom/huawei/openalliance/ad/ppskit/xw;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-wide/16 v3, 0x3c

    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ma;->e:Ljava/util/concurrent/Executor;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ma;->d:Lcom/huawei/openalliance/ad/ppskit/mc;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/ma;)Lcom/huawei/openalliance/ad/ppskit/mc;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/ma;->d:Lcom/huawei/openalliance/ad/ppskit/mc;

    return-object p0
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/mc;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ma;->e:Ljava/util/concurrent/Executor;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ma$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ma$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/ma;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lu;->a:Lcom/huawei/openalliance/ad/ppskit/mc;

    if-eqz v0, :cond_11

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/mc;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/mc;

    :cond_11
    return-object p0
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/me;ILjava/lang/String;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ma;->e:Ljava/util/concurrent/Executor;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ma$2;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ma$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/ma;Lcom/huawei/openalliance/ad/ppskit/me;ILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lu;->a:Lcom/huawei/openalliance/ad/ppskit/mc;

    if-eqz v0, :cond_11

    invoke-interface {v0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/mc;->a(Lcom/huawei/openalliance/ad/ppskit/me;ILjava/lang/String;)V

    :cond_11
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ma.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.ma$1)
.class Lcom/huawei/openalliance/ad/ppskit/ma$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/ma;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ma;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ma$1;->c:Lcom/huawei/openalliance/ad/ppskit/ma;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ma$1;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/ma$1;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ma$1;->c:Lcom/huawei/openalliance/ad/ppskit/ma;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/ma;->a(Lcom/huawei/openalliance/ad/ppskit/ma;)Lcom/huawei/openalliance/ad/ppskit/mc;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ma$1;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ma$1;->b:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/mc;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/mc;
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_e

    return-void

    :catchall_e
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "init err: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "LogExecutor"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ma.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.ma$2)
.class Lcom/huawei/openalliance/ad/ppskit/ma$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/me;

.field final synthetic b:I

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/ma;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ma;Lcom/huawei/openalliance/ad/ppskit/me;ILjava/lang/String;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ma$2;->d:Lcom/huawei/openalliance/ad/ppskit/ma;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ma$2;->a:Lcom/huawei/openalliance/ad/ppskit/me;

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/ma$2;->b:I

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/ma$2;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const-string v0, "LogExecutor"

    :try_start_2
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ma$2;->d:Lcom/huawei/openalliance/ad/ppskit/ma;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/ma;->a(Lcom/huawei/openalliance/ad/ppskit/ma;)Lcom/huawei/openalliance/ad/ppskit/mc;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ma$2;->a:Lcom/huawei/openalliance/ad/ppskit/me;

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/ma$2;->b:I

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/ma$2;->c:Ljava/lang/String;

    invoke-interface {v1, v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/mc;->a(Lcom/huawei/openalliance/ad/ppskit/me;ILjava/lang/String;)V
    :try_end_11
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_11} :catch_14
    .catchall {:try_start_2 .. :try_end_11} :catchall_12

    return-void

    :catchall_12
    move-exception v1

    goto :goto_16

    :catch_14
    move-exception v1

    goto :goto_28

    :goto_16
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "log run ex: "

    :goto_20
    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_33

    :goto_28
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "log run "

    goto :goto_20

    :goto_33
    return-void
.end method
