###### Class com.huawei.openalliance.ad.ppskit.utils.au (com.huawei.openalliance.ad.ppskit.utils.au)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/au;
.super Ljava/lang/Object;


# instance fields
.field private a:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/os/Handler;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/au;->a:Landroid/os/Handler;

    return-void
.end method

.method private a()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/au;->a:Landroid/os/Handler;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    if-nez v0, :cond_d

    return v1

    :cond_d
    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    if-ne v2, v0, :cond_19

    const/4 v0, 0x1

    return v0

    :cond_19
    return v1
.end method


# virtual methods
.method public a(Ljava/lang/Runnable;)V
    .registers 5

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/au;->a(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void
.end method

.method public a(Ljava/lang/Runnable;J)V
    .registers 5

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/au;->a(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void
.end method

.method public a(Ljava/lang/Runnable;Ljava/lang/String;)V
    .registers 5

    const-wide/16 v0, 0x0

    invoke-virtual {p0, p1, p2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/au;->a(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void
.end method

.method public a(Ljava/lang/Runnable;Ljava/lang/String;J)V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/au;->a:Landroid/os/Handler;

    if-nez v0, :cond_5

    goto :goto_7

    :cond_5
    if-nez p1, :cond_8

    :goto_7
    return-void

    :cond_8
    const-wide/16 v0, 0x0

    cmp-long v2, p3, v0

    if-gez v2, :cond_f

    move-wide p3, v0

    :cond_f
    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/utils/dj;

    invoke-direct {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dj;-><init>(Ljava/lang/Runnable;)V

    cmp-long p1, p3, v0

    if-nez p1, :cond_22

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/au;->a()Z

    move-result p1

    if-eqz p1, :cond_22

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dj;->run()V

    return-void

    :cond_22
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p3

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x16

    if-lt p1, p3, :cond_3f

    :try_start_2d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/au;->a:Landroid/os/Handler;

    invoke-static {p1, v2}, Landroid/os/Message;->obtain(Landroid/os/Handler;Ljava/lang/Runnable;)Landroid/os/Message;

    move-result-object p1

    const/4 p3, 0x1

    invoke-virtual {p1, p3}, Landroid/os/Message;->setAsynchronous(Z)V

    iput-object p2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/au;->a:Landroid/os/Handler;

    invoke-virtual {p3, p1, v0, v1}, Landroid/os/Handler;->sendMessageAtTime(Landroid/os/Message;J)Z
    :try_end_3e
    .catchall {:try_start_2d .. :try_end_3e} :catchall_3f

    return-void

    :catchall_3f
    :cond_3f
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/au;->a:Landroid/os/Handler;

    invoke-virtual {p1, v2, p2, v0, v1}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/au;->a:Landroid/os/Handler;

    if-nez v0, :cond_5

    goto :goto_7

    :cond_5
    if-nez p1, :cond_8

    :goto_7
    return-void

    :cond_8
    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method
