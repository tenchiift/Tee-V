###### Class com.huawei.openalliance.ad.ppskit.sourcefetch.SourceParam (com.huawei.openalliance.ad.ppskit.sourcefetch.SourceParam)
.class public Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;
.super Ljava/lang/Object;


# instance fields
.field private adRequestStartTime:Ljava/lang/Long;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/f;
    .end annotation
.end field

.field private cacheType:Ljava/lang/String;

.field private checkDigest:Z

.field private cleanDisk:Z

.field private connectTimeout:I

.field private contentRecord:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/f;
    .end annotation
.end field

.field private downloadSource:Ljava/lang/Integer;

.field private dstFilePath:Ljava/lang/String;

.field private httpConnection:Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/f;
    .end annotation
.end field

.field private isExtByUrl:Z

.field private limit:J

.field private loadFailReason:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/f;
    .end annotation
.end field

.field private onlyDownFromNet:Z

.field private readTimeOut:I

.field private resDownloadEndTime:Ljava/lang/Long;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/f;
    .end annotation
.end field

.field private resType:Ljava/lang/String;

.field private sha256:Ljava/lang/String;

.field private sptImgFormat:I

.field private subDir:Ljava/lang/String;

.field private totalDownloadSize:J
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/f;
    .end annotation
.end field

.field private url:Ljava/lang/String;

.field private useCacheDir:Z

.field private useDiskCache:Z


# direct methods
.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide v0, 0xc80000000L

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->limit:J

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->sptImgFormat:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->checkDigest:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->useDiskCache:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->cleanDisk:Z

    const-string v2, "normal"

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->cacheType:Ljava/lang/String;

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->isExtByUrl:Z

    const/16 v2, 0x2710

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->connectTimeout:I

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->readTimeOut:I

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->onlyDownFromNet:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->useCacheDir:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->sptImgFormat:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->checkDigest:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->useDiskCache:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->cleanDisk:Z

    const-string v2, "normal"

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->cacheType:Ljava/lang/String;

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->isExtByUrl:Z

    const/16 v2, 0x2710

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->connectTimeout:I

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->readTimeOut:I

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->onlyDownFromNet:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->useCacheDir:Z

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->url:Ljava/lang/String;

    int-to-long p1, p2

    const-wide/16 v0, 0x400

    mul-long p1, p1, v0

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->limit:J

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->sha256:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a(I)V
    .registers 6

    int-to-long v0, p1

    const-wide/16 v2, 0x400

    mul-long v0, v0, v2

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->limit:J

    return-void
.end method

.method public a(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->limit:J

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->httpConnection:Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->contentRecord:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-void
.end method

.method public a(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->downloadSource:Ljava/lang/Integer;

    return-void
.end method

.method public a(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->adRequestStartTime:Ljava/lang/Long;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->subDir:Ljava/lang/String;

    return-void
.end method

.method public a(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->cleanDisk:Z

    return-void
.end method

.method public a()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->cleanDisk:Z

    return v0
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->subDir:Ljava/lang/String;

    return-object v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->connectTimeout:I

    return-void
.end method

.method public b(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->totalDownloadSize:J

    return-void
.end method

.method public b(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->resDownloadEndTime:Ljava/lang/Long;

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->sha256:Ljava/lang/String;

    return-void
.end method

.method public b(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->checkDigest:Z

    return-void
.end method

.method public c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->sha256:Ljava/lang/String;

    return-object v0
.end method

.method public c(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->readTimeOut:I

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->url:Ljava/lang/String;

    return-void
.end method

.method public c(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->useDiskCache:Z

    return-void
.end method

.method public d()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->limit:J

    return-wide v0
.end method

.method public d(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->sptImgFormat:I

    return-void
.end method

.method public d(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->resType:Ljava/lang/String;

    return-void
.end method

.method public d(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->isExtByUrl:Z

    return-void
.end method

.method public e()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->url:Ljava/lang/String;

    return-object v0
.end method

.method public e(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->cacheType:Ljava/lang/String;

    return-void
.end method

.method public e(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->onlyDownFromNet:Z

    return-void
.end method

.method public f(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->loadFailReason:Ljava/lang/String;

    return-void
.end method

.method public f(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->useCacheDir:Z

    return-void
.end method

.method public f()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->checkDigest:Z

    return v0
.end method

.method public g()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->adRequestStartTime:Ljava/lang/Long;

    return-object v0
.end method

.method public g(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->dstFilePath:Ljava/lang/String;

    return-void
.end method

.method public h()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->contentRecord:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-object v0
.end method

.method public i()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->useDiskCache:Z

    return v0
.end method

.method public j()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->resType:Ljava/lang/String;

    return-object v0
.end method

.method public k()Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->httpConnection:Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;

    return-object v0
.end method

.method public l()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->totalDownloadSize:J

    return-wide v0
.end method

.method public m()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->resDownloadEndTime:Ljava/lang/Long;

    return-object v0
.end method

.method public n()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->cacheType:Ljava/lang/String;

    return-object v0
.end method

.method public o()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->isExtByUrl:Z

    return v0
.end method

.method public p()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->connectTimeout:I

    return v0
.end method

.method public q()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->readTimeOut:I

    return v0
.end method

.method public r()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->loadFailReason:Ljava/lang/String;

    return-object v0
.end method

.method public s()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->sptImgFormat:I

    return v0
.end method

.method public t()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->onlyDownFromNet:Z

    return v0
.end method

.method public u()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->downloadSource:Ljava/lang/Integer;

    return-object v0
.end method

.method public v()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->dstFilePath:Ljava/lang/String;

    return-object v0
.end method

.method public w()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->useCacheDir:Z

    return v0
.end method
