###### Class com.huawei.openalliance.ad.ppskit.views.InterstitialVideoView (com.huawei.openalliance.ad.ppskit.views.InterstitialVideoView)
.class public Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;
.super Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/ni;
.implements Lcom/huawei/openalliance/ad/ppskit/nj;
.implements Lcom/huawei/openalliance/ad/ppskit/nk;
.implements Lcom/huawei/openalliance/ad/ppskit/nz;


# static fields
.field private static final a:Ljava/lang/String; = "InterstitialVideoView"


# instance fields
.field private b:Z

.field private c:Z

.field private d:Z

.field private e:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

.field private f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

.field private g:J

.field private h:J

.field private i:I

.field private j:Lcom/huawei/openalliance/ad/ppskit/sa;

.field private k:Lcom/huawei/openalliance/ad/ppskit/nl;

.field private l:Lcom/huawei/openalliance/ad/ppskit/qe;

.field private m:Lcom/huawei/openalliance/ad/ppskit/nv;

.field private n:Z

.field private o:Lcom/huawei/openalliance/ad/ppskit/nh;

.field private final p:Lcom/huawei/openalliance/ad/ppskit/nl;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->b:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->c:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->d:Z

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ps;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/ps;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->l:Lcom/huawei/openalliance/ad/ppskit/qe;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->n:Z

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->o:Lcom/huawei/openalliance/ad/ppskit/nh;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->p:Lcom/huawei/openalliance/ad/ppskit/nl;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->b:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->c:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->d:Z

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ps;

    invoke-direct {p2}, Lcom/huawei/openalliance/ad/ppskit/ps;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->l:Lcom/huawei/openalliance/ad/ppskit/qe;

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->n:Z

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->o:Lcom/huawei/openalliance/ad/ppskit/nh;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$2;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->p:Lcom/huawei/openalliance/ad/ppskit/nl;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->b:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->c:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->d:Z

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ps;

    invoke-direct {p2}, Lcom/huawei/openalliance/ad/ppskit/ps;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->l:Lcom/huawei/openalliance/ad/ppskit/qe;

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->n:Z

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->o:Lcom/huawei/openalliance/ad/ppskit/nh;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$2;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->p:Lcom/huawei/openalliance/ad/ppskit/nl;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)Lcom/huawei/openalliance/ad/ppskit/nv;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->m:Lcom/huawei/openalliance/ad/ppskit/nv;

    return-object p0
.end method

