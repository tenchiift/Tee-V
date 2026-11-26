###### Class com.huawei.openalliance.ad.download.DownloadTask (com.huawei.openalliance.ad.download.DownloadTask)
.class public Lcom/huawei/openalliance/ad/download/DownloadTask;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/openalliance/ad/download/DownloadTask$a;
    }
.end annotation


# instance fields
.field private allowedMobileNetowrk:Z

.field private downloadedSize:J

.field private fileTotalSize:J

.field private final lock:[B
    .annotation runtime Lcom/huawei/openalliance/ad/annotations/d;
    .end annotation
.end field

.field private pauseReason:I

.field private priority:I

.field private progress:I

.field private sha256:Ljava/lang/String;

.field private status:I
    .annotation runtime Lcom/huawei/openalliance/ad/annotations/d;
    .end annotation
.end field

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v1, v0, [B

    iput-object v1, p0, Lcom/huawei/openalliance/ad/download/DownloadTask;->lock:[B

    iput v0, p0, Lcom/huawei/openalliance/ad/download/DownloadTask;->status:I

    return-void
.end method


# virtual methods
.method public B()I
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/DownloadTask;->lock:[B

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lcom/huawei/openalliance/ad/download/DownloadTask;->status:I

    monitor-exit v0

    return v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public C()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/download/DownloadTask;->priority:I

    return v0
.end method

.method public Code()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/DownloadTask;->url:Ljava/lang/String;

    return-object v0
.end method

.method public Code(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/DownloadTask;->lock:[B

    monitor-enter v0

    :try_start_3
    iput p1, p0, Lcom/huawei/openalliance/ad/download/DownloadTask;->status:I

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p1
.end method

.method public Code(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/download/DownloadTask;->fileTotalSize:J

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/DownloadTask;->url:Ljava/lang/String;

    return-void
.end method

.method public Code(Z)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/download/DownloadTask;->allowedMobileNetowrk:Z

    return-void
.end method

.method public D()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/download/DownloadTask;->pauseReason:I

    return v0
.end method

.method public F()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/download/DownloadTask;->Code()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public I()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/download/DownloadTask;->fileTotalSize:J

    return-wide v0
.end method

.method public I(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/download/DownloadTask;->progress:I

    return-void
.end method

.method public S()I
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget v0, p0, Lcom/huawei/openalliance/ad/download/DownloadTask;->progress:I

    return v0
.end method

.method public V()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/DownloadTask;->sha256:Ljava/lang/String;

    return-object v0
.end method

.method public V(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/download/DownloadTask;->priority:I

    return-void
.end method

.method public V(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/download/DownloadTask;->downloadedSize:J

    return-void
.end method

.method public V(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/DownloadTask;->sha256:Ljava/lang/String;

    return-void
.end method

.method public Z()J
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/download/DownloadTask;->downloadedSize:J

    return-wide v0
.end method

.method public Z(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/download/DownloadTask;->pauseReason:I

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 4

    if-eqz p1, :cond_1b

    const/4 v0, 0x1

    if-ne p0, p1, :cond_6

    return v0

    :cond_6
    instance-of v1, p1, Lcom/huawei/openalliance/ad/download/DownloadTask;

    if-eqz v1, :cond_1b

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/download/DownloadTask;->F()Ljava/lang/String;

    move-result-object v1

    check-cast p1, Lcom/huawei/openalliance/ad/download/DownloadTask;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/download/DownloadTask;->F()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1b

    return v0

    :cond_1b
    const/4 p1, 0x0

    return p1
.end method

.method public hashCode()I
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/download/DownloadTask;->F()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/download/DownloadTask;->F()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0

    :cond_f
    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

###### Class com.huawei.openalliance.ad.download.DownloadTask.a (com.huawei.openalliance.ad.download.DownloadTask$a)
.class public interface abstract Lcom/huawei/openalliance/ad/download/DownloadTask$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# static fields
.field public static final Code:I = 0x0

.field public static final I:I = 0x2

.field public static final V:I = 0x1
