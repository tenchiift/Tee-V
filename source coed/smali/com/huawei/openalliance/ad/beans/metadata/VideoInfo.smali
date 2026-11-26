###### Class com.huawei.openalliance.ad.beans.metadata.VideoInfo (com.huawei.openalliance.ad.beans.metadata.VideoInfo)
.class public Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x4880a5e2cae50191L


# instance fields
.field private autoPlayAreaRatio:Ljava/lang/Integer;

.field private autoStopPlayAreaRatio:Ljava/lang/Integer;

.field private checkSha256Flag:I

.field private downloadNetwork:I

.field private originalDownloadUrl:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/annotations/a;
    .end annotation
.end field

.field private sha256:Ljava/lang/String;

.field private showSoundIcon:Ljava/lang/String;

.field private splashSwitchTime:F

.field private timeBeforeVideoAutoPlay:I

.field private videoAutoPlayOnWifi:Ljava/lang/String;

.field private videoAutoPlayWithSound:Ljava/lang/String;

.field private videoDownloadUrl:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/annotations/a;
    .end annotation
.end field

.field private videoDuration:I

.field private videoFileSize:I

.field private videoPlayMode:I

.field private videoRatio:Ljava/lang/Float;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "y"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->videoAutoPlayOnWifi:Ljava/lang/String;

    const-string v1, "n"

    iput-object v1, p0, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->videoAutoPlayWithSound:Ljava/lang/String;

    const/16 v1, 0xc8

    iput v1, p0, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->timeBeforeVideoAutoPlay:I

    const/4 v1, 0x1

    iput v1, p0, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->videoPlayMode:I

    const/4 v1, 0x0

    iput v1, p0, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->downloadNetwork:I

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->showSoundIcon:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public B()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->videoAutoPlayOnWifi:Ljava/lang/String;

    return-object v0
.end method

.method public C()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->videoAutoPlayWithSound:Ljava/lang/String;

    return-object v0
.end method

.method public Code()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->videoDownloadUrl:Ljava/lang/String;

    return-object v0
.end method

.method public Code(F)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->splashSwitchTime:F

    return-void
.end method

.method public D()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->videoPlayMode:I

    return v0
.end method

.method public F()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->sha256:Ljava/lang/String;

    return-object v0
.end method

.method public I()I
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->videoDuration:I

    return v0
.end method

.method public L()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->checkSha256Flag:I

    return v0
.end method

.method public S()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->timeBeforeVideoAutoPlay:I

    return v0
.end method

.method public V()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->originalDownloadUrl:Ljava/lang/String;

    return-object v0
.end method

.method public Z()I
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->videoFileSize:I

    return v0
.end method

.method public a()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->autoPlayAreaRatio:Ljava/lang/Integer;

    return-object v0
.end method

.method public b()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->autoStopPlayAreaRatio:Ljava/lang/Integer;

    return-object v0
.end method

.method public c()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->downloadNetwork:I

    return v0
.end method

.method public d()Ljava/lang/Float;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->videoRatio:Ljava/lang/Float;

    return-object v0
.end method

.method public e()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->showSoundIcon:Ljava/lang/String;

    return-object v0
.end method

.method public f()F
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->splashSwitchTime:F

    return v0
.end method
