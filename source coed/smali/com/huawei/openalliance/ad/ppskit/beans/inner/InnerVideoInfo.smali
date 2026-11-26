###### Class com.huawei.openalliance.ad.ppskit.beans.inner.InnerVideoInfo (com.huawei.openalliance.ad.ppskit.beans.inner.InnerVideoInfo)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x1d015dcL


# instance fields
.field private autoPlayAreaRatio:I

.field private autoPlayNetwork:I

.field private autoStopPlayAreaRatio:I

.field private backFromFullScreen:Z

.field private checkSha256:Z

.field private directReturnVideoAd:Z

.field private downloadNetwork:I

.field private needContinueAutoPlay:Z

.field private playProgress:I

.field private sha256:Ljava/lang/String;

.field private showSoundIcon:Z

.field private soundSwitch:Ljava/lang/String;

.field private timeBeforeVideoAutoPlay:I

.field private videoAutoPlay:Ljava/lang/String;

.field private videoAutoPlayWithSound:Ljava/lang/String;

.field private videoDownloadUrl:Ljava/lang/String;

.field private videoDuration:I

.field private videoFileSize:I

.field private videoPlayMode:I

.field private videoRatio:Ljava/lang/Float;


# direct methods
.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "y"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoAutoPlay:Ljava/lang/String;

    const-string v0, "n"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoAutoPlayWithSound:Ljava/lang/String;

    const/16 v1, 0xc8

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->timeBeforeVideoAutoPlay:I

    const/4 v1, 0x0

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->playProgress:I

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->soundSwitch:Ljava/lang/String;

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoPlayMode:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->needContinueAutoPlay:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->backFromFullScreen:Z

    const/16 v2, 0x64

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->autoPlayAreaRatio:I

    const/16 v2, 0x5a

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->autoStopPlayAreaRatio:I

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->downloadNetwork:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->showSoundIcon:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->directReturnVideoAd:Z

    return-void
.end method

.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "y"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoAutoPlay:Ljava/lang/String;

    const-string v1, "n"

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoAutoPlayWithSound:Ljava/lang/String;

    const/16 v2, 0xc8

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->timeBeforeVideoAutoPlay:I

    const/4 v2, 0x0

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->playProgress:I

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->soundSwitch:Ljava/lang/String;

    const/4 v3, 0x1

    iput v3, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoPlayMode:I

    iput-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->needContinueAutoPlay:Z

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->backFromFullScreen:Z

    const/16 v4, 0x64

    iput v4, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->autoPlayAreaRatio:I

    const/16 v4, 0x5a

    iput v4, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->autoStopPlayAreaRatio:I

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->downloadNetwork:I

    iput-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->showSoundIcon:Z

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->directReturnVideoAd:Z

    if-eqz p1, :cond_c7

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->a()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoDownloadUrl:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->c()I

    move-result v4

    iput v4, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoDuration:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->d()I

    move-result v4

    iput v4, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoFileSize:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->e()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    const-string v5, "a"

    if-nez v4, :cond_57

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->e()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_54

    goto :goto_57

    :cond_54
    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoAutoPlay:Ljava/lang/String;

    goto :goto_59

    :cond_57
    :goto_57
    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoAutoPlay:Ljava/lang/String;

    :goto_59
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->f()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoAutoPlayWithSound:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->g()I

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->timeBeforeVideoAutoPlay:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->h()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->sha256:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->i()I

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoPlayMode:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoAutoPlayWithSound:Ljava/lang/String;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->soundSwitch:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->j()I

    move-result v1

    if-nez v1, :cond_7d

    const/4 v1, 0x1

    goto :goto_7e

    :cond_7d
    const/4 v1, 0x0

    :goto_7e
    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->checkSha256:Z

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->k()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_90

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->k()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->autoPlayAreaRatio:I

    :cond_90
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->l()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_a0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->l()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->autoStopPlayAreaRatio:I

    :cond_a0
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->m()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->h(I)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->e()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_b4

    iput v3, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->autoPlayNetwork:I

    goto :goto_b6

    :cond_b4
    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->autoPlayNetwork:I

    :goto_b6
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->n()Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->a(Ljava/lang/Float;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->o()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->showSoundIcon:Z

    :cond_c7
    return-void
.end method


# virtual methods
.method public a()I
    .registers 2

    const/high16 v0, 0xc800000

    return v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoDuration:I

    return-void
.end method

.method public a(Ljava/lang/Float;)V
    .registers 4

    if-nez p1, :cond_6

    const/4 p1, 0x0

    :goto_3
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoRatio:Ljava/lang/Float;

    return-void

    :cond_6
    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_12

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoRatio:Ljava/lang/Float;

    return-void

    :cond_12
    const p1, 0x3fe38e39

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    goto :goto_3
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoDownloadUrl:Ljava/lang/String;

    return-void
.end method

.method public a(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->checkSha256:Z

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoDownloadUrl:Ljava/lang/String;

    return-object v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoFileSize:I

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoAutoPlay:Ljava/lang/String;

    return-void
.end method

.method public b(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->needContinueAutoPlay:Z

    return-void
.end method

.method public c()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoDuration:I

    return v0
.end method

.method public c(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->timeBeforeVideoAutoPlay:I

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoAutoPlayWithSound:Ljava/lang/String;

    return-void
.end method

.method public c(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->backFromFullScreen:Z

    return-void
.end method

.method public d()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoFileSize:I

    return v0
.end method

.method public d(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoPlayMode:I

    return-void
.end method

.method public d(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->sha256:Ljava/lang/String;

    return-void
.end method

.method public d(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->showSoundIcon:Z

    return-void
.end method

.method public e()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoAutoPlay:Ljava/lang/String;

    return-object v0
.end method

.method public e(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->playProgress:I

    return-void
.end method

.method public e(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->soundSwitch:Ljava/lang/String;

    return-void
.end method

.method public e(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->directReturnVideoAd:Z

    return-void
.end method

.method public f()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoAutoPlayWithSound:Ljava/lang/String;

    return-object v0
.end method

.method public f(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->autoPlayAreaRatio:I

    return-void
.end method

.method public g()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->timeBeforeVideoAutoPlay:I

    return v0
.end method

.method public g(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->autoStopPlayAreaRatio:I

    return-void
.end method

.method public h()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->sha256:Ljava/lang/String;

    return-object v0
.end method

.method public h(I)V
    .registers 3

    const/4 v0, 0x1

    if-ne p1, v0, :cond_6

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->downloadNetwork:I

    return-void

    :cond_6
    const/4 p1, 0x0

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->downloadNetwork:I

    return-void
.end method

.method public i()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoPlayMode:I

    return v0
.end method

.method public i(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->autoPlayNetwork:I

    return-void
.end method

.method public j()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->playProgress:I

    return v0
.end method

.method public k()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->soundSwitch:Ljava/lang/String;

    return-object v0
.end method

.method public l()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->checkSha256:Z

    return v0
.end method

.method public m()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->needContinueAutoPlay:Z

    return v0
.end method

.method public n()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->backFromFullScreen:Z

    return v0
.end method

.method public o()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->autoPlayAreaRatio:I

    return v0
.end method

.method public p()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->autoStopPlayAreaRatio:I

    return v0
.end method

.method public q()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->downloadNetwork:I

    return v0
.end method

.method public r()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->autoPlayNetwork:I

    return v0
.end method

.method public s()Ljava/lang/Float;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->videoRatio:Ljava/lang/Float;

    return-object v0
.end method

.method public t()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/InnerVideoInfo;->showSoundIcon:Z

    return v0
.end method
