###### Class com.huawei.hms.framework.network.grs.g.g (com.huawei.hms.framework.network.grs.g.g)
.class public Lcom/huawei/hms/framework/network/grs/g/g;
.super Ljava/lang/Object;


# static fields
.field private static final b:Ljava/util/concurrent/ExecutorService;

.field private static final c:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/huawei/hms/framework/network/grs/g/j/b;",
            ">;"
        }
    .end annotation
.end field

.field private static final d:Ljava/lang/Object;


# instance fields
.field private a:Lcom/huawei/hms/framework/network/grs/e/a;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "GRS_RequestController-Task"

    invoke-static {v0}, Lcom/huawei/hms/framework/common/ExecutorsUtils;->newCachedThreadPool(Ljava/lang/String;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/huawei/hms/framework/network/grs/g/g;->b:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Lj$/util/concurrent/ConcurrentHashMap;-><init>(I)V

    sput-object v0, Lcom/huawei/hms/framework/network/grs/g/g;->c:Ljava/util/Map;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/huawei/hms/framework/network/grs/g/g;->d:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/hms/framework/network/grs/g/g;)Lcom/huawei/hms/framework/network/grs/e/a;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/framework/network/grs/g/g;->a:Lcom/huawei/hms/framework/network/grs/e/a;

    return-object p0
.end method

