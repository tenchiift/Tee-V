###### Class com.huawei.openalliance.ad.ppskit.download.local.base.LocalDownloadTask (com.huawei.openalliance.ad.ppskit.download.local.base.LocalDownloadTask)
.class public Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask$a;
    }
.end annotation


# instance fields
.field private allowedMobileNetowrk:Z

.field private downloadedSize:J

.field private fileTotalSize:J

.field private final lock:[B
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/f;
    .end annotation
.end field

.field private pauseReason:I

.field private priority:I

.field private progress:I

.field private sha256:Ljava/lang/String;

.field private status:I
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/f;
    .end annotation
.end field

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v1, v0, [B

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->lock:[B

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->status:I

    return-void
.end method


# virtual methods
.method public a(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->fileTotalSize:J

    return-void
.end method

.method public b(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->downloadedSize:J

    return-void
.end method

.method public c(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->lock:[B

    monitor-enter v0

    :try_start_3
    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->status:I

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p1
.end method

.method public d(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->priority:I

    return-void
.end method

.method public e(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->progress:I

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 4

    if-eqz p1, :cond_1b

    const/4 v0, 0x1

    if-ne p0, p1, :cond_6

    return v0

    :cond_6
    instance-of v1, p1, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;

    if-eqz v1, :cond_1b

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->g()Ljava/lang/String;

    move-result-object v1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->g()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1b

    return v0

    :cond_1b
    const/4 p1, 0x0

    return p1
.end method

.method public f(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->pauseReason:I

    return-void
.end method

.method public g()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->s()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDownloadedSize()J
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->downloadedSize:J

    return-wide v0
.end method

.method public getProgress()I
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->progress:I

    return v0
.end method

.method public getStatus()I
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->lock:[B

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->status:I

    monitor-exit v0

    return v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public hashCode()I
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->g()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->g()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0

    :cond_f
    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public m(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->url:Ljava/lang/String;

    return-void
.end method

.method public n(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->sha256:Ljava/lang/String;

    return-void
.end method

.method public s()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->url:Ljava/lang/String;

    return-object v0
.end method

.method public setAllowedMobileNetowrk(Z)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->allowedMobileNetowrk:Z

    return-void
.end method

.method public t()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->sha256:Ljava/lang/String;

    return-object v0
.end method

.method public u()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->fileTotalSize:J

    return-wide v0
.end method

.method public v()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->priority:I

    return v0
.end method

.method public w()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->allowedMobileNetowrk:Z

    return v0
.end method

.method public x()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->pauseReason:I

    return v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.local.base.LocalDownloadTask.a (com.huawei.openalliance.ad.ppskit.download.local.base.LocalDownloadTask$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask$a;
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
