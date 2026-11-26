###### Class com.huawei.openalliance.ad.ppskit.download.app.RemoteAppDownloadTask (com.huawei.openalliance.ad.ppskit.download.app.RemoteAppDownloadTask)
.class public Lcom/huawei/openalliance/ad/ppskit/download/app/RemoteAppDownloadTask;
.super Ljava/lang/Object;


# instance fields
.field private apiVer:I

.field private contentId:Ljava/lang/String;

.field private downloadedSize:J

.field private fileTotalSize:J

.field private pauseReason:I

.field private progress:I

.field private sha256:Ljava/lang/String;

.field private slotId:Ljava/lang/String;

.field private status:I

.field private templateId:Ljava/lang/String;

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/RemoteAppDownloadTask;->slotId:Ljava/lang/String;

    return-object v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/RemoteAppDownloadTask;->status:I

    return-void
.end method

.method public a(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/RemoteAppDownloadTask;->fileTotalSize:J

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/RemoteAppDownloadTask;->slotId:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/RemoteAppDownloadTask;->contentId:Ljava/lang/String;

    return-object v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/RemoteAppDownloadTask;->progress:I

    return-void
.end method

.method public b(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/RemoteAppDownloadTask;->downloadedSize:J

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/RemoteAppDownloadTask;->contentId:Ljava/lang/String;

    return-void
.end method

.method public c()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/RemoteAppDownloadTask;->status:I

    return v0
.end method

.method public c(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/RemoteAppDownloadTask;->pauseReason:I

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/RemoteAppDownloadTask;->sha256:Ljava/lang/String;

    return-void
.end method

.method public d()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/RemoteAppDownloadTask;->progress:I

    return v0
.end method

.method public d(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/RemoteAppDownloadTask;->apiVer:I

    return-void
.end method

.method public d(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/RemoteAppDownloadTask;->url:Ljava/lang/String;

    return-void
.end method

.method public e()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/RemoteAppDownloadTask;->fileTotalSize:J

    return-wide v0
.end method

.method public e(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/RemoteAppDownloadTask;->templateId:Ljava/lang/String;

    return-void
.end method

.method public f()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/RemoteAppDownloadTask;->sha256:Ljava/lang/String;

    return-object v0
.end method

.method public g()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/RemoteAppDownloadTask;->url:Ljava/lang/String;

    return-object v0
.end method

.method public h()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/RemoteAppDownloadTask;->downloadedSize:J

    return-wide v0
.end method

.method public i()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/RemoteAppDownloadTask;->pauseReason:I

    return v0
.end method

.method public j()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/RemoteAppDownloadTask;->templateId:Ljava/lang/String;

    return-object v0
.end method

.method public k()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/RemoteAppDownloadTask;->apiVer:I

    return v0
.end method
