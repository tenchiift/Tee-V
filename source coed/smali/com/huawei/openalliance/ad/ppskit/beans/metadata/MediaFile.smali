###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.MediaFile (com.huawei.openalliance.ad.ppskit.beans.metadata.MediaFile)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x1d0351cL


# instance fields
.field private checkSha256Flag:I

.field private downloadNetwork:I

.field private fileSize:J

.field private height:I

.field private mime:Ljava/lang/String;

.field private playMode:I

.field private sha256:Ljava/lang/String;

.field private url:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/a;
    .end annotation
.end field

.field private width:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "video/mp4"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->mime:Ljava/lang/String;

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->checkSha256Flag:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->downloadNetwork:I

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->playMode:I

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->mime:Ljava/lang/String;

    return-object v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->width:I

    return-void
.end method

.method public a(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->fileSize:J

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->mime:Ljava/lang/String;

    return-void
.end method

.method public b()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->width:I

    return v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->height:I

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->url:Ljava/lang/String;

    return-void
.end method

.method public c()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->height:I

    return v0
.end method

.method public c(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->checkSha256Flag:I

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->sha256:Ljava/lang/String;

    return-void
.end method

.method public d()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->fileSize:J

    return-wide v0
.end method

.method public d(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->downloadNetwork:I

    return-void
.end method

.method public e()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->url:Ljava/lang/String;

    return-object v0
.end method

.method public e(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->playMode:I

    return-void
.end method

.method public f()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->sha256:Ljava/lang/String;

    return-object v0
.end method

.method public g()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->checkSha256Flag:I

    return v0
.end method

.method public h()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->downloadNetwork:I

    return v0
.end method

.method public i()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->playMode:I

    return v0
.end method

.method public j()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->mime:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_35

    const-string v0, "image/jpeg"

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->mime:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "image/jpg"

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->mime:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "image/png"

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->mime:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "image/gif"

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->mime:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_32

    goto :goto_33

    :cond_32
    return v1

    :cond_33
    :goto_33
    const/4 v0, 0x1

    return v0

    :cond_35
    return v1
.end method

.method public k()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->mime:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_11

    const-string v0, "video/mp4"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->mime:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0

    :cond_11
    const/4 v0, 0x0

    return v0
.end method

.method public l()I
    .registers 3

    const-string v0, "image/jpeg"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->mime:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2e

    const-string v0, "image/jpg"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->mime:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2e

    const-string v0, "image/png"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->mime:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    goto :goto_2e

    :cond_1f
    const-string v0, "image/gif"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->mime:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    const/4 v0, 0x4

    return v0

    :cond_2b
    const/16 v0, 0x64

    return v0

    :cond_2e
    :goto_2e
    const/4 v0, 0x2

    return v0
.end method
