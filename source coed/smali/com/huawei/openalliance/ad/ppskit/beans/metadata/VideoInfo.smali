###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.VideoInfo (com.huawei.openalliance.ad.ppskit.beans.metadata.VideoInfo)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;
.super Ljava/lang/Object;


# instance fields
.field private autoPlayAreaRatio:Ljava/lang/Integer;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/h;
        e = {
            0x1,
            0x64
        }
        f = 0x64
    .end annotation
.end field

.field private autoStopPlayAreaRatio:Ljava/lang/Integer;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/h;
        e = {
            0x0,
            0x63
        }
        f = 0x5a
    .end annotation
.end field

.field private checkSha256Flag:I

.field private downloadNetwork:I
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/h;
        b = Lcom/huawei/openalliance/ad/ppskit/constant/NetworkTypeForControl;
        c = 0x0
    .end annotation
.end field

.field private originalDownloadUrl:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/a;
    .end annotation
.end field

.field private sha256:Ljava/lang/String;

.field private showSoundIcon:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/h;
        b = Lcom/huawei/openalliance/ad/ppskit/constant/ShowFlag;
        d = "y"
    .end annotation
.end field

.field private splashSwitchTime:F

.field private timeBeforeVideoAutoPlay:I

.field private videoAutoPlayOnWifi:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/h;
        b = Lcom/huawei/openalliance/ad/ppskit/constant/VideoPlayFlag;
        d = "y"
    .end annotation
.end field

.field private videoAutoPlayWithSound:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/h;
        b = Lcom/huawei/openalliance/ad/ppskit/constant/VideoSoundFlag;
        d = "n"
    .end annotation
.end field

.field private videoDownloadUrl:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/a;
    .end annotation
.end field

.field private videoDuration:I

.field private videoFileSize:I

.field private videoPlayMode:I
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/h;
        b = Lcom/huawei/openalliance/ad/ppskit/constant/VideoShowMode;
        c = 0x1
    .end annotation
.end field

.field private videoRatio:Ljava/lang/Float;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "y"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->videoAutoPlayOnWifi:Ljava/lang/String;

    const-string v1, "n"

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->videoAutoPlayWithSound:Ljava/lang/String;

    const/16 v1, 0xc8

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->timeBeforeVideoAutoPlay:I

    const/4 v1, 0x1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->videoPlayMode:I

    const/4 v1, 0x0

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->downloadNetwork:I

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->showSoundIcon:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->videoDownloadUrl:Ljava/lang/String;

    return-object v0
.end method

.method public a(F)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->splashSwitchTime:F

    return-void
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->videoDuration:I

    return-void
.end method

.method public a(Ljava/lang/Float;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->videoRatio:Ljava/lang/Float;

    return-void
.end method

.method public a(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->autoPlayAreaRatio:Ljava/lang/Integer;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->videoDownloadUrl:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->originalDownloadUrl:Ljava/lang/String;

    return-object v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->videoFileSize:I

    return-void
.end method

.method public b(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->autoStopPlayAreaRatio:Ljava/lang/Integer;

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->originalDownloadUrl:Ljava/lang/String;

    return-void
.end method

.method public c()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->videoDuration:I

    return v0
.end method

.method public c(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->timeBeforeVideoAutoPlay:I

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->videoAutoPlayOnWifi:Ljava/lang/String;

    return-void
.end method

.method public d()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->videoFileSize:I

    return v0
.end method

.method public d(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->videoPlayMode:I

    return-void
.end method

.method public d(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->videoAutoPlayWithSound:Ljava/lang/String;

    return-void
.end method

.method public e()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->videoAutoPlayOnWifi:Ljava/lang/String;

    return-object v0
.end method

.method public e(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->checkSha256Flag:I

    return-void
.end method

.method public e(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->sha256:Ljava/lang/String;

    return-void
.end method

.method public f()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->videoAutoPlayWithSound:Ljava/lang/String;

    return-object v0
.end method

.method public f(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->downloadNetwork:I

    return-void
.end method

.method public f(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->showSoundIcon:Ljava/lang/String;

    return-void
.end method

.method public g()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->timeBeforeVideoAutoPlay:I

    return v0
.end method

.method public h()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->sha256:Ljava/lang/String;

    return-object v0
.end method

.method public i()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->videoPlayMode:I

    return v0
.end method

.method public j()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->checkSha256Flag:I

    return v0
.end method

.method public k()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->autoPlayAreaRatio:Ljava/lang/Integer;

    return-object v0
.end method

.method public l()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->autoStopPlayAreaRatio:Ljava/lang/Integer;

    return-object v0
.end method

.method public m()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->downloadNetwork:I

    return v0
.end method

.method public n()Ljava/lang/Float;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->videoRatio:Ljava/lang/Float;

    return-object v0
.end method

.method public o()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->showSoundIcon:Ljava/lang/String;

    return-object v0
.end method

.method public p()F
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->splashSwitchTime:F

    return v0
.end method
