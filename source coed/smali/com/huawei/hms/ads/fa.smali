###### Class com.huawei.hms.ads.fa (com.huawei.hms.ads.fa)
.class public Lcom/huawei/hms/ads/fa;
.super Lcom/huawei/hms/ads/ev;


# static fields
.field private static final I:Ljava/lang/String; = "HiAdLog"

.field private static final V:I = 0x3c


# instance fields
.field private final B:Ljava/util/concurrent/Executor;

.field private final Z:Lcom/huawei/hms/ads/fc;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fc;)V
    .registers 10

    invoke-direct {p0}, Lcom/huawei/hms/ads/ev;-><init>()V

    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v6}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v7, Lcom/huawei/openalliance/ad/utils/h;

    const-string v1, "FileLog"

    invoke-direct {v7, v1}, Lcom/huawei/openalliance/ad/utils/h;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-wide/16 v3, 0x3c

    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/fa;->B:Ljava/util/concurrent/Executor;

    iput-object p1, p0, Lcom/huawei/hms/ads/fa;->Z:Lcom/huawei/hms/ads/fc;

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/fa;)Lcom/huawei/hms/ads/fc;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/fa;->Z:Lcom/huawei/hms/ads/fc;

    return-object p0
.end method


# virtual methods
.method public Code(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/hms/ads/fc;
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/fa;->B:Ljava/util/concurrent/Executor;

    new-instance v1, Lcom/huawei/hms/ads/fa$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/huawei/hms/ads/fa$1;-><init>(Lcom/huawei/hms/ads/fa;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/ev;->Code:Lcom/huawei/hms/ads/fc;

    if-eqz v0, :cond_11

    invoke-interface {v0, p1, p2}, Lcom/huawei/hms/ads/fc;->Code(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/hms/ads/fc;

    :cond_11
    return-object p0
.end method

.method public Code(Lcom/huawei/hms/ads/fe;ILjava/lang/String;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/fa;->B:Ljava/util/concurrent/Executor;

    new-instance v1, Lcom/huawei/hms/ads/fa$2;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/huawei/hms/ads/fa$2;-><init>(Lcom/huawei/hms/ads/fa;Lcom/huawei/hms/ads/fe;ILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/ev;->Code:Lcom/huawei/hms/ads/fc;

    if-eqz v0, :cond_11

    invoke-interface {v0, p1, p2, p3}, Lcom/huawei/hms/ads/fc;->Code(Lcom/huawei/hms/ads/fe;ILjava/lang/String;)V

    :cond_11
    return-void
.end method

###### Class com.huawei.hms.ads.fa.AnonymousClass1 (com.huawei.hms.ads.fa$1)
.class Lcom/huawei/hms/ads/fa$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Ljava/lang/String;

.field final synthetic I:Lcom/huawei/hms/ads/fa;

.field final synthetic V:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fa;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/fa$1;->I:Lcom/huawei/hms/ads/fa;

    iput-object p2, p0, Lcom/huawei/hms/ads/fa$1;->Code:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/hms/ads/fa$1;->V:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/huawei/hms/ads/fa$1;->I:Lcom/huawei/hms/ads/fa;

    invoke-static {v0}, Lcom/huawei/hms/ads/fa;->Code(Lcom/huawei/hms/ads/fa;)Lcom/huawei/hms/ads/fc;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/fa$1;->Code:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/hms/ads/fa$1;->V:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/huawei/hms/ads/fc;->Code(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/hms/ads/fc;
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

    const-string v1, "HiAdLog"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

###### Class com.huawei.hms.ads.fa.AnonymousClass2 (com.huawei.hms.ads.fa$2)
.class Lcom/huawei/hms/ads/fa$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/fe;

.field final synthetic I:Ljava/lang/String;

.field final synthetic V:I

.field final synthetic Z:Lcom/huawei/hms/ads/fa;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fa;Lcom/huawei/hms/ads/fe;ILjava/lang/String;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/hms/ads/fa$2;->Z:Lcom/huawei/hms/ads/fa;

    iput-object p2, p0, Lcom/huawei/hms/ads/fa$2;->Code:Lcom/huawei/hms/ads/fe;

    iput p3, p0, Lcom/huawei/hms/ads/fa$2;->V:I

    iput-object p4, p0, Lcom/huawei/hms/ads/fa$2;->I:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    :try_start_0
    iget-object v0, p0, Lcom/huawei/hms/ads/fa$2;->Z:Lcom/huawei/hms/ads/fa;

    invoke-static {v0}, Lcom/huawei/hms/ads/fa;->Code(Lcom/huawei/hms/ads/fa;)Lcom/huawei/hms/ads/fc;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/fa$2;->Code:Lcom/huawei/hms/ads/fe;

    iget v2, p0, Lcom/huawei/hms/ads/fa$2;->V:I

    iget-object v3, p0, Lcom/huawei/hms/ads/fa$2;->I:Ljava/lang/String;

    invoke-interface {v0, v1, v2, v3}, Lcom/huawei/hms/ads/fc;->Code(Lcom/huawei/hms/ads/fe;ILjava/lang/String;)V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    return-void

    :catchall_10
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "log err: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "HiAdLog"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