.method public static synthetic a()Ljava/util/concurrent/ExecutorService;
    .registers 1

    sget-object v0, Lcom/huawei/hms/framework/network/grs/g/g;->b:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method private a(Lcom/huawei/hms/framework/network/grs/g/d;Lcom/huawei/hms/framework/network/grs/b;)V
    .registers 5

    if-eqz p2, :cond_17

    const-string v0, "RequestController"

    if-nez p1, :cond_f

    const-string p1, "GrsResponse is null"

    invoke-static {v0, p1}, Lcom/huawei/hms/framework/common/Logger;->v(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {p2}, Lcom/huawei/hms/framework/network/grs/b;->a()V

    return-void

    :cond_f
    const-string v1, "GrsResponse is not null"

    invoke-static {v0, v1}, Lcom/huawei/hms/framework/common/Logger;->v(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {p2, p1}, Lcom/huawei/hms/framework/network/grs/b;->a(Lcom/huawei/hms/framework/network/grs/g/d;)V

    :cond_17
    return-void
.end method

.method public static synthetic a(Lcom/huawei/hms/framework/network/grs/g/g;Lcom/huawei/hms/framework/network/grs/g/d;Lcom/huawei/hms/framework/network/grs/b;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/hms/framework/network/grs/g/g;->a(Lcom/huawei/hms/framework/network/grs/g/d;Lcom/huawei/hms/framework/network/grs/b;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/hms/framework/network/grs/g/j/c;Ljava/lang/String;Lcom/huawei/hms/framework/network/grs/e/c;)Lcom/huawei/hms/framework/network/grs/g/d;
    .registers 11

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "request to server with service name is: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RequestController"

    invoke-static {v1, v0}, Lcom/huawei/hms/framework/common/Logger;->d(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p1}, Lcom/huawei/hms/framework/network/grs/g/j/c;->b()Lcom/huawei/hms/framework/network/grs/GrsBaseInfo;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/hms/framework/network/grs/g/j/c;->a()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v2, v1}, Lcom/huawei/hms/framework/network/grs/GrsBaseInfo;->getGrsParasKey(ZZLandroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "request spUrlKey: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RequestController"

    invoke-static {v2, v1}, Lcom/huawei/hms/framework/common/Logger;->v(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v1, Lcom/huawei/hms/framework/network/grs/g/g;->d:Ljava/lang/Object;

    monitor-enter v1

    :try_start_36
    invoke-virtual {p1}, Lcom/huawei/hms/framework/network/grs/g/j/c;->a()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/hms/framework/common/NetworkUtil;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_46

    :cond_41
    monitor-exit v1

    return-object v3

    :catchall_43
    move-exception p1

    goto/16 :goto_c5

    :cond_46
    invoke-static {v0}, Lcom/huawei/hms/framework/network/grs/h/d;->a(Ljava/lang/String;)Lcom/huawei/hms/framework/network/grs/h/d$a;

    move-result-object v2

    sget-object v4, Lcom/huawei/hms/framework/network/grs/g/g;->c:Ljava/util/Map;

    invoke-interface {v4, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/huawei/hms/framework/network/grs/g/j/b;

    if-eqz v5, :cond_60

    invoke-virtual {v5}, Lcom/huawei/hms/framework/network/grs/g/j/b;->b()Z

    move-result v6

    if-nez v6, :cond_5b

    goto :goto_60

    :cond_5b
    invoke-virtual {v5}, Lcom/huawei/hms/framework/network/grs/g/j/b;->a()Ljava/util/concurrent/Future;

    move-result-object p2

    goto :goto_82

    :cond_60
    :goto_60
    if-eqz v2, :cond_68

    invoke-virtual {v2}, Lcom/huawei/hms/framework/network/grs/h/d$a;->a()Z

    move-result v2

    if-nez v2, :cond_41

    :cond_68
    const-string v2, "RequestController"

    const-string v5, "hitGrsRequestBean == null or request block is released."

    invoke-static {v2, v5}, Lcom/huawei/hms/framework/common/Logger;->d(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v2, Lcom/huawei/hms/framework/network/grs/g/g;->b:Ljava/util/concurrent/ExecutorService;

    new-instance v5, Lcom/huawei/hms/framework/network/grs/g/g$a;

    invoke-direct {v5, p0, p1, p2, p3}, Lcom/huawei/hms/framework/network/grs/g/g$a;-><init>(Lcom/huawei/hms/framework/network/grs/g/g;Lcom/huawei/hms/framework/network/grs/g/j/c;Ljava/lang/String;Lcom/huawei/hms/framework/network/grs/e/c;)V

    invoke-interface {v2, v5}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object p2

    new-instance p3, Lcom/huawei/hms/framework/network/grs/g/j/b;

    invoke-direct {p3, p2}, Lcom/huawei/hms/framework/network/grs/g/j/b;-><init>(Ljava/util/concurrent/Future;)V

    invoke-interface {v4, v0, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_82
    monitor-exit v1
    :try_end_83
    .catchall {:try_start_36 .. :try_end_83} :catchall_43

    invoke-virtual {p1}, Lcom/huawei/hms/framework/network/grs/g/j/c;->a()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/framework/network/grs/g/i/a;->a(Landroid/content/Context;)Lcom/huawei/hms/framework/network/grs/g/j/d;

    move-result-object p1

    if-eqz p1, :cond_92

    invoke-virtual {p1}, Lcom/huawei/hms/framework/network/grs/g/j/d;->c()I

    move-result p1

    goto :goto_94

    :cond_92
    const/16 p1, 0xa

    :goto_94
    int-to-long v0, p1

    :try_start_95
    sget-object p1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {p2, v0, v1, p1}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/hms/framework/network/grs/g/d;
    :try_end_9d
    .catch Ljava/util/concurrent/CancellationException; {:try_start_95 .. :try_end_9d} :catch_a6
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_95 .. :try_end_9d} :catch_a4
    .catch Ljava/lang/InterruptedException; {:try_start_95 .. :try_end_9d} :catch_a2
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_95 .. :try_end_9d} :catch_a0
    .catch Ljava/lang/Exception; {:try_start_95 .. :try_end_9d} :catch_9e

    return-object p1

    :catch_9e
    move-exception p1

    goto :goto_a8

    :catch_a0
    move-exception p1

    goto :goto_b0

    :catch_a2
    move-exception p1

    goto :goto_b5

    :catch_a4
    move-exception p1

    goto :goto_ba

    :catch_a6
    move-exception p1

    goto :goto_bf

    :goto_a8
    const-string p2, "RequestController"

    const-string p3, "when check result, find Other Exception, check others"

    :goto_ac
    invoke-static {p2, p3, p1}, Lcom/huawei/hms/framework/common/Logger;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c4

    :goto_b0
    const-string p2, "RequestController"

    const-string p3, "when check result, find TimeoutException, check others"

    goto :goto_ac

    :goto_b5
    const-string p2, "RequestController"

    const-string p3, "when check result, find InterruptedException, check others"

    goto :goto_ac

    :goto_ba
    const-string p2, "RequestController"

    const-string p3, "when check result, find ExecutionException, check others"

    goto :goto_ac

    :goto_bf
    const-string p2, "RequestController"

    const-string p3, "when check result, find CancellationException, check others"

    goto :goto_ac

    :goto_c4
    return-object v3

    :goto_c5
    :try_start_c5
    monitor-exit v1
    :try_end_c6
    .catchall {:try_start_c5 .. :try_end_c6} :catchall_43

    throw p1
.end method

.method public a(Lcom/huawei/hms/framework/network/grs/e/a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/framework/network/grs/g/g;->a:Lcom/huawei/hms/framework/network/grs/e/a;

    return-void
.end method

.method public a(Lcom/huawei/hms/framework/network/grs/g/j/c;Lcom/huawei/hms/framework/network/grs/b;Ljava/lang/String;Lcom/huawei/hms/framework/network/grs/e/c;)V
    .registers 12

    sget-object v0, Lcom/huawei/hms/framework/network/grs/g/g;->b:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/huawei/hms/framework/network/grs/g/g$b;

    move-object v2, p0

    move-object v3, p1

    move-object v6, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v1 .. v6}, Lcom/huawei/hms/framework/network/grs/g/g$b;-><init>(Lcom/huawei/hms/framework/network/grs/g/g;Lcom/huawei/hms/framework/network/grs/g/j/c;Ljava/lang/String;Lcom/huawei/hms/framework/network/grs/e/c;Lcom/huawei/hms/framework/network/grs/b;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/hms/framework/network/grs/g/g;->d:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/hms/framework/network/grs/g/g;->c:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0

    return-void

    :catchall_a
    move-exception p1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw p1
.end method

###### Class com.huawei.hms.framework.network.grs.g.g.a (com.huawei.hms.framework.network.grs.g.g$a)
.class Lcom/huawei/hms/framework/network/grs/g/g$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lcom/huawei/hms/framework/network/grs/g/d;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/hms/framework/network/grs/g/j/c;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/huawei/hms/framework/network/grs/e/c;

.field final synthetic d:Lcom/huawei/hms/framework/network/grs/g/g;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/framework/network/grs/g/g;Lcom/huawei/hms/framework/network/grs/g/j/c;Ljava/lang/String;Lcom/huawei/hms/framework/network/grs/e/c;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/hms/framework/network/grs/g/g$a;->d:Lcom/huawei/hms/framework/network/grs/g/g;

    iput-object p2, p0, Lcom/huawei/hms/framework/network/grs/g/g$a;->a:Lcom/huawei/hms/framework/network/grs/g/j/c;

    iput-object p3, p0, Lcom/huawei/hms/framework/network/grs/g/g$a;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/hms/framework/network/grs/g/g$a;->c:Lcom/huawei/hms/framework/network/grs/e/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Lcom/huawei/hms/framework/network/grs/g/d;
    .registers 5

    new-instance v0, Lcom/huawei/hms/framework/network/grs/g/c;

    iget-object v1, p0, Lcom/huawei/hms/framework/network/grs/g/g$a;->a:Lcom/huawei/hms/framework/network/grs/g/j/c;

    iget-object v2, p0, Lcom/huawei/hms/framework/network/grs/g/g$a;->d:Lcom/huawei/hms/framework/network/grs/g/g;

    invoke-static {v2}, Lcom/huawei/hms/framework/network/grs/g/g;->a(Lcom/huawei/hms/framework/network/grs/g/g;)Lcom/huawei/hms/framework/network/grs/e/a;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/huawei/hms/framework/network/grs/g/c;-><init>(Lcom/huawei/hms/framework/network/grs/g/j/c;Lcom/huawei/hms/framework/network/grs/e/a;)V

    invoke-static {}, Lcom/huawei/hms/framework/network/grs/g/g;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/hms/framework/network/grs/g/g$a;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/hms/framework/network/grs/g/g$a;->c:Lcom/huawei/hms/framework/network/grs/e/c;

    invoke-virtual {v0, v1, v2, v3}, Lcom/huawei/hms/framework/network/grs/g/c;->a(Ljava/util/concurrent/ExecutorService;Ljava/lang/String;Lcom/huawei/hms/framework/network/grs/e/c;)Lcom/huawei/hms/framework/network/grs/g/d;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/hms/framework/network/grs/g/g$a;->call()Lcom/huawei/hms/framework/network/grs/g/d;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.hms.framework.network.grs.g.g.b (com.huawei.hms.framework.network.grs.g.g$b)
.class Lcom/huawei/hms/framework/network/grs/g/g$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/hms/framework/network/grs/g/j/c;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/huawei/hms/framework/network/grs/e/c;

.field final synthetic d:Lcom/huawei/hms/framework/network/grs/b;

.field final synthetic e:Lcom/huawei/hms/framework/network/grs/g/g;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/framework/network/grs/g/g;Lcom/huawei/hms/framework/network/grs/g/j/c;Ljava/lang/String;Lcom/huawei/hms/framework/network/grs/e/c;Lcom/huawei/hms/framework/network/grs/b;)V
    .registers 6

    iput-object p1, p0, Lcom/huawei/hms/framework/network/grs/g/g$b;->e:Lcom/huawei/hms/framework/network/grs/g/g;

    iput-object p2, p0, Lcom/huawei/hms/framework/network/grs/g/g$b;->a:Lcom/huawei/hms/framework/network/grs/g/j/c;

    iput-object p3, p0, Lcom/huawei/hms/framework/network/grs/g/g$b;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/hms/framework/network/grs/g/g$b;->c:Lcom/huawei/hms/framework/network/grs/e/c;

    iput-object p5, p0, Lcom/huawei/hms/framework/network/grs/g/g$b;->d:Lcom/huawei/hms/framework/network/grs/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/framework/network/grs/g/g$b;->e:Lcom/huawei/hms/framework/network/grs/g/g;

    iget-object v1, p0, Lcom/huawei/hms/framework/network/grs/g/g$b;->a:Lcom/huawei/hms/framework/network/grs/g/j/c;

    iget-object v2, p0, Lcom/huawei/hms/framework/network/grs/g/g$b;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/hms/framework/network/grs/g/g$b;->c:Lcom/huawei/hms/framework/network/grs/e/c;

    invoke-virtual {v0, v1, v2, v3}, Lcom/huawei/hms/framework/network/grs/g/g;->a(Lcom/huawei/hms/framework/network/grs/g/j/c;Ljava/lang/String;Lcom/huawei/hms/framework/network/grs/e/c;)Lcom/huawei/hms/framework/network/grs/g/d;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/hms/framework/network/grs/g/g$b;->d:Lcom/huawei/hms/framework/network/grs/b;

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/framework/network/grs/g/g;->a(Lcom/huawei/hms/framework/network/grs/g/g;Lcom/huawei/hms/framework/network/grs/g/d;Lcom/huawei/hms/framework/network/grs/b;)V

    return-void
.end method
