###### Class com.huawei.openalliance.ad.utils.h (com.huawei.openalliance.ad.utils.h)
.class public Lcom/huawei/openalliance/ad/utils/h;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# instance fields
.field private final Code:Ljava/lang/ThreadGroup;

.field private final I:Ljava/lang/String;

.field private final V:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final Z:I


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x5

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/utils/h;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/utils/h;->V:Ljava/util/concurrent/atomic/AtomicInteger;

    iput p2, p0, Lcom/huawei/openalliance/ad/utils/h;->Z:I

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Thread;->getThreadGroup()Ljava/lang/ThreadGroup;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/utils/h;->Code:Ljava/lang/ThreadGroup;

    const-string p2, "-pool-thread-"

    invoke-static {p1, p2}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/h;->I:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 8

    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/h;->Code:Ljava/lang/ThreadGroup;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/utils/h;->I:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/utils/h;->V:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-wide/16 v4, 0x0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Ljava/lang/Thread;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;Ljava/lang/String;J)V

    invoke-virtual {v0}, Ljava/lang/Thread;->isDaemon()Z

    move-result p1

    if-eqz p1, :cond_2b

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Ljava/lang/Thread;->setDaemon(Z)V

    :cond_2b
    invoke-virtual {v0}, Ljava/lang/Thread;->getPriority()I

    move-result p1

    iget v1, p0, Lcom/huawei/openalliance/ad/utils/h;->Z:I

    if-eq p1, v1, :cond_36

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setPriority(I)V

    :cond_36
    return-object v0
.end method
