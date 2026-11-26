###### Class com.huawei.openalliance.ad.ppskit.utils.r (com.huawei.openalliance.ad.ppskit.utils.r)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/utils/r;
.super Ljava/lang/Object;


# static fields
.field public static final a:I = 0x7

.field private static final b:Ljava/lang/String; = "AsyncExec"

.field private static final c:I = 0x3

.field private static final d:I = 0x3

.field private static final e:I = 0x3e8

.field private static final f:I = 0x3

.field private static final g:I = 0x5

.field private static final h:I = 0xa

.field private static final i:I = 0x3c

.field private static j:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/util/concurrent/ExecutorService;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 0

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a()V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/util/concurrent/Callable;I)Ljava/util/concurrent/Future;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/concurrent/Callable<",
            "TV;>;I)",
            "Ljava/util/concurrent/Future<",
            "TV;>;"
        }
    .end annotation

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/r;->j:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/ExecutorService;

    invoke-interface {p1, p0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object p0

    return-object p0
.end method

.method private static declared-synchronized a()V
    .registers 34

    const-class v1, Lcom/huawei/openalliance/ad/ppskit/utils/r;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/r;->j:Landroid/util/SparseArray;

    if-nez v0, :cond_331

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    new-instance v2, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v8, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    move-object v7, v8

    new-instance v8, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v8}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v9, Lcom/huawei/openalliance/ad/ppskit/xw;

    const-string v3, "IO"

    invoke-direct {v9, v3}, Lcom/huawei/openalliance/ad/ppskit/xw;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x3

    const/4 v4, 0x3

    const-wide/16 v5, 0x3c

    invoke-direct/range {v2 .. v9}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    move-object v8, v7

    const/4 v12, 0x1

    invoke-virtual {v2, v12}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v9}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v10, Lcom/huawei/openalliance/ad/ppskit/xw;

    const-string v4, "Net"

    invoke-direct {v10, v4}, Lcom/huawei/openalliance/ad/ppskit/xw;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x3

    const/4 v5, 0x5

    const-wide/16 v6, 0x3c

    invoke-direct/range {v3 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    move-object v13, v3

    invoke-virtual {v13, v12}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    const/16 v4, 0x3e8

    invoke-direct {v9, v4}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    new-instance v10, Lcom/huawei/openalliance/ad/ppskit/xw;

    const-string v4, "Download"

    invoke-direct {v10, v4}, Lcom/huawei/openalliance/ad/ppskit/xw;-><init>(Ljava/lang/String;)V

    new-instance v11, Ljava/util/concurrent/ThreadPoolExecutor$DiscardOldestPolicy;

    invoke-direct {v11}, Ljava/util/concurrent/ThreadPoolExecutor$DiscardOldestPolicy;-><init>()V

    const/4 v4, 0x3

    const/4 v5, 0x3

    const-wide/16 v6, 0x3c

    invoke-direct/range {v3 .. v11}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;Ljava/util/concurrent/RejectedExecutionHandler;)V

    move-object v11, v3

    invoke-virtual {v11, v12}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v9}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v10, Lcom/huawei/openalliance/ad/ppskit/xw;

    const-string v4, "Cal"

    invoke-direct {v10, v4}, Lcom/huawei/openalliance/ad/ppskit/xw;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x3

    const/4 v5, 0x3

    const-wide/16 v6, 0x3c

    invoke-direct/range {v3 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    move-object v14, v3

    invoke-virtual {v14, v12}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v9}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v10, Lcom/huawei/openalliance/ad/ppskit/xw;

    const-string v4, "Seq"

    invoke-direct {v10, v4}, Lcom/huawei/openalliance/ad/ppskit/xw;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v5, 0x1

    const-wide/16 v6, 0x3c

    invoke-direct/range {v3 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    move-object v15, v3

    invoke-virtual {v15, v12}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v9}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v10, Lcom/huawei/openalliance/ad/ppskit/xw;

    const-string v4, "Event"

    invoke-direct {v10, v4}, Lcom/huawei/openalliance/ad/ppskit/xw;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v5, 0x1

    const-wide/16 v6, 0x3c

    invoke-direct/range {v3 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    invoke-virtual {v3, v12}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    move-object v4, v3

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v9}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v10, Lcom/huawei/openalliance/ad/ppskit/xw;

    const-string v5, "SyncCall"

    const/16 v6, 0xa

    invoke-direct {v10, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/xw;-><init>(Ljava/lang/String;I)V

    move-object v5, v4

    const/4 v4, 0x3

    move-object v7, v5

    const/4 v5, 0x3

    move-object/from16 v16, v7

    const/16 v17, 0xa

    const-wide/16 v6, 0x3c

    move-object/from16 v18, v16

    invoke-direct/range {v3 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    invoke-virtual {v3, v12}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    move-object v4, v3

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v9}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v10, Lcom/huawei/openalliance/ad/ppskit/xw;

    const-string v5, "SplashNet"

    const/16 v6, 0xa

    invoke-direct {v10, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/xw;-><init>(Ljava/lang/String;I)V

    move-object v5, v4

    const/4 v4, 0x0

    move-object v7, v5

    const/4 v5, 0x3

    move-object/from16 v16, v7

    const/16 v17, 0xa

    const-wide/16 v6, 0x3c

    move-object/from16 v19, v16

    invoke-direct/range {v3 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    invoke-virtual {v3, v12}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    move-object v4, v3

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v9}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v10, Lcom/huawei/openalliance/ad/ppskit/xw;

    const-string v5, "Cmd"

    invoke-direct {v10, v5}, Lcom/huawei/openalliance/ad/ppskit/xw;-><init>(Ljava/lang/String;)V

    move-object v5, v4

    const/4 v4, 0x5

    move-object v6, v5

    const/4 v5, 0x5

    move-object/from16 v16, v6

    const-wide/16 v6, 0x3c

    move-object/from16 v20, v16

    invoke-direct/range {v3 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    invoke-virtual {v3, v12}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    move-object v4, v3

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v9}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v10, Lcom/huawei/openalliance/ad/ppskit/xw;

    const-string v5, "CmdAdReq"

    const/16 v6, 0xa

    invoke-direct {v10, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/xw;-><init>(Ljava/lang/String;I)V

    move-object v5, v4

    const/4 v4, 0x4

    move-object v7, v5

    const/4 v5, 0x4

    move-object/from16 v16, v7

    const/16 v17, 0xa

    const-wide/16 v6, 0x3c

    move-object/from16 v21, v16

    invoke-direct/range {v3 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    invoke-virtual {v3, v12}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    move-object v4, v3

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v9}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v10, Lcom/huawei/openalliance/ad/ppskit/xw;

    const-string v5, "agDownload"

    invoke-direct {v10, v5}, Lcom/huawei/openalliance/ad/ppskit/xw;-><init>(Ljava/lang/String;)V

    move-object v5, v4

    const/4 v4, 0x0

    move-object v6, v5

    const/4 v5, 0x1

    move-object/from16 v16, v6

    const-wide/16 v6, 0x3c

    move-object/from16 v22, v16

    invoke-direct/range {v3 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    invoke-virtual {v3, v12}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    move-object v4, v3

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v9}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v10, Lcom/huawei/openalliance/ad/ppskit/xw;

    const-string v5, "DiskCache"

    invoke-direct {v10, v5}, Lcom/huawei/openalliance/ad/ppskit/xw;-><init>(Ljava/lang/String;)V

    move-object v5, v4

    const/4 v4, 0x0

    move-object v6, v5

    const/4 v5, 0x1

    move-object/from16 v16, v6

    const-wide/16 v6, 0x3c

    move-object/from16 v23, v16

    invoke-direct/range {v3 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    invoke-virtual {v3, v12}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    move-object v4, v3

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v9}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v10, Lcom/huawei/openalliance/ad/ppskit/xw;

    const-string v5, "PreloadSplashNet"

    const/16 v6, 0xa

    invoke-direct {v10, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/xw;-><init>(Ljava/lang/String;I)V

    move-object v5, v4

    const/4 v4, 0x0

    move-object v7, v5

    const/4 v5, 0x3

    move-object/from16 v16, v7

    const/16 v17, 0xa

    const-wide/16 v6, 0x3c

    move-object/from16 v24, v16

    invoke-direct/range {v3 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    invoke-virtual {v3, v12}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    move-object v4, v3

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v9}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v10, Lcom/huawei/openalliance/ad/ppskit/xw;

    const-string v5, "Device"

    invoke-direct {v10, v5}, Lcom/huawei/openalliance/ad/ppskit/xw;-><init>(Ljava/lang/String;)V

    move-object v5, v4

    const/4 v4, 0x0

    move-object v6, v5

    const/4 v5, 0x1

    move-object/from16 v16, v6

    const-wide/16 v6, 0x3c

    move-object/from16 v25, v16

    invoke-direct/range {v3 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    invoke-virtual {v3, v12}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    move-object v4, v3

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v9}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v10, Lcom/huawei/openalliance/ad/ppskit/xw;

    const-string v5, "Check"

    invoke-direct {v10, v5}, Lcom/huawei/openalliance/ad/ppskit/xw;-><init>(Ljava/lang/String;)V

    move-object v5, v4

    const/4 v4, 0x0

    move-object v6, v5

    const/4 v5, 0x2

    move-object/from16 v16, v6

    const-wide/16 v6, 0x3c

    move-object/from16 v26, v16

    invoke-direct/range {v3 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    invoke-virtual {v3, v12}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    move-object v4, v3

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v9}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v10, Lcom/huawei/openalliance/ad/ppskit/xw;

    const-string v5, "Tv_Screen_off_On"

    invoke-direct {v10, v5}, Lcom/huawei/openalliance/ad/ppskit/xw;-><init>(Ljava/lang/String;)V

    move-object v5, v4

    const/4 v4, 0x0

    move-object v6, v5

    const/4 v5, 0x1

    move-object/from16 v16, v6

    const-wide/16 v6, 0x3c

    move-object/from16 v27, v16

    invoke-direct/range {v3 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    invoke-virtual {v3, v12}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    move-object v4, v3

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v9}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v10, Lcom/huawei/openalliance/ad/ppskit/xw;

    const-string v5, "Cache_Insre"

    invoke-direct {v10, v5}, Lcom/huawei/openalliance/ad/ppskit/xw;-><init>(Ljava/lang/String;)V

    move-object v5, v4

    const/4 v4, 0x0

    move-object v6, v5

    const/4 v5, 0x1

    move-object/from16 v16, v6

    const-wide/16 v6, 0x3c

    move-object/from16 v28, v16

    invoke-direct/range {v3 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    invoke-virtual {v3, v12}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    move-object v4, v3

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v9}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v10, Lcom/huawei/openalliance/ad/ppskit/xw;

    const-string v5, "Media"

    invoke-direct {v10, v5}, Lcom/huawei/openalliance/ad/ppskit/xw;-><init>(Ljava/lang/String;)V

    move-object v5, v4

    const/4 v4, 0x0

    move-object v6, v5

    const/4 v5, 0x7

    move-object/from16 v16, v6

    const-wide/16 v6, 0x3c

    move-object/from16 v29, v16

    invoke-direct/range {v3 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    invoke-virtual {v3, v12}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    move-object v4, v3

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v9}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v10, Lcom/huawei/openalliance/ad/ppskit/xw;

    const-string v5, "Oaid"

    invoke-direct {v10, v5}, Lcom/huawei/openalliance/ad/ppskit/xw;-><init>(Ljava/lang/String;)V

    move-object v5, v4

    const/4 v4, 0x0

    move-object v6, v5

    const/4 v5, 0x1

    move-object/from16 v16, v6

    const-wide/16 v6, 0x3c

    move-object/from16 v30, v16

    invoke-direct/range {v3 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    invoke-virtual {v3, v12}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    move-object v4, v3

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v9}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v10, Lcom/huawei/openalliance/ad/ppskit/xw;

    const-string v5, "Cache_webView"

    invoke-direct {v10, v5}, Lcom/huawei/openalliance/ad/ppskit/xw;-><init>(Ljava/lang/String;)V

    move-object v5, v4

    const/4 v4, 0x0

    move-object v6, v5

    const/4 v5, 0x3

    move-object/from16 v16, v6

    const-wide/16 v6, 0x3c

    move-object/from16 v31, v16

    invoke-direct/range {v3 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    invoke-virtual {v3, v12}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    move-object v4, v3

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v9}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v10, Lcom/huawei/openalliance/ad/ppskit/xw;

    const-string v5, "PPS-FE"

    invoke-direct {v10, v5}, Lcom/huawei/openalliance/ad/ppskit/xw;-><init>(Ljava/lang/String;)V

    move-object v5, v4

    const/4 v4, 0x2

    move-object v6, v5

    const/4 v5, 0x2

    move-object/from16 v16, v6

    const-wide/16 v6, 0x3c

    move-object/from16 v32, v16

    invoke-direct/range {v3 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    invoke-virtual {v3, v12}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    move-object v4, v3

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v9}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v10, Lcom/huawei/openalliance/ad/ppskit/xw;

    const-string v5, "oaid_track"

    invoke-direct {v10, v5}, Lcom/huawei/openalliance/ad/ppskit/xw;-><init>(Ljava/lang/String;)V

    move-object v5, v4

    const/4 v4, 0x0

    move-object v6, v5

    const/4 v5, 0x1

    move-object/from16 v16, v6

    const-wide/16 v6, 0x3c

    move-object/from16 v33, v16

    invoke-direct/range {v3 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    invoke-virtual {v3, v12}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    invoke-virtual {v0, v12, v13}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v2, 0x4

    invoke-virtual {v0, v2, v11}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v2, 0x2

    invoke-virtual {v0, v2, v14}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v2, 0x3

    invoke-virtual {v0, v2, v15}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v2, 0x5

    move-object/from16 v3, v18

    invoke-virtual {v0, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v2, 0x6

    move-object/from16 v3, v19

    invoke-virtual {v0, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v2, 0x7

    move-object/from16 v3, v20

    invoke-virtual {v0, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 v2, 0x8

    move-object/from16 v3, v23

    invoke-virtual {v0, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    move-object/from16 v3, v24

    const/16 v6, 0xa

    invoke-virtual {v0, v6, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 v2, 0xb

    move-object/from16 v3, v21

    invoke-virtual {v0, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 v2, 0xc

    move-object/from16 v3, v22

    invoke-virtual {v0, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 v2, 0xd

    move-object/from16 v3, v25

    invoke-virtual {v0, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 v2, 0xe

    move-object/from16 v3, v26

    invoke-virtual {v0, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 v2, 0xf

    move-object/from16 v3, v27

    invoke-virtual {v0, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 v2, 0x10

    move-object/from16 v3, v28

    invoke-virtual {v0, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 v2, 0x11

    move-object/from16 v3, v29

    invoke-virtual {v0, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 v2, 0x12

    move-object/from16 v3, v30

    invoke-virtual {v0, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 v2, 0x13

    move-object/from16 v3, v31

    invoke-virtual {v0, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 v2, 0x14

    move-object/from16 v3, v32

    invoke-virtual {v0, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 v2, 0x15

    move-object/from16 v3, v33

    invoke-virtual {v0, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/r;->j:Landroid/util/SparseArray;
    :try_end_32e
    .catchall {:try_start_3 .. :try_end_32e} :catchall_32f

    goto :goto_331

    :catchall_32f
    move-exception v0

    goto :goto_333

    :cond_331
    :goto_331
    monitor-exit v1

    return-void

    :goto_333
    :try_start_333
    monitor-exit v1
    :try_end_334
    .catchall {:try_start_333 .. :try_end_334} :catchall_32f

    throw v0
.end method

.method public static a(Ljava/lang/Runnable;)V
    .registers 2

    const/4 v0, 0x0

    invoke-static {p0, v0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;IZ)V

    return-void
.end method

.method public static a(Ljava/lang/Runnable;IZ)V
    .registers 3

    if-nez p0, :cond_3

    return-void

    :cond_3
    if-eqz p2, :cond_14

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->b()Z

    move-result p2

    if-nez p2, :cond_14

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/dj;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dj;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dj;->run()V

    return-void

    :cond_14
    sget-object p2, Lcom/huawei/openalliance/ad/ppskit/utils/r;->j:Landroid/util/SparseArray;

    invoke-virtual {p2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/concurrent/ExecutorService;

    if-eqz p2, :cond_27

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/dj;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dj;-><init>(Ljava/lang/Runnable;)V

    invoke-interface {p2, p1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    :cond_27
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 p2, 0x0

    aput-object p0, p1, p2

    const-string p0, "AsyncExec"

    const-string p2, "no executor for type: %s"

    invoke-static {p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static b(Ljava/lang/Runnable;)V
    .registers 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;IZ)V

    return-void
.end method

.method private static b()Z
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

.method public static c(Ljava/lang/Runnable;)V
    .registers 3

    const/4 v0, 0x4

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;IZ)V

    return-void
.end method

.method public static d(Ljava/lang/Runnable;)V
    .registers 3

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;IZ)V

    return-void
.end method

.method public static e(Ljava/lang/Runnable;)V
    .registers 3

    const/4 v0, 0x3

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;IZ)V

    return-void
.end method

.method public static f(Ljava/lang/Runnable;)V
    .registers 3

    const/4 v0, 0x5

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;IZ)V

    return-void
.end method

.method public static g(Ljava/lang/Runnable;)V
    .registers 3

    const/16 v0, 0x8

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;IZ)V

    return-void
.end method

.method public static h(Ljava/lang/Runnable;)V
    .registers 3

    const/16 v0, 0xe

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;IZ)V

    return-void
.end method

.method public static i(Ljava/lang/Runnable;)V
    .registers 3

    const/16 v0, 0xf

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;IZ)V

    return-void
.end method

.method public static j(Ljava/lang/Runnable;)V
    .registers 3

    const/16 v0, 0x10

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;IZ)V

    return-void
.end method

.method public static k(Ljava/lang/Runnable;)V
    .registers 3

    const/16 v0, 0x11

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;IZ)V

    return-void
.end method

.method public static l(Ljava/lang/Runnable;)V
    .registers 3

    const/16 v0, 0x12

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;IZ)V

    return-void
.end method

.method public static m(Ljava/lang/Runnable;)V
    .registers 3

    const/16 v0, 0x13

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;IZ)V

    return-void
.end method

.method public static n(Ljava/lang/Runnable;)V
    .registers 3

    const/16 v0, 0x14

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;IZ)V

    return-void
.end method

.method public static o(Ljava/lang/Runnable;)V
    .registers 3

    const/16 v0, 0x15

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;IZ)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.r.a (com.huawei.openalliance.ad.ppskit.utils.r$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/utils/r$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# static fields
.field public static final a:I = 0x0

.field public static final b:I = 0x1

.field public static final c:I = 0x2

.field public static final d:I = 0x3

.field public static final e:I = 0x4

.field public static final f:I = 0x5

.field public static final g:I = 0x6

.field public static final h:I = 0x7

.field public static final i:I = 0x8

.field public static final j:I = 0xa

.field public static final k:I = 0xb

.field public static final l:I = 0xc

.field public static final m:I = 0xd

.field public static final n:I = 0xe

.field public static final o:I = 0xf

.field public static final p:I = 0x10

.field public static final q:I = 0x11

.field public static final r:I = 0x12

.field public static final s:I = 0x13

.field public static final t:I = 0x14

.field public static final u:I = 0x15
