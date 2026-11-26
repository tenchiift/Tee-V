###### Class com.huawei.openalliance.ad.ppskit.um (com.huawei.openalliance.ad.ppskit.um)
.class Lcom/huawei/openalliance/ad/ppskit/um;
.super Lcom/huawei/openalliance/ad/ppskit/un;


# static fields
.field private static final a:Ljava/util/concurrent/Executor;


# instance fields
.field private b:J


# direct methods
.method static constructor <clinit>()V
    .registers 8

    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v6}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v7, Lcom/huawei/openalliance/ad/ppskit/xw;

    const-string v1, "Analysis-Event"

    invoke-direct {v7, v1}, Lcom/huawei/openalliance/ad/ppskit/xw;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-wide/16 v3, 0x3c

    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/um;->a:Ljava/util/concurrent/Executor;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/un;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/Class;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AnalysisEventRecord;

    return-object v0
.end method

.method public a(J)V
    .registers 4

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/um;

    monitor-enter v0

    :try_start_3
    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/um;->b:J

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p1
.end method

.method public b()Ljava/util/concurrent/Executor;
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/um;->a:Ljava/util/concurrent/Executor;

    return-object v0
.end method

.method public c()Ljava/lang/String;
    .registers 2

    const-string v0, "AnalysisEventReporter"

    return-object v0
.end method

.method public d()J
    .registers 4

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/um;

    monitor-enter v0

    :try_start_3
    iget-wide v1, p0, Lcom/huawei/openalliance/ad/ppskit/um;->b:J

    monitor-exit v0

    return-wide v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method
