###### Class com.huawei.openalliance.ad.ppskit.utils.av (com.huawei.openalliance.ad.ppskit.utils.av)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/av;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "HandlerExecAgent"

.field private static final b:Ljava/lang/String; = "handler_exec_release_task"

.field private static final c:J = 0xea60L

.field private static final d:Ljava/lang/String; = "PPS-handler_exec_thread"


# instance fields
.field private final e:[B

.field private final f:[B

.field private final g:Ljava/lang/String;

.field private h:Lcom/huawei/openalliance/ad/ppskit/utils/au;

.field private i:Landroid/os/HandlerThread;

.field private j:I


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v1, v0, [B

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av;->e:[B

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av;->f:[B

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string p1, "PPS-handler_exec_thread"

    :cond_14
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av;->g:Ljava/lang/String;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/utils/av;Landroid/os/HandlerThread;)Landroid/os/HandlerThread;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av;->i:Landroid/os/HandlerThread;

    return-object p1
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/utils/au;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av;->e:[B

    monitor-enter v0

    :try_start_3
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av;->h:Lcom/huawei/openalliance/ad/ppskit/utils/au;

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p1
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/utils/av$a;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/av$2;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/av$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/utils/av;Lcom/huawei/openalliance/ad/ppskit/utils/av$a;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->e(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/utils/av;Lcom/huawei/openalliance/ad/ppskit/utils/au;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->a(Lcom/huawei/openalliance/ad/ppskit/utils/au;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/utils/av;)[B
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av;->f:[B

    return-object p0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/utils/av;)Landroid/os/HandlerThread;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av;->i:Landroid/os/HandlerThread;

    return-object p0
.end method

.method private c()V
    .registers 6

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->f()Lcom/huawei/openalliance/ad/ppskit/utils/au;

    move-result-object v0

    if-eqz v0, :cond_1a

    const-string v1, "HandlerExecAgent"

    const-string v2, "delay quit thread"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/utils/av$1;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/av$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/utils/av;)V

    const-string v2, "handler_exec_release_task"

    const-wide/32 v3, 0xea60

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/au;->a(Ljava/lang/Runnable;Ljava/lang/String;J)V

    :cond_1a
    return-void
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/utils/av;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->e()V

    return-void
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/utils/av;)Lcom/huawei/openalliance/ad/ppskit/utils/au;
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->f()Lcom/huawei/openalliance/ad/ppskit/utils/au;

    move-result-object p0

    return-object p0
.end method

.method private d()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av;->e:[B

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av;->j:I

    if-lez v1, :cond_9

    const/4 v1, 0x1

    goto :goto_a

    :cond_9
    const/4 v1, 0x0

    :goto_a
    monitor-exit v0

    return v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method private e()V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->d()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av;->f:[B

    monitor-enter v0

    :try_start_a
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av;->i:Landroid/os/HandlerThread;

    if-nez v1, :cond_3a

    const-string v1, "HandlerExecAgent"

    const-string v2, "init handler thread"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Landroid/os/HandlerThread;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av;->g:Ljava/lang/String;

    invoke-direct {v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    if-eqz v2, :cond_37

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av;->i:Landroid/os/HandlerThread;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/utils/au;

    invoke-direct {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/au;-><init>(Landroid/os/Handler;)V

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->a(Lcom/huawei/openalliance/ad/ppskit/utils/au;)V

    goto :goto_3a

    :catchall_35
    move-exception v1

    goto :goto_3c

    :cond_37
    invoke-virtual {v1}, Landroid/os/HandlerThread;->quit()Z

    :cond_3a
    :goto_3a
    monitor-exit v0

    return-void

    :goto_3c
    monitor-exit v0
    :try_end_3d
    .catchall {:try_start_a .. :try_end_3d} :catchall_35

    throw v1
.end method

.method private f()Lcom/huawei/openalliance/ad/ppskit/utils/au;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av;->e:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av;->h:Lcom/huawei/openalliance/ad/ppskit/utils/au;

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method


# virtual methods
.method public a()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av;->e:[B

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av;->j:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av;->j:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->f()Lcom/huawei/openalliance/ad/ppskit/utils/au;

    move-result-object v1

    if-eqz v1, :cond_17

    const-string v3, "handler_exec_release_task"

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/au;->a(Ljava/lang/String;)V

    goto :goto_17

    :catchall_15
    move-exception v1

    goto :goto_31

    :cond_17
    :goto_17
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_2f

    const-string v1, "HandlerExecAgent"

    const-string v3, "acquire exec agent. ref count: %d"

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av;->j:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v4, v2, v5

    invoke-static {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2f
    monitor-exit v0

    return-void

    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_3 .. :try_end_32} :catchall_15

    throw v1
.end method

.method public a(Ljava/lang/Runnable;)V
    .registers 9

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->d()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->f()Lcom/huawei/openalliance/ad/ppskit/utils/au;

    move-result-object v0

    if-eqz v0, :cond_11

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/au;->a(Ljava/lang/Runnable;)V

    return-void

    :cond_11
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/utils/av$a;

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    const/4 v2, 0x1

    move-object v3, p1

    invoke-direct/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/utils/av$a;-><init>(ILjava/lang/Runnable;Ljava/lang/String;J)V

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->a(Lcom/huawei/openalliance/ad/ppskit/utils/av$a;)V

    return-void
.end method

.method public a(Ljava/lang/Runnable;Ljava/lang/String;J)V
    .registers 12

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->d()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->f()Lcom/huawei/openalliance/ad/ppskit/utils/au;

    move-result-object v0

    if-eqz v0, :cond_11

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/utils/au;->a(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void

    :cond_11
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/utils/av$a;

    const/4 v2, 0x1

    move-object v3, p1

    move-object v4, p2

    move-wide v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/utils/av$a;-><init>(ILjava/lang/Runnable;Ljava/lang/String;J)V

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->a(Lcom/huawei/openalliance/ad/ppskit/utils/av$a;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 9

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->d()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->f()Lcom/huawei/openalliance/ad/ppskit/utils/au;

    move-result-object v0

    if-eqz v0, :cond_11

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/au;->a(Ljava/lang/String;)V

    return-void

    :cond_11
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/utils/av$a;

    const/4 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v2, 0x2

    move-object v4, p1

    invoke-direct/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/utils/av$a;-><init>(ILjava/lang/Runnable;Ljava/lang/String;J)V

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->a(Lcom/huawei/openalliance/ad/ppskit/utils/av$a;)V

    return-void
.end method

.method public b()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av;->e:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->d()Z

    move-result v1

    if-nez v1, :cond_14

    const-string v1, "HandlerExecAgent"

    const-string v2, "release exec agent - not working"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_10
    :goto_10
    monitor-exit v0

    return-void

    :catchall_12
    move-exception v1

    goto :goto_3a

    :cond_14
    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av;->j:I

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av;->j:I

    const/4 v3, 0x0

    if-gtz v1, :cond_22

    iput v3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av;->j:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->c()V

    :cond_22
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_10

    const-string v1, "HandlerExecAgent"

    const-string v4, "release exec agent - ref count: %d"

    iget v5, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av;->j:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v5, v2, v3

    invoke-static {v1, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_10

    :goto_3a
    monitor-exit v0
    :try_end_3b
    .catchall {:try_start_3 .. :try_end_3b} :catchall_12

    throw v1
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.av.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.utils.av$1)
.class Lcom/huawei/openalliance/ad/ppskit/utils/av$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/utils/av;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/utils/av;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av$1;->a:Lcom/huawei/openalliance/ad/ppskit/utils/av;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av$1;->a:Lcom/huawei/openalliance/ad/ppskit/utils/av;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->a(Lcom/huawei/openalliance/ad/ppskit/utils/av;)[B

    move-result-object v0

    monitor-enter v0

    :try_start_7
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av$1;->a:Lcom/huawei/openalliance/ad/ppskit/utils/av;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->b(Lcom/huawei/openalliance/ad/ppskit/utils/av;)Landroid/os/HandlerThread;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_21

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av$1;->a:Lcom/huawei/openalliance/ad/ppskit/utils/av;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->b(Lcom/huawei/openalliance/ad/ppskit/utils/av;)Landroid/os/HandlerThread;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/HandlerThread;->quitSafely()Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av$1;->a:Lcom/huawei/openalliance/ad/ppskit/utils/av;

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->a(Lcom/huawei/openalliance/ad/ppskit/utils/av;Landroid/os/HandlerThread;)Landroid/os/HandlerThread;

    goto :goto_21

    :catchall_1f
    move-exception v1

    goto :goto_2f

    :cond_21
    :goto_21
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av$1;->a:Lcom/huawei/openalliance/ad/ppskit/utils/av;

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->a(Lcom/huawei/openalliance/ad/ppskit/utils/av;Lcom/huawei/openalliance/ad/ppskit/utils/au;)V

    const-string v1, "HandlerExecAgent"

    const-string v2, "quit thread and release"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    monitor-exit v0

    return-void

    :goto_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_7 .. :try_end_30} :catchall_1f

    throw v1
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.av.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.utils.av$2)
.class Lcom/huawei/openalliance/ad/ppskit/utils/av$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/utils/av$a;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/av;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/utils/av;Lcom/huawei/openalliance/ad/ppskit/utils/av$a;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av$2;->b:Lcom/huawei/openalliance/ad/ppskit/utils/av;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av$2;->a:Lcom/huawei/openalliance/ad/ppskit/utils/av$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av$2;->b:Lcom/huawei/openalliance/ad/ppskit/utils/av;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->c(Lcom/huawei/openalliance/ad/ppskit/utils/av;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av$2;->b:Lcom/huawei/openalliance/ad/ppskit/utils/av;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->d(Lcom/huawei/openalliance/ad/ppskit/utils/av;)Lcom/huawei/openalliance/ad/ppskit/utils/au;

    move-result-object v0

    if-eqz v0, :cond_26

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av$2;->a:Lcom/huawei/openalliance/ad/ppskit/utils/av$a;

    iget v2, v1, Lcom/huawei/openalliance/ad/ppskit/utils/av$a;->c:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1e

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/utils/av$a;->d:Ljava/lang/Runnable;

    iget-object v3, v1, Lcom/huawei/openalliance/ad/ppskit/utils/av$a;->e:Ljava/lang/String;

    iget-wide v4, v1, Lcom/huawei/openalliance/ad/ppskit/utils/av$a;->f:J

    invoke-virtual {v0, v2, v3, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/au;->a(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void

    :cond_1e
    const/4 v3, 0x2

    if-ne v2, v3, :cond_26

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/av$a;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/au;->a(Ljava/lang/String;)V

    :cond_26
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.av.a (com.huawei.openalliance.ad.ppskit.utils.av$a)
.class Lcom/huawei/openalliance/ad/ppskit/utils/av$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field static final a:I = 0x1

.field static final b:I = 0x2


# instance fields
.field c:I

.field d:Ljava/lang/Runnable;

.field e:Ljava/lang/String;

.field f:J


# direct methods
.method public constructor <init>(ILjava/lang/Runnable;Ljava/lang/String;J)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av$a;->c:I

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av$a;->d:Ljava/lang/Runnable;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av$a;->e:Ljava/lang/String;

    iput-wide p4, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av$a;->f:J

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CacheTask{taskType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av$a;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", id=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/av$a;->e:Ljava/lang/String;

    const-string v2, "\'}"

    invoke-static {v0, v1, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
