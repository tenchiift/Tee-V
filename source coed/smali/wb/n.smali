###### Class wb.n (wb.n)
.class public final Lwb/n;
.super Ljava/lang/Object;


# static fields
.field public static volatile a:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Ljava/util/concurrent/Executor;
    .registers 2

    sget-object v0, Lwb/n;->a:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_18

    const-class v0, Lwb/n;

    monitor-enter v0

    :try_start_7
    sget-object v1, Lwb/n;->a:Ljava/util/concurrent/ExecutorService;

    if-nez v1, :cond_14

    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    sput-object v1, Lwb/n;->a:Ljava/util/concurrent/ExecutorService;

    goto :goto_14

    :catchall_12
    move-exception v1

    goto :goto_16

    :cond_14
    :goto_14
    monitor-exit v0

    goto :goto_18

    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_7 .. :try_end_17} :catchall_12

    throw v1

    :cond_18
    :goto_18
    sget-object v0, Lwb/n;->a:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method
