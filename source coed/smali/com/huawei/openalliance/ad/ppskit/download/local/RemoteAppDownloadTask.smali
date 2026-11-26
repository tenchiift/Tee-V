###### Class com.huawei.openalliance.ad.ppskit.download.local.RemoteAppDownloadTask (com.huawei.openalliance.ad.ppskit.download.local.RemoteAppDownloadTask)
.class public Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;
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
.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;-><init>()V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->contentId:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->h(Ljava/lang/String;)V

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->progress:I

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->e(I)V

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->status:I

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->c(I)V

    iget-wide v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->downloadedSize:J

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->b(J)V

    iget-wide v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->fileTotalSize:J

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->a(J)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->url:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->m(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->sha256:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->n(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->slotId:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->d(Ljava/lang/String;)V

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->pauseReason:I

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->f(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->templateId:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->k(Ljava/lang/String;)V

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->apiVer:I

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->b(I)V

    return-object v0
.end method

.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->slotId:Ljava/lang/String;

    return-object v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->status:I

    return-void
.end method

.method public a(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->fileTotalSize:J

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->slotId:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->contentId:Ljava/lang/String;

    return-object v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->progress:I

    return-void
.end method

.method public b(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->downloadedSize:J

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->contentId:Ljava/lang/String;

    return-void
.end method

.method public c()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->status:I

    return v0
.end method

.method public c(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->pauseReason:I

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->sha256:Ljava/lang/String;

    return-void
.end method

.method public d()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->progress:I

    return v0
.end method

.method public d(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->url:Ljava/lang/String;

    return-void
.end method

.method public e()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->fileTotalSize:J

    return-wide v0
.end method

.method public f()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->sha256:Ljava/lang/String;

    return-object v0
.end method

.method public g()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->url:Ljava/lang/String;

    return-object v0
.end method

.method public h()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->downloadedSize:J

    return-wide v0
.end method

.method public i()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->pauseReason:I

    return v0
.end method