.method private a(IZ)V
    .registers 15

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "InterstitialVideoView"

    const-string v3, "onVideoStop, videoComplete: %s"

    invoke-static {v0, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->m:Lcom/huawei/openalliance/ad/ppskit/nv;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/nv;->c()V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->d:Z

    if-eqz v0, :cond_45

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->d:Z

    if-eqz p2, :cond_32

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->j:Lcom/huawei/openalliance/ad/ppskit/sa;

    iget-wide v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->g:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget-wide v8, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->h:J

    int-to-long v10, p1

    invoke-virtual/range {v3 .. v11}, Lcom/huawei/openalliance/ad/ppskit/sa;->a(JJJJ)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->l:Lcom/huawei/openalliance/ad/ppskit/qe;

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/qz;->i()V

    return-void

    :cond_32
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->j:Lcom/huawei/openalliance/ad/ppskit/sa;

    iget-wide v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->g:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->h:J

    int-to-long v7, p1

    invoke-virtual/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/sa;->b(JJJJ)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->l:Lcom/huawei/openalliance/ad/ppskit/qe;

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/qz;->m()V

    :cond_45
    return-void
.end method

.method private a(Landroid/content/Context;)V
    .registers 4

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d00a4

    invoke-virtual {v0, v1, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sa;

    invoke-direct {v0, p1, p0}, Lcom/huawei/openalliance/ad/ppskit/sa;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->j:Lcom/huawei/openalliance/ad/ppskit/sa;

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/nv;

    const-string v0, "InterstitialVideoView"

    invoke-direct {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/nv;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->m:Lcom/huawei/openalliance/ad/ppskit/nv;

    const p1, 0x7f0a09d0

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/nj;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setScreenOnWhilePlaying(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setAudioFocusType(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setAutoScaleResizeLayoutOnVideoSizeChange(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setMuteOnlyOnLostAudioFocus(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/nk;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/ni;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->o:Lcom/huawei/openalliance/ad/ppskit/nh;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/nh;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    const-string v0, "insre"

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setCacheType(Ljava/lang/String;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    :cond_3
    const-string v0, "InterstitialVideoView"

    const-string v1, "checkVideoHash"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->b:Z

    return p1
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)Lcom/huawei/openalliance/ad/ppskit/qe;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->l:Lcom/huawei/openalliance/ad/ppskit/qe;

    return-object p0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->c:Z

    return p1
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)Lcom/huawei/openalliance/ad/ppskit/nl;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/nl;

    return-object p0
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)Lcom/huawei/openalliance/ad/ppskit/views/VideoView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    return-object p0
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->c:Z

    return p0
.end method

.method private getMediaDuration()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->i:I

    if-gtz v0, :cond_18

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->F()Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    move-result-object v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->F()Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDuration()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->i:I

    :cond_18
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->i:I

    return v0
.end method

.method private i()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    if-nez v0, :cond_5

    goto :goto_61

    :cond_5
    const-string v0, "loadVideoInfo"

    const-string v1, "InterstitialVideoView"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->F()Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    move-result-object v0

    if-eqz v0, :cond_61

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "insre"

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDownloadUrl()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/ip;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->c(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_40

    const-string v3, "change path to local"

    invoke-static {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->a(Ljava/lang/String;)V

    :cond_40
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->b:Z

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoRatio()Ljava/lang/Float;

    move-result-object v1

    if-eqz v1, :cond_55

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->n:Z

    if-eqz v2, :cond_55

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;->setRatio(Ljava/lang/Float;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;->setRatio(Ljava/lang/Float;)V

    :cond_55
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDuration()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setDefaultDuration(I)V

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;)V

    :cond_61
    :goto_61
    return-void
.end method

.method private j()Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    const/4 v1, 0x0

    if-eqz v0, :cond_58

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->F()Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    move-result-object v0

    if-nez v0, :cond_c

    goto :goto_58

    :cond_c
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->e(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_17

    return v1

    :cond_17
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->a(Landroid/content/Context;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_23

    return v2

    :cond_23
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v3, "insre"

    invoke-static {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v0

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->F()Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDownloadUrl()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->i(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_57

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->F()Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    move-result-object v4

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDownloadUrl()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ip;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_56

    goto :goto_57

    :cond_56
    return v1

    :cond_57
    :goto_57
    return v2

    :cond_58
    :goto_58
    return v1
.end method


# virtual methods
.method public a()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->c()V

    return-void
.end method

.method public a(I)V
    .registers 5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "InterstitialVideoView"

    const-string v2, "onDurationReady %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-lez p1, :cond_15

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->i:I

    :cond_15
    return-void
.end method

.method public a(II)V
    .registers 3

    iget-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->d:Z

    if-eqz p2, :cond_a

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->l:Lcom/huawei/openalliance/ad/ppskit/qe;

    int-to-float p1, p1

    invoke-interface {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/qz;->a(F)V

    :cond_a
    return-void
.end method

.method public a(J)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->j:Lcom/huawei/openalliance/ad/ppskit/sa;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/nx;->a(J)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/b;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setPreferStartPlayTime(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->j:Lcom/huawei/openalliance/ad/ppskit/sa;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/sa;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->i()V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 11

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_17

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "InterstitialVideoView"

    const-string v2, "onMediaStart: %s"

    invoke-static {p1, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_17
    int-to-long v1, p2

    iput-wide v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->h:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->g:J

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->l:Lcom/huawei/openalliance/ad/ppskit/qe;

    if-lez p2, :cond_2d

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/qz;->n()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->j:Lcom/huawei/openalliance/ad/ppskit/sa;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sa;->c()V

    goto :goto_6e

    :cond_2d
    if-eqz p1, :cond_52

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->F()Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    move-result-object p1

    if-eqz p1, :cond_52

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->F()Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getSoundSwitch()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->l:Lcom/huawei/openalliance/ad/ppskit/qe;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->getMediaDuration()I

    move-result v1

    int-to-float v1, v1

    const-string v2, "y"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/2addr p1, v0

    invoke-interface {p2, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/qz;->a(FZ)V

    :cond_52
    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->d:Z

    if-nez p1, :cond_6e

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->j:Lcom/huawei/openalliance/ad/ppskit/sa;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sa;->b()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->j:Lcom/huawei/openalliance/ad/ppskit/sa;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->m:Lcom/huawei/openalliance/ad/ppskit/nv;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/nv;->e()J

    move-result-wide v2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->m:Lcom/huawei/openalliance/ad/ppskit/nv;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/nv;->d()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->g:J

    invoke-virtual/range {v1 .. v7}, Lcom/huawei/openalliance/ad/ppskit/sa;->a(JJJ)V

    :cond_6e
    :goto_6e
    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->d:Z

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/mh;III)V
    .registers 5

    const/4 p1, 0x0

    invoke-direct {p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->a(IZ)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/nj;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/nj;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/nk;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/nk;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/nl;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/nl;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->p:Lcom/huawei/openalliance/ad/ppskit/nl;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/nl;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/nn;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/nn;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/qe;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->l:Lcom/huawei/openalliance/ad/ppskit/qe;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->j()Z

    move-result p1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/rc;->d:Lcom/huawei/openalliance/ad/ppskit/rc;

    const/4 v1, 0x0

    invoke-static {v1, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/rd;->a(FZLcom/huawei/openalliance/ad/ppskit/rc;)Lcom/huawei/openalliance/ad/ppskit/rd;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->l:Lcom/huawei/openalliance/ad/ppskit/qe;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/qz;->a(Lcom/huawei/openalliance/ad/ppskit/rd;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/views/VideoView$f;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/VideoView$f;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->j:Lcom/huawei/openalliance/ad/ppskit/sa;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/sa;->a(Ljava/lang/String;)V

    return-void
.end method

.method public a(Z)V
    .registers 8

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "InterstitialVideoView"

    if-eqz v0, :cond_26

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->b:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d()Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v0, v5, v1

    aput-object v4, v5, v2

    const-string v0, "mIsVideoReady:%s, isPlaying:%s"

    invoke-static {v3, v0, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_26
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->b:Z

    if-eqz v0, :cond_4b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d()Z

    move-result v0

    if-eqz v0, :cond_33

    goto :goto_4b

    :cond_33
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v1

    const-string v0, "doRealPlay, auto: %s"

    invoke-static {v3, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->m:Lcom/huawei/openalliance/ad/ppskit/nv;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/nv;->a()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Z)V

    return-void

    :cond_4b
    :goto_4b
    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->c:Z

    return-void
.end method

.method public b(I)V
    .registers 2

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 3

    const/4 p1, 0x0

    invoke-direct {p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->a(IZ)V

    return-void
.end method

.method public b()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d()Z

    move-result v0

    return v0
.end method

.method public c()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->q()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setNeedPauseOnSurfaceDestory(Z)V

    return-void
.end method

.method public c(I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(I)V

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->a(IZ)V

    return-void
.end method

.method public c(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 3

    const/4 p1, 0x0

    invoke-direct {p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->a(IZ)V

    return-void
.end method

.method public d()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->p()V

    return-void
.end method

.method public d(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 3

    const/4 p1, 0x1

    invoke-direct {p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->a(IZ)V

    return-void
.end method

.method public e()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->l()V

    return-void
.end method

.method public f()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->b()V

    return-void
.end method

.method public g()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->e()V

    return-void
.end method

.method public h()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->f()V

    return-void
.end method

.method public setAutoScaleResizeLayoutOnVideoSizeChange(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setAutoScaleResizeLayoutOnVideoSizeChange(Z)V

    :cond_7
    return-void
.end method

.method public setUnUseDefault(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->n:Z

    return-void
.end method

.method public setVideoBackgroundColor(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_7
    return-void
.end method

.method public setVideoScaleMode(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setVideoScaleMode(I)V

    :cond_7
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.InterstitialVideoView.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.InterstitialVideoView$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/nh;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "InterstitialVideoView"

    const-string v1, "onBufferingStart"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)Lcom/huawei/openalliance/ad/ppskit/nv;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/nv;->b()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->b(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)Lcom/huawei/openalliance/ad/ppskit/qe;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/qz;->j()V

    return-void
.end method

.method public a(I)V
    .registers 2

    return-void
.end method

.method public b()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->b(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)Lcom/huawei/openalliance/ad/ppskit/qe;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/qz;->k()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.InterstitialVideoView.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.views.InterstitialVideoView$2)
.class Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/nl;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->c(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)Lcom/huawei/openalliance/ad/ppskit/nl;

    move-result-object v0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->c(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)Lcom/huawei/openalliance/ad/ppskit/nl;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/nl;->a()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->b(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)Lcom/huawei/openalliance/ad/ppskit/qe;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/qz;->b(F)V

    :cond_1b
    return-void
.end method

.method public b()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->c(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)Lcom/huawei/openalliance/ad/ppskit/nl;

    move-result-object v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->c(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)Lcom/huawei/openalliance/ad/ppskit/nl;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/nl;->b()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->b(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)Lcom/huawei/openalliance/ad/ppskit/qe;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/qz;->b(F)V

    :cond_1c
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.InterstitialVideoView.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.views.InterstitialVideoView$3)
.class Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3;->b:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDownloadUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->i(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3;->b:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1b

    goto :goto_1c

    :cond_1b
    return-void

    :cond_1c
    :goto_1c
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.InterstitialVideoView.AnonymousClass3.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.InterstitialVideoView$3$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3;->b:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->d(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDownloadUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setVideoFileUrl(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3;->b:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3;->b:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->e(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)Z

    move-result v0

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3;->b:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->b(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3;->b:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->a(Z)V

    :cond_34
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView$3;->b:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->d(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->i()V

    return-void
.end method
