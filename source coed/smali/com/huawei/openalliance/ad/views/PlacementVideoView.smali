###### Class com.huawei.openalliance.ad.views.PlacementVideoView (com.huawei.openalliance.ad.views.PlacementVideoView)
.class public Lcom/huawei/openalliance/ad/views/PlacementVideoView;
.super Lcom/huawei/openalliance/ad/views/PlacementMediaView;

# interfaces
.implements Lcom/huawei/hms/ads/gk;
.implements Lcom/huawei/hms/ads/kh;


# instance fields
.field private D:Lcom/huawei/hms/ads/iz;

.field private L:Lcom/huawei/openalliance/ad/views/VideoView;

.field private a:Z

.field private b:Lcom/huawei/openalliance/ad/inter/data/q;

.field private c:Z

.field private d:Z

.field private e:J

.field private f:J

.field private g:Z

.field private h:Z

.field private i:I

.field private j:Lcom/huawei/hms/ads/fw;

.field private k:Lcom/huawei/hms/ads/ha;

.field private l:Lcom/huawei/hms/ads/fg;

.field private m:Lcom/huawei/hms/ads/fk;

.field private n:Lcom/huawei/hms/ads/fl;

.field private o:Lcom/huawei/hms/ads/fh;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->d:Z

    new-instance v0, Lcom/huawei/hms/ads/go;

    invoke-direct {v0}, Lcom/huawei/hms/ads/go;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->k:Lcom/huawei/hms/ads/ha;

    new-instance v0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView$1;-><init>(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->l:Lcom/huawei/hms/ads/fg;

    new-instance v0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView$2;-><init>(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->m:Lcom/huawei/hms/ads/fk;

    new-instance v0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$3;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView$3;-><init>(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->n:Lcom/huawei/hms/ads/fl;

    new-instance v0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$4;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView$4;-><init>(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->o:Lcom/huawei/hms/ads/fh;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->d:Z

    new-instance p2, Lcom/huawei/hms/ads/go;

    invoke-direct {p2}, Lcom/huawei/hms/ads/go;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->k:Lcom/huawei/hms/ads/ha;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PlacementVideoView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView$1;-><init>(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->l:Lcom/huawei/hms/ads/fg;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PlacementVideoView$2;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView$2;-><init>(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->m:Lcom/huawei/hms/ads/fk;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PlacementVideoView$3;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView$3;-><init>(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->n:Lcom/huawei/hms/ads/fl;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PlacementVideoView$4;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView$4;-><init>(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->o:Lcom/huawei/hms/ads/fh;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->d:Z

    new-instance p2, Lcom/huawei/hms/ads/go;

    invoke-direct {p2}, Lcom/huawei/hms/ads/go;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->k:Lcom/huawei/hms/ads/ha;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PlacementVideoView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView$1;-><init>(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->l:Lcom/huawei/hms/ads/fg;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PlacementVideoView$2;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView$2;-><init>(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->m:Lcom/huawei/hms/ads/fk;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PlacementVideoView$3;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView$3;-><init>(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->n:Lcom/huawei/hms/ads/fl;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PlacementVideoView$4;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView$4;-><init>(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->o:Lcom/huawei/hms/ads/fh;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->e:J

    return-wide v0
.end method

.method public static synthetic C(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)Lcom/huawei/openalliance/ad/inter/data/q;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->b:Lcom/huawei/openalliance/ad/inter/data/q;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PlacementVideoView;J)J
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->f:J

    return-wide p1
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)Ljava/lang/String;
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->getTAG()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private Code(IZ)V
    .registers 26

    move-object/from16 v0, p0

    move/from16 v1, p1

    invoke-static/range {p2 .. p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    const-string v2, "PlacementVideoView"

    const-string v5, "onVideoEnd, videoComplete: %s"

    invoke-static {v2, v5, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v2, v0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->j:Lcom/huawei/hms/ads/fw;

    invoke-virtual {v2}, Lcom/huawei/hms/ads/fw;->I()V

    iget-boolean v2, v0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->g:Z

    if-eqz v2, :cond_47

    iput-boolean v4, v0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->g:Z

    invoke-virtual/range {p0 .. p1}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->setPreferStartPlayTime(I)V

    if-eqz p2, :cond_34

    iget-object v5, v0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->D:Lcom/huawei/hms/ads/iz;

    iget-wide v6, v0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->e:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    iget-wide v10, v0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->f:J

    int-to-long v12, v1

    invoke-interface/range {v5 .. v13}, Lcom/huawei/hms/ads/jc;->Code(JJJJ)V

    return-void

    :cond_34
    iget-object v14, v0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->D:Lcom/huawei/hms/ads/iz;

    iget-wide v2, v0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->e:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v17

    iget-wide v4, v0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->f:J

    int-to-long v6, v1

    move-wide v15, v2

    move-wide/from16 v19, v4

    move-wide/from16 v21, v6

    invoke-interface/range {v14 .. v22}, Lcom/huawei/hms/ads/jc;->V(JJJJ)V

    :cond_47
    return-void
.end method

.method private Code(Landroid/content/Context;)V
    .registers 4

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/huawei/hms/ads/placement/R$layout;->hiad_placement_pure_video_view:I

    invoke-virtual {v0, v1, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    new-instance v0, Lcom/huawei/hms/ads/im;

    invoke-direct {v0, p1, p0}, Lcom/huawei/hms/ads/im;-><init>(Landroid/content/Context;Lcom/huawei/hms/ads/kh;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->D:Lcom/huawei/hms/ads/iz;

    new-instance p1, Lcom/huawei/hms/ads/fw;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->getTAG()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/huawei/hms/ads/fw;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->j:Lcom/huawei/hms/ads/fw;

    sget p1, Lcom/huawei/hms/ads/placement/R$id;->hiad_id_video_view:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/views/VideoView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setScreenOnWhilePlaying(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setAutoScaleResizeLayoutOnVideoSizeChange(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->m:Lcom/huawei/hms/ads/fk;

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/hms/ads/fk;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->l:Lcom/huawei/hms/ads/fg;

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/hms/ads/fg;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->o:Lcom/huawei/hms/ads/fh;

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/hms/ads/fh;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->n:Lcom/huawei/hms/ads/fl;

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/hms/ads/fl;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setMuteOnlyOnLostAudioFocus(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setRemediate(Z)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PlacementVideoView;IZ)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->Code(IZ)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PlacementVideoView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->g:Z

    return p1
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)Lcom/huawei/hms/ads/ha;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->k:Lcom/huawei/hms/ads/ha;

    return-object p0
.end method

.method private L()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code:Lcom/huawei/openalliance/ad/inter/data/o;

    if-nez v0, :cond_5

    goto :goto_45

    :cond_5
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->getTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "loadVideoInfo"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/o;->S()Lcom/huawei/openalliance/ad/inter/data/q;

    move-result-object v0

    if-eqz v0, :cond_45

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/q;->V()Z

    move-result v1

    if-eqz v1, :cond_45

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->b:Lcom/huawei/openalliance/ad/inter/data/q;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/q;->f()Ljava/lang/Float;

    move-result-object v0

    if-eqz v0, :cond_2c

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->setRatio(Ljava/lang/Float;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->setRatio(Ljava/lang/Float;)V

    :cond_2c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->b:Lcom/huawei/openalliance/ad/inter/data/q;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/q;->d()J

    move-result-wide v1

    long-to-int v2, v1

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setDefaultDuration(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->D:Lcom/huawei/hms/ads/iz;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->b:Lcom/huawei/openalliance/ad/inter/data/q;

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/iz;->Code(Lcom/huawei/openalliance/ad/inter/data/q;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->c:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->d:Z

    :cond_45
    :goto_45
    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/PlacementVideoView;J)J
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->e:J

    return-wide p1
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)Lcom/huawei/hms/ads/fw;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->j:Lcom/huawei/hms/ads/fw;

    return-object p0
.end method

.method private V(ZZ)V
    .registers 6

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->getTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "doRealPlay, auto:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", isMute:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->j:Lcom/huawei/hms/ads/fw;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fw;->Code()V

    if-eqz p2, :cond_2a

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->b()V

    goto :goto_2f

    :cond_2a
    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->c()V

    :goto_2f
    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getCurrentState()Lcom/huawei/openalliance/ad/media/c;

    move-result-object p2

    sget-object v0, Lcom/huawei/openalliance/ad/media/e;->D:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result p2

    if-eqz p2, :cond_54

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    if-lt p2, v0, :cond_4c

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->i:I

    const/4 v1, 0x1

    invoke-virtual {p2, v0, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->I(II)V

    goto :goto_5b

    :cond_4c
    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->i:I

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(I)V

    goto :goto_5b

    :cond_54
    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->i:I

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setPreferStartPlayTime(I)V

    :goto_5b
    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Z)V

    return-void
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)Lcom/huawei/hms/ads/iz;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->D:Lcom/huawei/hms/ads/iz;

    return-object p0
.end method

.method private a()V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->getTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "resetVideoView"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->setPreferStartPlayTime(I)V

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->a:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->c:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->d:Z

    return-void
.end method

.method private getTAG()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PlacementVideoView_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public B()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->h:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->c()V

    return-void
.end method

.method public C()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->L()V

    return-void
.end method

.method public Code()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/VideoView;->B()V

    return-void
.end method

.method public Code(I)V
    .registers 3

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->Code(IZ)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/VideoView;->B()V

    return-void
.end method

.method public Code(J)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->D:Lcom/huawei/hms/ads/iz;

    invoke-interface {v0, p1, p2}, Lcom/huawei/hms/ads/jc;->Code(J)V

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fg;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/hms/ads/fg;)V

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fh;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/hms/ads/fh;)V

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fl;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/hms/ads/fl;)V

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fm;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/hms/ads/fm;)V

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fn;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/hms/ads/fn;)V

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/ha;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->k:Lcom/huawei/hms/ads/ha;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/q;Z)V
    .registers 8

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->getTAG()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const-string v1, "onCheckVideoHashResult sucess: %s"

    invoke-static {v0, v1, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p2, :cond_67

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->b:Lcom/huawei/openalliance/ad/inter/data/q;

    if-eqz p2, :cond_67

    if-eqz p1, :cond_67

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->b:Lcom/huawei/openalliance/ad/inter/data/q;

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->a:Z

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/q;->e()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2d

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/q;->Z()Ljava/lang/String;

    move-result-object p2

    :cond_2d
    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->V:Ljava/lang/String;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setVideoFileUrl(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code:Lcom/huawei/openalliance/ad/inter/data/o;

    if-nez p2, :cond_3c

    const/4 p2, 0x0

    goto :goto_40

    :cond_3c
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/c;->L()Ljava/lang/String;

    move-result-object p2

    :goto_40
    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setContentId(Ljava/lang/String;)V

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->c:Z

    if-eqz p1, :cond_55

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->getTAG()Ljava/lang/String;

    move-result-object p1

    const-string p2, "play when hash check success"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->h:Z

    invoke-direct {p0, v2, p1}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->V(ZZ)V

    :cond_55
    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->d:Z

    if-eqz p1, :cond_67

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->getTAG()Ljava/lang/String;

    move-result-object p1

    const-string p2, "prefect when hash check success"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e()V

    :cond_67
    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->D:Lcom/huawei/hms/ads/iz;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/jc;->Code(Ljava/lang/String;)V

    return-void
.end method

.method public Code(ZZ)V
    .registers 6

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->getTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "play, auto:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", isMute:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->a:Z

    if-eqz v0, :cond_25

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->V(ZZ)V

    return-void

    :cond_25
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->c:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->h:Z

    return-void
.end method

.method public F()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->a()Z

    move-result v0

    return v0
.end method

.method public I()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->h:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->b()V

    return-void
.end method

.method public I(Lcom/huawei/hms/ads/fn;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->I(Lcom/huawei/hms/ads/fn;)V

    return-void
.end method

.method public S()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->D()V

    return-void
.end method

.method public V()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v0, :cond_10

    const-string v0, "PlacementVideoView"

    const-string v1, "release player"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->f()V

    :cond_10
    return-void
.end method

.method public V(Lcom/huawei/hms/ads/fl;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V(Lcom/huawei/hms/ads/fl;)V

    return-void
.end method

.method public destroyView()V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->getTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "destroyView"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->destroyView()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->k:Lcom/huawei/hms/ads/ha;

    invoke-interface {v0}, Lcom/huawei/hms/ads/ha;->I()V

    return-void
.end method

.method public getCurrentState()Lcom/huawei/openalliance/ad/media/c;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getCurrentState()Lcom/huawei/openalliance/ad/media/c;

    move-result-object v0

    return-object v0
.end method

.method public getLastFrame()Landroid/widget/ImageView;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v0, :cond_17

    new-instance v0, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/views/VideoView;->getSurfaceBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-object v0

    :cond_17
    const/4 v0, 0x0

    return-object v0
.end method

.method public getMediaState()Lcom/huawei/openalliance/ad/media/c;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getMediaState()Lcom/huawei/openalliance/ad/media/c;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public getOpenMeasureView()Landroid/view/View;
    .registers 1

    return-object p0
.end method

.method public pauseView()V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->getTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pauseView"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->pauseView()V

    return-void
.end method

.method public resumeView()V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->getTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "resumeView"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->resumeView()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setNeedPauseOnSurfaceDestory(Z)V

    return-void
.end method

.method public setAudioFocusType(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setAudioFocusType(I)V

    return-void
.end method

.method public setMediaPlayerReleaseListener(Lcom/huawei/hms/ads/fj;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setMediaPlayerReleaseListener(Lcom/huawei/hms/ads/fj;)V

    :cond_7
    return-void
.end method

.method public setPlacementAd(Lcom/huawei/openalliance/ad/inter/data/h;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getCurrentState()Lcom/huawei/openalliance/ad/media/c;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code:Lcom/huawei/openalliance/ad/inter/data/o;

    if-ne v1, p1, :cond_24

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->I:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->V(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v1

    if-eqz v1, :cond_24

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->V:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->V(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->getTAG()Ljava/lang/String;

    move-result-object p1

    const-string v0, "setPlacementVideoAd - has the same ad"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_24
    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->setPlacementAd(Lcom/huawei/openalliance/ad/inter/data/h;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->getTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "set placement ad:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez p1, :cond_37

    const-string p1, "null"

    goto :goto_3b

    :cond_37
    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/d;->L()Ljava/lang/String;

    move-result-object p1

    :goto_3b
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->a()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->D:Lcom/huawei/hms/ads/iz;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-interface {p1, v0}, Lcom/huawei/hms/ads/iz;->Code(Lcom/huawei/openalliance/ad/inter/data/o;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code:Lcom/huawei/openalliance/ad/inter/data/o;

    if-eqz p1, :cond_57

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L()V

    return-void

    :cond_57
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->b:Lcom/huawei/openalliance/ad/inter/data/q;

    return-void
.end method

.method public setPreferStartPlayTime(I)V
    .registers 3

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->i:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setPreferStartPlayTime(I)V

    return-void
.end method

.method public setSoundVolume(F)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->L:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setSoundVolume(F)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PlacementVideoView.AnonymousClass1 (com.huawei.openalliance.ad.views.PlacementVideoView$1)
.class Lcom/huawei/openalliance/ad/views/PlacementVideoView$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fg;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$1;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 5

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$1;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->Code(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$1;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->I:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "contentId: %s onBufferingStart"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$1;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->V(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)Lcom/huawei/hms/ads/fw;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fw;->V()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$1;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->I(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)Lcom/huawei/hms/ads/ha;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/hms/ads/hv;->b()V

    return-void
.end method

.method public Code(I)V
    .registers 2

    return-void
.end method

.method public V()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$1;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->I(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)Lcom/huawei/hms/ads/ha;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/hms/ads/hv;->c()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PlacementVideoView.AnonymousClass2 (com.huawei.openalliance.ad.views.PlacementVideoView$2)
.class Lcom/huawei/openalliance/ad/views/PlacementVideoView$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fk;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(II)V
    .registers 3

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 10

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_22

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->Code(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->I:Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    aput-object v2, v3, v0

    const-string v1, "contentId: %s onMediaStart:  %s"

    invoke-static {p1, v1, v3}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_22
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->Code(Lcom/huawei/openalliance/ad/views/PlacementVideoView;Z)Z

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    int-to-long v0, p2

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->Code(Lcom/huawei/openalliance/ad/views/PlacementVideoView;J)J

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->V(Lcom/huawei/openalliance/ad/views/PlacementVideoView;J)J

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->Z(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)Lcom/huawei/hms/ads/iz;

    move-result-object p1

    if-lez p2, :cond_42

    invoke-interface {p1}, Lcom/huawei/hms/ads/jc;->V()V

    return-void

    :cond_42
    invoke-interface {p1}, Lcom/huawei/hms/ads/jc;->Code()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->Z(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)Lcom/huawei/hms/ads/iz;

    move-result-object v0

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->V(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)Lcom/huawei/hms/ads/fw;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/fw;->B()J

    move-result-wide v1

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->V(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)Lcom/huawei/hms/ads/fw;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/fw;->Z()J

    move-result-wide v3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->B(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)J

    move-result-wide v5

    invoke-interface/range {v0 .. v6}, Lcom/huawei/hms/ads/jc;->Code(JJJ)V

    return-void
.end method

.method public I(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 4

    const-string p1, "PlacementVideoView"

    const-string v0, "onMediaStop"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->Code(Lcom/huawei/openalliance/ad/views/PlacementVideoView;IZ)V

    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 4

    const-string p1, "PlacementVideoView"

    const-string v0, "onMediaPause"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->Code(Lcom/huawei/openalliance/ad/views/PlacementVideoView;IZ)V

    return-void
.end method

.method public Z(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 4

    const-string p1, "PlacementVideoView"

    const-string v0, "onMediaCompletion"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->Code(Lcom/huawei/openalliance/ad/views/PlacementVideoView;IZ)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PlacementVideoView.AnonymousClass3 (com.huawei.openalliance.ad.views.PlacementVideoView$3)
.class Lcom/huawei/openalliance/ad/views/PlacementVideoView$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fl;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->C(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)Lcom/huawei/openalliance/ad/inter/data/q;

    move-result-object v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->C(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)Lcom/huawei/openalliance/ad/inter/data/q;

    move-result-object v0

    const-string v1, "n"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/q;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->I(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)Lcom/huawei/hms/ads/ha;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/hv;->V(F)V

    :cond_1d
    return-void
.end method

.method public V()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->C(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)Lcom/huawei/openalliance/ad/inter/data/q;

    move-result-object v0

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->C(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)Lcom/huawei/openalliance/ad/inter/data/q;

    move-result-object v0

    const-string v1, "y"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/q;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->I(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)Lcom/huawei/hms/ads/ha;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/hv;->V(F)V

    :cond_1e
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PlacementVideoView.AnonymousClass4 (com.huawei.openalliance.ad.views.PlacementVideoView$4)
.class Lcom/huawei/openalliance/ad/views/PlacementVideoView$4;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fh;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PlacementVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$4;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/media/b;III)V
    .registers 5

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementVideoView$4;->Code:Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->Code(Lcom/huawei/openalliance/ad/views/PlacementVideoView;IZ)V

    return-void
.end method
