###### Class com.huawei.openalliance.ad.ppskit.download.DownloadTask (com.huawei.openalliance.ad.ppskit.download.DownloadTask)
.class public Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;,
        Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$b;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;",
        ">;"
    }
.end annotation


# static fields
.field private static final SEQ:Ljava/util/concurrent/atomic/AtomicLong;


# instance fields
.field private agRealFailedReason:I

.field private agVerifyCode:Ljava/lang/String;

.field private allowedMobileNetowrk:Z

.field private cacheType:Ljava/lang/String;

.field private canceled:Z

.field private checkSha256:Z

.field private contentResource:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;

.field private downloadBlockInfo:Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;

.field private downloadFromSafeUrl:Z

.field private downloadParameter:Ljava/lang/String;

.field private downloadStartSize:J

.field private downloadedSize:J

.field private failedReason:I

.field private fileTotalSize:J

.field private httpConnection:Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/f;
    .end annotation
.end field

.field private id:I

.field private isWorking:Z

.field private localPath:Ljava/lang/String;

.field private final lock:[B

.field private pauseReason:I

.field private priority:I

.field private progress:I

.field private redirectCount:I

.field private redirectUrl:Ljava/lang/String;

.field private safeUrl:Ljava/lang/String;

.field private final seqNum:J

.field private sha256:Ljava/lang/String;

.field private shouldNotUploadPauseEvent:Z

.field private status:I

.field private tmpLocalPath:Ljava/lang/String;

.field private url:Ljava/lang/String;

.field private worker:Lcom/huawei/openalliance/ad/ppskit/download/k;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->SEQ:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v1, v0, [B

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->lock:[B

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->checkSha256:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->status:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->failedReason:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->pauseReason:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->canceled:Z

    const-string v1, "normal"

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->cacheType:Ljava/lang/String;

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->agRealFailedReason:I

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->SEQ:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->getAndIncrement()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->seqNum:J

    return-void
.end method


# virtual methods
.method public A()Ljava/lang/String;
    .registers 2

    const-string v0, ""

    return-object v0
.end method

.method public B()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->downloadParameter:Ljava/lang/String;

    return-object v0
.end method

.method public C()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->isWorking:Z

    return v0
.end method

.method public D()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public E()Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->httpConnection:Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;

    return-object v0
.end method

.method public F()Lcom/huawei/openalliance/ad/ppskit/download/k;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->worker:Lcom/huawei/openalliance/ad/ppskit/download/k;

    return-object v0
.end method

.method public G()V
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->F()Lcom/huawei/openalliance/ad/ppskit/download/k;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/download/k;->a(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V

    :cond_9
    return-void
.end method

.method public H()Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->downloadBlockInfo:Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;

    return-object v0
.end method

.method public I()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->downloadBlockInfo:Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-wide v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->downloadStartSize:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-gtz v5, :cond_17

    iget-wide v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->downloadedSize:J

    iget-wide v3, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->fileTotalSize:J

    cmp-long v5, v1, v3

    if-nez v5, :cond_17

    const/4 v1, 0x1

    goto :goto_18

    :cond_17
    const/4 v1, 0x0

    :goto_18
    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;->a(Z)V

    return-void
.end method

.method public J()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->downloadStartSize:J

    return-wide v0
.end method

.method public K()Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;->a:Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;

    return-object v0
.end method

.method public L()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->checkSha256:Z

    return v0
.end method

.method public M()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->shouldNotUploadPauseEvent:Z

    return v0
.end method

.method public N()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->contentResource:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;

    return-object v0
.end method

.method public O()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->agVerifyCode:Ljava/lang/String;

    return-object v0
.end method

.method public P()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->cacheType:Ljava/lang/String;

    return-object v0
.end method

.method public a()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->id:I

    return v0
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)I
    .registers 7

    const/4 v0, -0x1

    if-nez p1, :cond_4

    return v0

    :cond_4
    iget v1, p1, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->priority:I

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->priority:I

    sub-int/2addr v1, v2

    if-nez v1, :cond_16

    iget-wide v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->seqNum:J

    iget-wide v3, p1, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->seqNum:J

    cmp-long p1, v1, v3

    if-gez p1, :cond_14

    return v0

    :cond_14
    const/4 p1, 0x1

    return p1

    :cond_16
    return v1
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->id:I

    return-void
.end method

.method public a(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->fileTotalSize:J

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->downloadBlockInfo:Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->httpConnection:Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->contentResource:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/download/k;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->worker:Lcom/huawei/openalliance/ad/ppskit/download/k;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->url:Ljava/lang/String;

    return-void
.end method

.method public a(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->allowedMobileNetowrk:Z

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->url:Ljava/lang/String;

    return-object v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->agRealFailedReason:I

    return-void
.end method

.method public b(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->downloadedSize:J

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->safeUrl:Ljava/lang/String;

    return-void
.end method

.method public b(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->canceled:Z

    return-void
.end method

.method public c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->safeUrl:Ljava/lang/String;

    return-object v0
.end method

.method public c(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->lock:[B

    monitor-enter v0

    :try_start_3
    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->status:I

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p1
.end method

.method public c(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->downloadStartSize:J

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->sha256:Ljava/lang/String;

    return-void
.end method

.method public c(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->downloadFromSafeUrl:Z

    return-void
.end method

.method public synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->a(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)I

    move-result p1

    return p1
.end method

.method public d()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->sha256:Ljava/lang/String;

    return-object v0
.end method

.method public d(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->failedReason:I

    return-void
.end method

.method public d(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->localPath:Ljava/lang/String;

    return-void
.end method

.method public d(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->isWorking:Z

    return-void
.end method

.method public e()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->localPath:Ljava/lang/String;

    return-object v0
.end method

.method public e(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->priority:I

    return-void
.end method

.method public e(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->tmpLocalPath:Ljava/lang/String;

    return-void
.end method

.method public e(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->checkSha256:Z

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 4

    if-eqz p1, :cond_1b

    const/4 v0, 0x1

    if-ne p0, p1, :cond_6

    return v0

    :cond_6
    instance-of v1, p1, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;

    if-eqz v1, :cond_1b

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->o()Ljava/lang/String;

    move-result-object v1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->o()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1b

    return v0

    :cond_1b
    const/4 p1, 0x0

    return p1
.end method

.method public f()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->tmpLocalPath:Ljava/lang/String;

    return-object v0
.end method

.method public f(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->progress:I

    return-void
.end method

.method public f(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->redirectUrl:Ljava/lang/String;

    return-void
.end method

.method public f(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->shouldNotUploadPauseEvent:Z

    return-void
.end method

.method public g()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->fileTotalSize:J

    return-wide v0
.end method

.method public g(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->pauseReason:I

    return-void
.end method

.method public g(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->downloadParameter:Ljava/lang/String;

    return-void
.end method

.method public h()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->downloadedSize:J

    return-wide v0
.end method

.method public h(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->redirectCount:I

    return-void
.end method

.method public h(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->agVerifyCode:Ljava/lang/String;

    return-void
.end method

.method public hashCode()I
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->o()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->o()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0

    :cond_f
    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public i()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->agRealFailedReason:I

    return v0
.end method

.method public i(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->cacheType:Ljava/lang/String;

    return-void
.end method

.method public j()I
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->lock:[B

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->status:I

    monitor-exit v0

    return v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public k()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->failedReason:I

    return v0
.end method

.method public l()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->priority:I

    return v0
.end method

.method public m()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->progress:I

    return v0
.end method

.method public n()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->seqNum:J

    return-wide v0
.end method

.method public o()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->b()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public p()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->allowedMobileNetowrk:Z

    return v0
.end method

.method public q()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->pauseReason:I

    return v0
.end method

.method public r()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->canceled:Z

    return v0
.end method

.method public s()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->downloadFromSafeUrl:Z

    return v0
.end method

.method public t()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->redirectUrl:Ljava/lang/String;

    return-object v0
.end method

.method public u()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->redirectCount:I

    return v0
.end method

.method public v()Ljava/lang/String;
    .registers 2

    const-string v0, ""

    return-object v0
.end method

.method public w()Ljava/lang/String;
    .registers 2

    const-string v0, ""

    return-object v0
.end method

.method public x()Ljava/lang/String;
    .registers 2

    const-string v0, ""

    return-object v0
.end method

.method public y()Ljava/lang/String;
    .registers 2

    const-string v0, ""

    return-object v0
.end method

.method public z()Ljava/lang/String;
    .registers 2

    const-string v0, ""

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.DownloadTask.a (com.huawei.openalliance.ad.ppskit.download.DownloadTask$a)
.class public final enum Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;

.field public static final enum b:Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;

.field public static final enum c:Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;

.field public static final enum d:Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;

.field private static final synthetic e:[Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;

    const-string v1, "DOWN_LOAD_MODE_FROM_SELF"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;->a:Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;

    const-string v3, "DOWN_LOAD_MODE_FROM_AG"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;->b:Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;

    const-string v5, "DOWN_LOAD_MINI_FROM_AG"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;->c:Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;

    new-instance v5, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;

    const-string v7, "DOWN_LOAD_MODE_FROM_AG_SPECIFIED"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;->d:Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;->e:[Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;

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

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;
    .registers 2

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;

    return-object p0
.end method

.method public static values()[Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;->e:[Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;

    invoke-virtual {v0}, [Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.DownloadTask.b (com.huawei.openalliance.ad.ppskit.download.DownloadTask$b)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# static fields
.field public static final a:I = 0x0

.field public static final b:I = 0x1

.field public static final c:I = 0x2
