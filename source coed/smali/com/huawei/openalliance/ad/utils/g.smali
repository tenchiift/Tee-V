###### Class com.huawei.openalliance.ad.utils.g (com.huawei.openalliance.ad.utils.g)
.class public abstract Lcom/huawei/openalliance/ad/utils/g;
.super Ljava/lang/Object;


# static fields
.field private static B:Ljava/util/Map; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/huawei/openalliance/ad/utils/g$a;",
            "Ljava/util/concurrent/ExecutorService;",
            ">;"
        }
    .end annotation
.end field

.field private static final Code:Ljava/lang/String; = "AsyncExec"

.field private static final I:I = 0x5

.field private static final V:I = 0x3

.field private static final Z:I = 0x3c


# direct methods
.method static constructor <clinit>()V
    .registers 0

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/g;->Code()V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static B(Ljava/lang/Runnable;)V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/utils/g$a;->S:Lcom/huawei/openalliance/ad/utils/g$a;

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/utils/g;->Code(Ljava/lang/Runnable;Lcom/huawei/openalliance/ad/utils/g$a;Z)V

    return-void
.end method

.method public static Code(Ljava/util/concurrent/Callable;Lcom/huawei/openalliance/ad/utils/g$a;)Ljava/util/concurrent/Future;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/concurrent/Callable<",
            "TV;>;",
            "Lcom/huawei/openalliance/ad/utils/g$a;",
            ")",
            "Ljava/util/concurrent/Future<",
            "TV;>;"
        }
    .end annotation

    sget-object v0, Lcom/huawei/openalliance/ad/utils/g;->B:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/ExecutorService;

    invoke-interface {p1, p0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object p0

    return-object p0
.end method

.method private static declared-synchronized Code()V
    .registers 16

    const-class v1, Lcom/huawei/openalliance/ad/utils/g;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/huawei/openalliance/ad/utils/g;->B:Ljava/util/Map;

    if-nez v0, :cond_dc

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v2, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v8, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    move-object v7, v8

    new-instance v8, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v8}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v9, Lcom/huawei/openalliance/ad/utils/h;

    const-string v3, "IO"

    invoke-direct {v9, v3}, Lcom/huawei/openalliance/ad/utils/h;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x3

    const/4 v4, 0x5

    const-wide/16 v5, 0x3c

    invoke-direct/range {v2 .. v9}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    move-object v8, v7

    const/4 v11, 0x1

    invoke-virtual {v2, v11}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v9}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v10, Lcom/huawei/openalliance/ad/utils/h;

    const-string v4, "Net"

    invoke-direct {v10, v4}, Lcom/huawei/openalliance/ad/utils/h;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x3

    const/4 v5, 0x5

    const-wide/16 v6, 0x3c

    invoke-direct/range {v3 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    move-object v12, v3

    invoke-virtual {v12, v11}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v9}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v10, Lcom/huawei/openalliance/ad/utils/h;

    const-string v4, "Cal"

    invoke-direct {v10, v4}, Lcom/huawei/openalliance/ad/utils/h;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x3

    const/4 v5, 0x5

    const-wide/16 v6, 0x3c

    invoke-direct/range {v3 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    move-object v13, v3

    invoke-virtual {v13, v11}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v9}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v10, Lcom/huawei/openalliance/ad/utils/h;

    const-string v4, "Seq"

    invoke-direct {v10, v4}, Lcom/huawei/openalliance/ad/utils/h;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v5, 0x1

    const-wide/16 v6, 0x3c

    invoke-direct/range {v3 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    move-object v11, v3

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v9}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v10, Lcom/huawei/openalliance/ad/utils/h;

    const-string v4, "SyncCall"

    const/16 v14, 0xa

    invoke-direct {v10, v4, v14}, Lcom/huawei/openalliance/ad/utils/h;-><init>(Ljava/lang/String;I)V

    const/4 v4, 0x3

    const/4 v5, 0x5

    const-wide/16 v6, 0x3c

    invoke-direct/range {v3 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    move-object v15, v3

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v9}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v10, Lcom/huawei/openalliance/ad/utils/h;

    const-string v4, "SplashNet"

    invoke-direct {v10, v4, v14}, Lcom/huawei/openalliance/ad/utils/h;-><init>(Ljava/lang/String;I)V

    const/4 v4, 0x0

    const/4 v5, 0x3

    const-wide/16 v6, 0x3c

    invoke-direct/range {v3 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    move-object v14, v3

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v9}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v10, Lcom/huawei/openalliance/ad/utils/h;

    const-string v4, "ClctSeq"

    invoke-direct {v10, v4}, Lcom/huawei/openalliance/ad/utils/h;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v5, 0x1

    const-wide/16 v6, 0x3c

    invoke-direct/range {v3 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    sget-object v4, Lcom/huawei/openalliance/ad/utils/g$a;->Code:Lcom/huawei/openalliance/ad/utils/g$a;

    invoke-virtual {v0, v4, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/huawei/openalliance/ad/utils/g$a;->V:Lcom/huawei/openalliance/ad/utils/g$a;

    invoke-virtual {v0, v2, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/huawei/openalliance/ad/utils/g$a;->I:Lcom/huawei/openalliance/ad/utils/g$a;

    invoke-virtual {v0, v2, v13}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/huawei/openalliance/ad/utils/g$a;->Z:Lcom/huawei/openalliance/ad/utils/g$a;

    invoke-virtual {v0, v2, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/huawei/openalliance/ad/utils/g$a;->B:Lcom/huawei/openalliance/ad/utils/g$a;

    invoke-virtual {v0, v2, v15}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/huawei/openalliance/ad/utils/g$a;->C:Lcom/huawei/openalliance/ad/utils/g$a;

    invoke-virtual {v0, v2, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/huawei/openalliance/ad/utils/g$a;->S:Lcom/huawei/openalliance/ad/utils/g$a;

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sput-object v0, Lcom/huawei/openalliance/ad/utils/g;->B:Ljava/util/Map;
    :try_end_d9
    .catchall {:try_start_3 .. :try_end_d9} :catchall_da

    goto :goto_dc

    :catchall_da
    move-exception v0

    goto :goto_de

    :cond_dc
    :goto_dc
    monitor-exit v1

    return-void

    :goto_de
    :try_start_de
    monitor-exit v1
    :try_end_df
    .catchall {:try_start_de .. :try_end_df} :catchall_da

    throw v0
.end method

.method public static Code(Ljava/lang/Runnable;)V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/utils/g$a;->Code:Lcom/huawei/openalliance/ad/utils/g$a;

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/utils/g;->Code(Ljava/lang/Runnable;Lcom/huawei/openalliance/ad/utils/g$a;Z)V

    return-void
.end method

.method public static Code(Ljava/lang/Runnable;Lcom/huawei/openalliance/ad/utils/g$a;Z)V
    .registers 3

    if-nez p0, :cond_3

    return-void

    :cond_3
    if-eqz p2, :cond_14

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/g;->V()Z

    move-result p2

    if-nez p2, :cond_14

    new-instance p1, Lcom/huawei/openalliance/ad/utils/bc;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/utils/bc;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/utils/bc;->run()V

    return-void

    :cond_14
    sget-object p2, Lcom/huawei/openalliance/ad/utils/g;->B:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/concurrent/ExecutorService;

    if-eqz p2, :cond_27

    new-instance p1, Lcom/huawei/openalliance/ad/utils/bc;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/utils/bc;-><init>(Ljava/lang/Runnable;)V

    invoke-interface {p2, p1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    :cond_27
    const/4 p0, 0x1

    new-array p0, p0, [Ljava/lang/Object;

    const/4 p2, 0x0

    aput-object p1, p0, p2

    const-string p1, "AsyncExec"

    const-string p2, "no executor for type: %s"

    invoke-static {p1, p2, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static I(Ljava/lang/Runnable;)V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/utils/g$a;->I:Lcom/huawei/openalliance/ad/utils/g$a;

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/utils/g;->Code(Ljava/lang/Runnable;Lcom/huawei/openalliance/ad/utils/g$a;Z)V

    return-void
.end method

.method public static V(Ljava/lang/Runnable;)V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/utils/g$a;->V:Lcom/huawei/openalliance/ad/utils/g$a;

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/utils/g;->Code(Ljava/lang/Runnable;Lcom/huawei/openalliance/ad/utils/g$a;Z)V

    return-void
.end method

.method private static V()Z
    .registers 2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    if-eqz v0, :cond_12

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    if-ne v1, v0, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method public static Z(Ljava/lang/Runnable;)V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/utils/g$a;->Z:Lcom/huawei/openalliance/ad/utils/g$a;

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/utils/g;->Code(Ljava/lang/Runnable;Lcom/huawei/openalliance/ad/utils/g$a;Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.utils.g.a (com.huawei.openalliance.ad.utils.g$a)
.class public final enum Lcom/huawei/openalliance/ad/utils/g$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/openalliance/ad/utils/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/huawei/openalliance/ad/utils/g$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum B:Lcom/huawei/openalliance/ad/utils/g$a;

.field public static final enum C:Lcom/huawei/openalliance/ad/utils/g$a;

.field public static final enum Code:Lcom/huawei/openalliance/ad/utils/g$a;

.field private static final synthetic F:[Lcom/huawei/openalliance/ad/utils/g$a;

.field public static final enum I:Lcom/huawei/openalliance/ad/utils/g$a;

.field public static final enum S:Lcom/huawei/openalliance/ad/utils/g$a;

.field public static final enum V:Lcom/huawei/openalliance/ad/utils/g$a;

.field public static final enum Z:Lcom/huawei/openalliance/ad/utils/g$a;


# direct methods
.method static constructor <clinit>()V
    .registers 15

    new-instance v0, Lcom/huawei/openalliance/ad/utils/g$a;

    const-string v1, "IO"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/huawei/openalliance/ad/utils/g$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/huawei/openalliance/ad/utils/g$a;->Code:Lcom/huawei/openalliance/ad/utils/g$a;

    new-instance v1, Lcom/huawei/openalliance/ad/utils/g$a;

    const-string v3, "NETWORK"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/huawei/openalliance/ad/utils/g$a;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/huawei/openalliance/ad/utils/g$a;->V:Lcom/huawei/openalliance/ad/utils/g$a;

    new-instance v3, Lcom/huawei/openalliance/ad/utils/g$a;

    const-string v5, "CALCULATION"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/huawei/openalliance/ad/utils/g$a;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/huawei/openalliance/ad/utils/g$a;->I:Lcom/huawei/openalliance/ad/utils/g$a;

    new-instance v5, Lcom/huawei/openalliance/ad/utils/g$a;

    const-string v7, "SEQUENCE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/huawei/openalliance/ad/utils/g$a;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/huawei/openalliance/ad/utils/g$a;->Z:Lcom/huawei/openalliance/ad/utils/g$a;

    new-instance v7, Lcom/huawei/openalliance/ad/utils/g$a;

    const-string v9, "SYNC_CALL"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/huawei/openalliance/ad/utils/g$a;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/huawei/openalliance/ad/utils/g$a;->B:Lcom/huawei/openalliance/ad/utils/g$a;

    new-instance v9, Lcom/huawei/openalliance/ad/utils/g$a;

    const-string v11, "SPLASH_NET"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcom/huawei/openalliance/ad/utils/g$a;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/huawei/openalliance/ad/utils/g$a;->C:Lcom/huawei/openalliance/ad/utils/g$a;

    new-instance v11, Lcom/huawei/openalliance/ad/utils/g$a;

    const-string v13, "COLLECT_SEQUENCE"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lcom/huawei/openalliance/ad/utils/g$a;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/huawei/openalliance/ad/utils/g$a;->S:Lcom/huawei/openalliance/ad/utils/g$a;

    const/4 v13, 0x7

    new-array v13, v13, [Lcom/huawei/openalliance/ad/utils/g$a;

    aput-object v0, v13, v2

    aput-object v1, v13, v4

    aput-object v3, v13, v6

    aput-object v5, v13, v8

    aput-object v7, v13, v10

    aput-object v9, v13, v12

    aput-object v11, v13, v14

    sput-object v13, Lcom/huawei/openalliance/ad/utils/g$a;->F:[Lcom/huawei/openalliance/ad/utils/g$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/openalliance/ad/utils/g$a;
    .registers 2

    const-class v0, Lcom/huawei/openalliance/ad/utils/g$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/utils/g$a;

    return-object p0
.end method

.method public static values()[Lcom/huawei/openalliance/ad/utils/g$a;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/utils/g$a;->F:[Lcom/huawei/openalliance/ad/utils/g$a;

    invoke-virtual {v0}, [Lcom/huawei/openalliance/ad/utils/g$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/huawei/openalliance/ad/utils/g$a;

    return-object v0
.end method
