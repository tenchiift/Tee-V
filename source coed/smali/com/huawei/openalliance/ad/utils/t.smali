###### Class com.huawei.openalliance.ad.utils.t (com.huawei.openalliance.ad.utils.t)
.class public Lcom/huawei/openalliance/ad/utils/t;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "HandlerExecAgent"

.field private static final I:J = 0xea60L

.field private static final V:Ljava/lang/String; = "handler_exec_release_task"

.field private static final Z:Ljava/lang/String; = "handler_exec_thread"


# instance fields
.field private final B:[B

.field private final C:[B

.field private D:Landroid/os/HandlerThread;

.field private F:Lcom/huawei/openalliance/ad/utils/s;

.field private L:I

.field private final S:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v1, v0, [B

    iput-object v1, p0, Lcom/huawei/openalliance/ad/utils/t;->B:[B

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/huawei/openalliance/ad/utils/t;->C:[B

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string p1, "handler_exec_thread"

    :cond_14
    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/t;->S:Ljava/lang/String;

    return-void
.end method

.method private B()V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/t;->Z()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/t;->C:[B

    monitor-enter v0

    :try_start_a
    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/t;->D:Landroid/os/HandlerThread;

    if-nez v1, :cond_3a

    const-string v1, "HandlerExecAgent"

    const-string v2, "init handler thread"

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Landroid/os/HandlerThread;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/utils/t;->S:Ljava/lang/String;

    invoke-direct {v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    if-eqz v2, :cond_37

    iput-object v1, p0, Lcom/huawei/openalliance/ad/utils/t;->D:Landroid/os/HandlerThread;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/huawei/openalliance/ad/utils/s;

    invoke-direct {v2, v1}, Lcom/huawei/openalliance/ad/utils/s;-><init>(Landroid/os/Handler;)V

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/utils/t;->Code(Lcom/huawei/openalliance/ad/utils/s;)V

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

.method private C()Lcom/huawei/openalliance/ad/utils/s;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/t;->B:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/t;->F:Lcom/huawei/openalliance/ad/utils/s;

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/utils/t;Landroid/os/HandlerThread;)Landroid/os/HandlerThread;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/t;->D:Landroid/os/HandlerThread;

    return-object p1
.end method

.method private Code(Lcom/huawei/openalliance/ad/utils/s;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/t;->B:[B

    monitor-enter v0

    :try_start_3
    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/t;->F:Lcom/huawei/openalliance/ad/utils/s;

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p1
.end method

.method private Code(Lcom/huawei/openalliance/ad/utils/t$a;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/utils/t$2;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/utils/t$2;-><init>(Lcom/huawei/openalliance/ad/utils/t;Lcom/huawei/openalliance/ad/utils/t$a;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->Z(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/utils/t;Lcom/huawei/openalliance/ad/utils/s;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/utils/t;->Code(Lcom/huawei/openalliance/ad/utils/s;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/utils/t;)[B
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/utils/t;->C:[B

    return-object p0
.end method

.method private I()V
    .registers 6

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/t;->C()Lcom/huawei/openalliance/ad/utils/s;

    move-result-object v0

    if-eqz v0, :cond_1a

    const-string v1, "HandlerExecAgent"

    const-string v2, "delay quit thread"

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/openalliance/ad/utils/t$1;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/utils/t$1;-><init>(Lcom/huawei/openalliance/ad/utils/t;)V

    const-string v2, "handler_exec_release_task"

    const-wide/32 v3, 0xea60

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/huawei/openalliance/ad/utils/s;->Code(Ljava/lang/Runnable;Ljava/lang/String;J)V

    :cond_1a
    return-void
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/utils/t;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/t;->B()V

    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/utils/t;)Landroid/os/HandlerThread;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/utils/t;->D:Landroid/os/HandlerThread;

    return-object p0
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/utils/t;)Lcom/huawei/openalliance/ad/utils/s;
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/t;->C()Lcom/huawei/openalliance/ad/utils/s;

    move-result-object p0

    return-object p0
.end method

.method private Z()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/t;->B:[B

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lcom/huawei/openalliance/ad/utils/t;->L:I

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


# virtual methods
.method public Code()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/t;->B:[B

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lcom/huawei/openalliance/ad/utils/t;->L:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lcom/huawei/openalliance/ad/utils/t;->L:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/t;->C()Lcom/huawei/openalliance/ad/utils/s;

    move-result-object v1

    if-eqz v1, :cond_17

    const-string v3, "handler_exec_release_task"

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/utils/s;->Code(Ljava/lang/String;)V

    goto :goto_17

    :catchall_15
    move-exception v1

    goto :goto_31

    :cond_17
    :goto_17
    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v1

    if-eqz v1, :cond_2f

    const-string v1, "HandlerExecAgent"

    const-string v3, "acquire exec agent. ref count: %d"

    iget v4, p0, Lcom/huawei/openalliance/ad/utils/t;->L:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v4, v2, v5

    invoke-static {v1, v3, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2f
    monitor-exit v0

    return-void

    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_3 .. :try_end_32} :catchall_15

    throw v1
.end method

.method public Code(Ljava/lang/Runnable;)V
    .registers 9

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/t;->Z()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/t;->C()Lcom/huawei/openalliance/ad/utils/s;

    move-result-object v0

    if-eqz v0, :cond_11

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/utils/s;->Code(Ljava/lang/Runnable;)V

    return-void

    :cond_11
    new-instance v1, Lcom/huawei/openalliance/ad/utils/t$a;

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    const/4 v2, 0x1

    move-object v3, p1

    invoke-direct/range {v1 .. v6}, Lcom/huawei/openalliance/ad/utils/t$a;-><init>(ILjava/lang/Runnable;Ljava/lang/String;J)V

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/utils/t;->Code(Lcom/huawei/openalliance/ad/utils/t$a;)V

    return-void
.end method

.method public Code(Ljava/lang/Runnable;Ljava/lang/String;J)V
    .registers 12

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/t;->Z()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/t;->C()Lcom/huawei/openalliance/ad/utils/s;

    move-result-object v0

    if-eqz v0, :cond_11

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/utils/s;->Code(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void

    :cond_11
    new-instance v1, Lcom/huawei/openalliance/ad/utils/t$a;

    const/4 v2, 0x1

    move-object v3, p1

    move-object v4, p2

    move-wide v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/huawei/openalliance/ad/utils/t$a;-><init>(ILjava/lang/Runnable;Ljava/lang/String;J)V

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/utils/t;->Code(Lcom/huawei/openalliance/ad/utils/t$a;)V

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 9

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/t;->Z()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/t;->C()Lcom/huawei/openalliance/ad/utils/s;

    move-result-object v0

    if-eqz v0, :cond_11

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/utils/s;->Code(Ljava/lang/String;)V

    return-void

    :cond_11
    new-instance v1, Lcom/huawei/openalliance/ad/utils/t$a;

    const/4 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v2, 0x2

    move-object v4, p1

    invoke-direct/range {v1 .. v6}, Lcom/huawei/openalliance/ad/utils/t$a;-><init>(ILjava/lang/Runnable;Ljava/lang/String;J)V

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/utils/t;->Code(Lcom/huawei/openalliance/ad/utils/t$a;)V

    return-void
.end method

.method public V()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/t;->B:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/t;->Z()Z

    move-result v1

    if-nez v1, :cond_14

    const-string v1, "HandlerExecAgent"

    const-string v2, "release exec agent - not working"

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :cond_10
    :goto_10
    monitor-exit v0

    return-void

    :catchall_12
    move-exception v1

    goto :goto_3a

    :cond_14
    iget v1, p0, Lcom/huawei/openalliance/ad/utils/t;->L:I

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/huawei/openalliance/ad/utils/t;->L:I

    const/4 v3, 0x0

    if-gtz v1, :cond_22

    iput v3, p0, Lcom/huawei/openalliance/ad/utils/t;->L:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/t;->I()V

    :cond_22
    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v1

    if-eqz v1, :cond_10

    const-string v1, "HandlerExecAgent"

    const-string v4, "release exec agent - ref count: %d"

    iget v5, p0, Lcom/huawei/openalliance/ad/utils/t;->L:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v5, v2, v3

    invoke-static {v1, v4, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_10

    :goto_3a
    monitor-exit v0
    :try_end_3b
    .catchall {:try_start_3 .. :try_end_3b} :catchall_12

    throw v1
.end method

###### Class com.huawei.openalliance.ad.utils.t.AnonymousClass1 (com.huawei.openalliance.ad.utils.t$1)
.class Lcom/huawei/openalliance/ad/utils/t$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/utils/t;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/utils/t;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/t$1;->Code:Lcom/huawei/openalliance/ad/utils/t;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/t$1;->Code:Lcom/huawei/openalliance/ad/utils/t;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/t;->Code(Lcom/huawei/openalliance/ad/utils/t;)[B

    move-result-object v0

    monitor-enter v0

    :try_start_7
    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/t$1;->Code:Lcom/huawei/openalliance/ad/utils/t;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/t;->V(Lcom/huawei/openalliance/ad/utils/t;)Landroid/os/HandlerThread;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_21

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/t$1;->Code:Lcom/huawei/openalliance/ad/utils/t;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/t;->V(Lcom/huawei/openalliance/ad/utils/t;)Landroid/os/HandlerThread;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/HandlerThread;->quitSafely()Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/t$1;->Code:Lcom/huawei/openalliance/ad/utils/t;

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/utils/t;->Code(Lcom/huawei/openalliance/ad/utils/t;Landroid/os/HandlerThread;)Landroid/os/HandlerThread;

    goto :goto_21

    :catchall_1f
    move-exception v1

    goto :goto_2f

    :cond_21
    :goto_21
    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/t$1;->Code:Lcom/huawei/openalliance/ad/utils/t;

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/utils/t;->Code(Lcom/huawei/openalliance/ad/utils/t;Lcom/huawei/openalliance/ad/utils/s;)V

    const-string v1, "HandlerExecAgent"

    const-string v2, "quit thread and release"

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    monitor-exit v0

    return-void

    :goto_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_7 .. :try_end_30} :catchall_1f

    throw v1
.end method

###### Class com.huawei.openalliance.ad.utils.t.AnonymousClass2 (com.huawei.openalliance.ad.utils.t$2)
.class Lcom/huawei/openalliance/ad/utils/t$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/utils/t$a;

.field final synthetic V:Lcom/huawei/openalliance/ad/utils/t;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/utils/t;Lcom/huawei/openalliance/ad/utils/t$a;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/t$2;->V:Lcom/huawei/openalliance/ad/utils/t;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/utils/t$2;->Code:Lcom/huawei/openalliance/ad/utils/t$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/t$2;->V:Lcom/huawei/openalliance/ad/utils/t;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/t;->I(Lcom/huawei/openalliance/ad/utils/t;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/t$2;->V:Lcom/huawei/openalliance/ad/utils/t;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/t;->Z(Lcom/huawei/openalliance/ad/utils/t;)Lcom/huawei/openalliance/ad/utils/s;

    move-result-object v0

    if-eqz v0, :cond_26

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/t$2;->Code:Lcom/huawei/openalliance/ad/utils/t$a;

    iget v2, v1, Lcom/huawei/openalliance/ad/utils/t$a;->I:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1e

    iget-object v2, v1, Lcom/huawei/openalliance/ad/utils/t$a;->Z:Ljava/lang/Runnable;

    iget-object v3, v1, Lcom/huawei/openalliance/ad/utils/t$a;->B:Ljava/lang/String;

    iget-wide v4, v1, Lcom/huawei/openalliance/ad/utils/t$a;->C:J

    invoke-virtual {v0, v2, v3, v4, v5}, Lcom/huawei/openalliance/ad/utils/s;->Code(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void

    :cond_1e
    const/4 v3, 0x2

    if-ne v2, v3, :cond_26

    iget-object v1, v1, Lcom/huawei/openalliance/ad/utils/t$a;->B:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/utils/s;->Code(Ljava/lang/String;)V

    :cond_26
    return-void
.end method

###### Class com.huawei.openalliance.ad.utils.t.a (com.huawei.openalliance.ad.utils.t$a)
.class Lcom/huawei/openalliance/ad/utils/t$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field static final Code:I = 0x1

.field static final V:I = 0x2


# instance fields
.field B:Ljava/lang/String;

.field C:J

.field I:I

.field Z:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(ILjava/lang/Runnable;Ljava/lang/String;J)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/huawei/openalliance/ad/utils/t$a;->I:I

    iput-object p2, p0, Lcom/huawei/openalliance/ad/utils/t$a;->Z:Ljava/lang/Runnable;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/utils/t$a;->B:Ljava/lang/String;

    iput-wide p4, p0, Lcom/huawei/openalliance/ad/utils/t$a;->C:J

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CacheTask{taskType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/huawei/openalliance/ad/utils/t$a;->I:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", id=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/t$a;->B:Ljava/lang/String;

    const-string v2, "\'}"

    invoke-static {v0, v1, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
