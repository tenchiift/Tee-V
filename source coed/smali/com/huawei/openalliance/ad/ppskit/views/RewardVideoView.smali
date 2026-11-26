###### Class com.huawei.openalliance.ad.ppskit.views.RewardVideoView (com.huawei.openalliance.ad.ppskit.views.RewardVideoView)
.class public Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;
.super Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/pp;
.implements Lcom/huawei/openalliance/ad/ppskit/yn;


# static fields
.field private static final e:Ljava/lang/String; = "RewardVideoView"


# instance fields
.field private A:Z

.field private final B:Lcom/huawei/openalliance/ad/ppskit/nk;

.field private final C:Lcom/huawei/openalliance/ad/ppskit/nl;

.field private D:Lcom/huawei/openalliance/ad/ppskit/ni;

.field private E:Lcom/huawei/openalliance/ad/ppskit/nh;

.field private f:Lcom/huawei/openalliance/ad/ppskit/qe;

.field private g:Lcom/huawei/openalliance/ad/ppskit/ss;

.field private h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

.field private i:Z

.field private j:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

.field private k:Z

.field private l:Z

.field private m:J

.field private n:J

.field private o:Z

.field private p:Z

.field private q:I

.field private r:Z

.field private s:Landroid/widget/ImageView;

.field private t:Lcom/huawei/openalliance/ad/ppskit/nv;

.field private u:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$a;

.field private v:Z

.field private w:I

.field private x:I

.field private y:I

.field private z:J


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 6

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;-><init>(Landroid/content/Context;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ps;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/ps;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/qe;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->l:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->r:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->v:Z

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->w:I

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->x:I

    const/16 v0, 0x1388

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->y:I

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->z:J

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->A:Z

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->B:Lcom/huawei/openalliance/ad/ppskit/nk;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->C:Lcom/huawei/openalliance/ad/ppskit/nl;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$3;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->D:Lcom/huawei/openalliance/ad/ppskit/ni;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$4;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->E:Lcom/huawei/openalliance/ad/ppskit/nh;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 6

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ps;

    invoke-direct {p2}, Lcom/huawei/openalliance/ad/ppskit/ps;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/qe;

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->l:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->r:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->v:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->w:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->x:I

    const/16 p2, 0x1388

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->y:I

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->z:J

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->A:Z

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->B:Lcom/huawei/openalliance/ad/ppskit/nk;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$2;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->C:Lcom/huawei/openalliance/ad/ppskit/nl;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$3;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->D:Lcom/huawei/openalliance/ad/ppskit/ni;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$4;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->E:Lcom/huawei/openalliance/ad/ppskit/nh;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 6

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ps;

    invoke-direct {p2}, Lcom/huawei/openalliance/ad/ppskit/ps;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/qe;

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->l:Z

    const/4 p3, 0x0

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->r:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->v:Z

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->w:I

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->x:I

    const/16 p2, 0x1388

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->y:I

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->z:J

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->A:Z

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->B:Lcom/huawei/openalliance/ad/ppskit/nk;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$2;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->C:Lcom/huawei/openalliance/ad/ppskit/nl;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$3;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->D:Lcom/huawei/openalliance/ad/ppskit/ni;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$4;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->E:Lcom/huawei/openalliance/ad/ppskit/nh;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;I)I
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->w:I

    return p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)Lcom/huawei/openalliance/ad/ppskit/qe;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/qe;

    return-object p0
.end method

.method private a(II)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->g:Lcom/huawei/openalliance/ad/ppskit/ss;

    if-eqz v0, :cond_c

    const/4 v1, 0x1

    if-ne p1, v1, :cond_c

    if-eq p1, p2, :cond_c

    invoke-interface {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/ss;->a(I)V

    :cond_c
    return-void
.end method

.method private a(IZ)V
    .registers 12

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->t:Lcom/huawei/openalliance/ad/ppskit/nv;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/nv;->c()V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->o:Z

    if-eqz v0, :cond_3d

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->o:Z

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->setPreferStartPlayTime(I)V

    if-nez p2, :cond_2a

    iget-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->r:Z

    if-eqz p2, :cond_16

    goto :goto_2a

    :cond_16
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->g:Lcom/huawei/openalliance/ad/ppskit/ss;

    iget-wide v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->m:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->n:J

    int-to-long v7, p1

    invoke-interface/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ss;->b(JJJJ)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/qe;

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/qz;->m()V

    return-void

    :cond_2a
    :goto_2a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->g:Lcom/huawei/openalliance/ad/ppskit/ss;

    iget-wide v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->m:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->n:J

    int-to-long v7, p1

    invoke-interface/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ss;->a(JJJJ)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/qe;

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/qz;->i()V

    :cond_3d
    return-void
.end method

.method private a(Landroid/content/Context;)V
    .registers 4

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d00a4

    invoke-virtual {v0, v1, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sh;

    invoke-direct {v0, p1, p0}, Lcom/huawei/openalliance/ad/ppskit/sh;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/yn;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->g:Lcom/huawei/openalliance/ad/ppskit/ss;

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/nv;

    const-string v0, "RewardVideoView"

    invoke-direct {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/nv;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->t:Lcom/huawei/openalliance/ad/ppskit/nv;

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$a;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->u:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$a;

    const p1, 0x7f0a09d0

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setScreenOnWhilePlaying(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setAutoScaleResizeLayoutOnVideoSizeChange(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->B:Lcom/huawei/openalliance/ad/ppskit/nk;

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/nk;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->D:Lcom/huawei/openalliance/ad/ppskit/ni;

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/ni;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->C:Lcom/huawei/openalliance/ad/ppskit/nl;

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/nl;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->E:Lcom/huawei/openalliance/ad/ppskit/nh;

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/nh;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setMuteOnlyOnLostAudioFocus(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    const-string v0, "insre"

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setCacheType(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;IZ)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(IZ)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;J)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->setTryPlayStartTime(J)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->o:Z

    return p1
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;J)J
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->n:J

    return-wide p1
.end method

.method private b(ZZ)V
    .registers 7

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const-string v1, "RewardVideoView"

    const-string v3, "doRealPlay, auto:%s, isMute:%s"

    invoke-static {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->t:Lcom/huawei/openalliance/ad/ppskit/nv;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/nv;->a()V

    if-eqz p2, :cond_25

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->e()V

    goto :goto_2a

    :cond_25
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->f()V

    :goto_2a
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->getCurrentState()Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object p2

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->i:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {p2, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result p2

    if-eqz p2, :cond_4e

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt p2, v1, :cond_46

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->q:I

    invoke-virtual {p2, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(II)V

    goto :goto_55

    :cond_46
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->q:I

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(I)V

    goto :goto_55

    :cond_4e
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->q:I

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setPreferStartPlayTime(I)V

    :goto_55
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Z)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide p1

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->setTryPlayStartTime(J)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->o:Z

    return p0
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;J)J
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->m:J

    return-wide p1
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)Lcom/huawei/openalliance/ad/ppskit/ss;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->g:Lcom/huawei/openalliance/ad/ppskit/ss;

    return-object p0
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->j:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    return-object p0
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)Lcom/huawei/openalliance/ad/ppskit/nv;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->t:Lcom/huawei/openalliance/ad/ppskit/nv;

    return-object p0
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->m:J

    return-wide v0
.end method

.method private j()V
    .registers 18

    move-object/from16 v0, p0

    const/4 v1, -0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->g:Lcom/huawei/openalliance/ad/ppskit/ss;

    if-eqz v2, :cond_7d

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->t:Lcom/huawei/openalliance/ad/ppskit/nv;

    if-eqz v2, :cond_7d

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-eqz v2, :cond_7d

    iget-boolean v3, v0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->A:Z

    if-nez v3, :cond_7d

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->getCurrentState()Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object v2

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/mi$a;->b:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v4

    if-eqz v4, :cond_25

    move-object v4, v1

    goto :goto_32

    :cond_25
    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->o()Z

    move-result v4

    if-eqz v4, :cond_31

    const/4 v4, -0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_32

    :cond_31
    const/4 v4, 0x0

    :goto_32
    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v2

    if-eqz v2, :cond_39

    goto :goto_3a

    :cond_39
    move-object v1, v4

    :goto_3a
    if-eqz v1, :cond_7d

    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->A:Z

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const-string v5, "RewardVideoView"

    const-string v6, "video error: %s"

    invoke-static {v5, v6, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-wide v6, v0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->z:J

    const-wide/16 v8, 0x0

    cmp-long v3, v6, v8

    if-lez v3, :cond_5b

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v6

    iget-wide v8, v0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->z:J

    sub-long v8, v6, v8

    :cond_5b
    move-wide v12, v8

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v3, v2, v4

    const-string v3, "do play time: %s"

    invoke-static {v5, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v10, v0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->g:Lcom/huawei/openalliance/ad/ppskit/ss;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v11

    iget v2, v0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->w:I

    int-to-long v14, v2

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v16

    invoke-interface/range {v10 .. v16}, Lcom/huawei/openalliance/ad/ppskit/ss;->a(Landroid/content/Context;JJI)V

    :cond_7d
    return-void
.end method

.method private k()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    if-nez v0, :cond_5

    goto :goto_46

    :cond_5
    const-string v0, "RewardVideoView"

    const-string v1, "loadVideoInfo"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->D()Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    move-result-object v0

    if-eqz v0, :cond_46

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->j:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoRatio()Ljava/lang/Float;

    move-result-object v0

    if-eqz v0, :cond_28

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->v:Z

    if-eqz v1, :cond_28

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;->setRatio(Ljava/lang/Float;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;->setRatio(Ljava/lang/Float;)V

    :cond_28
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->j:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDuration()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setDefaultDuration(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h()Z

    move-result v0

    if-nez v0, :cond_40

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->g:Lcom/huawei/openalliance/ad/ppskit/ss;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->j:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ss;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;)V

    :cond_40
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->k:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->l:Z

    :cond_46
    :goto_46
    return-void
.end method

.method private m()V
    .registers 3

    const-string v0, "RewardVideoView"

    const-string v1, "resetVideoView"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->setPreferStartPlayTime(I)V

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->i:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->k:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->l:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->A:Z

    return-void
.end method

.method private n()Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->j:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->e(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_11

    return v1

    :cond_11
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->a(Landroid/content/Context;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_1d

    return v2

    :cond_1d
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v3, "insre"

    invoke-static {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v0

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->j:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDownloadUrl()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->i(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_49

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->j:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDownloadUrl()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ip;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_48

    goto :goto_49

    :cond_48
    return v1

    :cond_49
    :goto_49
    return v2
.end method

.method private o()Z
    .registers 6

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->z:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_1c

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->o:Z

    if-nez v0, :cond_1c

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->z:J

    sub-long/2addr v0, v2

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->y:I

    int-to-long v2, v2

    cmp-long v4, v0, v2

    if-lez v4, :cond_1c

    const/4 v0, 0x1

    return v0

    :cond_1c
    const/4 v0, 0x0

    return v0
.end method

.method private setTryPlayStartTime(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->z:J

    return-void
.end method


# virtual methods
.method public a()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->c()V

    return-void
.end method

.method public a(J)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->g:Lcom/huawei/openalliance/ad/ppskit/ss;

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ss;->a(J)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;Z)V
    .registers 13

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "RewardVideoView"

    const-string v4, "onCheckVideoHashResult sucess: %s"

    invoke-static {v0, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p2, :cond_cd

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->j:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    if-eqz p2, :cond_cd

    if-eqz p1, :cond_cd

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->j:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->i:Z

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDownloadUrl()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->b:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoPlayMode()I

    move-result v2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->i(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2e

    const/4 v2, 0x2

    :cond_2e
    if-eqz v4, :cond_98

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h()Z

    move-result v4

    if-eqz v4, :cond_98

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/mu;->a()Lcom/huawei/openalliance/ad/ppskit/nd;

    move-result-object v4

    if-eqz v4, :cond_98

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    const/4 v5, 0x0

    :try_start_45
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/mp;->a()Lcom/huawei/openalliance/ad/ppskit/mp;

    move-result-object v6

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/mp;->c()V

    new-instance v6, Lcom/huawei/openalliance/ad/ppskit/mv;

    new-instance v7, Lcom/huawei/openalliance/ad/ppskit/mk;

    invoke-direct {v7, v4}, Lcom/huawei/openalliance/ad/ppskit/mk;-><init>(Landroid/content/Context;)V

    new-instance v8, Lcom/huawei/openalliance/ad/ppskit/in;

    const-string v9, "normal"

    invoke-direct {v8, v4, v9}, Lcom/huawei/openalliance/ad/ppskit/in;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-direct {v6, v7, v8}, Lcom/huawei/openalliance/ad/ppskit/mv;-><init>(Lcom/huawei/openalliance/ad/ppskit/mk;Lcom/huawei/openalliance/ad/ppskit/is;)V

    new-instance v7, Lcom/huawei/openalliance/ad/ppskit/mn;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/mu;->a()Lcom/huawei/openalliance/ad/ppskit/nd;

    move-result-object v8

    iget-object v9, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->u:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$a;

    invoke-direct {v7, v6, v8, v9}, Lcom/huawei/openalliance/ad/ppskit/mn;-><init>(Lcom/huawei/openalliance/ad/ppskit/ml;Lcom/huawei/openalliance/ad/ppskit/nd;Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$b;)V

    invoke-virtual {v7, v4}, Lcom/huawei/openalliance/ad/ppskit/mn;->a(Landroid/content/Context;)V

    new-instance v8, Lcom/huawei/openalliance/ad/ppskit/mm;

    invoke-direct {v8, v4, v6, v7}, Lcom/huawei/openalliance/ad/ppskit/mm;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/ml;Lcom/huawei/openalliance/ad/ppskit/mn;)V
    :try_end_70
    .catch Ljava/lang/Exception; {:try_start_45 .. :try_end_70} :catch_71

    goto :goto_84

    :catch_71
    move-exception v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    new-array v6, v1, [Ljava/lang/Object;

    aput-object v4, v6, v3

    const-string v4, "CreativeHttpServer boot failed ,erorr:%s"

    invoke-static {v0, v4, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    move-object v8, v5

    :goto_84
    if-nez v8, :cond_87

    goto :goto_8b

    :cond_87
    invoke-virtual {v8, p1}, Lcom/huawei/openalliance/ad/ppskit/mm;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;)Ljava/lang/String;

    move-result-object v5

    :goto_8b
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_98

    const-string p2, "use local proxy"

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x3

    move-object p2, v5

    :cond_98
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-array v5, v1, [Ljava/lang/Object;

    aput-object v4, v5, v3

    const-string v3, "videoUrl: %s"

    invoke-static {v0, v3, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoPlayMode()I

    move-result p1

    invoke-direct {p0, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(II)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setVideoFileUrl(Ljava/lang/String;)V

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->k:Z

    if-eqz p1, :cond_bf

    const-string p1, "play when hash check success"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->p:Z

    invoke-direct {p0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->b(ZZ)V

    :cond_bf
    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->l:Z

    if-eqz p1, :cond_cd

    const-string p1, "prefect when hash check success"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->i()V

    :cond_cd
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/c;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->getCurrentState()Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    const-string v2, "RewardVideoView"

    if-ne v1, p1, :cond_22

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->c:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->b(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v1

    if-eqz v1, :cond_22

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->b:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->b(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-eqz v0, :cond_22

    const-string p1, "setRewardVideoAd - has the same ad"

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_22
    invoke-super {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/c;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "set reward ad:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->c()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->m()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->g:Lcom/huawei/openalliance/ad/ppskit/ss;

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ss;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    if-eqz p1, :cond_62

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->k()V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->d()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/kl;->f(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->y:I

    return-void

    :cond_62
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->j:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/nh;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/nh;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/ni;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/ni;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/nk;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/nk;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/nl;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/nl;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/nn;)V
    .registers 3

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->a(Lcom/huawei/openalliance/ad/ppskit/nn;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/nn;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/qe;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/qe;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->n()Z

    move-result p1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/rc;->d:Lcom/huawei/openalliance/ad/ppskit/rc;

    const/4 v1, 0x0

    invoke-static {v1, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/rd;->a(FZLcom/huawei/openalliance/ad/ppskit/rc;)Lcom/huawei/openalliance/ad/ppskit/rd;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->f:Lcom/huawei/openalliance/ad/ppskit/qe;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/qz;->a(Lcom/huawei/openalliance/ad/ppskit/rd;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/views/VideoView$f;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/VideoView$f;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->g:Lcom/huawei/openalliance/ad/ppskit/ss;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/ss;->a(Ljava/lang/String;)V

    return-void
.end method

.method public a(ZZ)V
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "play, auto:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isMute:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RewardVideoView"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->i:Z

    if-eqz v0, :cond_23

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->b(ZZ)V

    return-void

    :cond_23
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->k:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->p:Z

    return-void
.end method

.method public a(IZI)Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-eqz v0, :cond_36

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->j:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    if-eqz v0, :cond_36

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->g()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_36

    :cond_13
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->j:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setVideoFileUrl(Ljava/lang/String;)V

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->q:I

    const/4 p1, 0x1

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->b(ZZ)V

    const/4 p2, -0x5

    if-ne p3, p2, :cond_2a

    const/16 p2, 0x66

    goto :goto_2c

    :cond_2a
    const/16 p2, 0x65

    :goto_2c
    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->j:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoPlayMode()I

    move-result p3

    invoke-direct {p0, p3, p2}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(II)V

    return p1

    :cond_36
    :goto_36
    const-string p1, "RewardVideoView"

    const-string p2, "switch to online play, videoView or videoInfo is null"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.method public b()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->b()V

    return-void
.end method

.method public b(I)V
    .registers 3

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(IZ)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h()V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/nh;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->b(Lcom/huawei/openalliance/ad/ppskit/nh;)V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/ni;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->b(Lcom/huawei/openalliance/ad/ppskit/ni;)V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/nk;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->b(Lcom/huawei/openalliance/ad/ppskit/nk;)V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/nl;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->b(Lcom/huawei/openalliance/ad/ppskit/nl;)V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/nn;)V
    .registers 3

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->b(Lcom/huawei/openalliance/ad/ppskit/nn;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->b(Lcom/huawei/openalliance/ad/ppskit/nn;)V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/views/VideoView$f;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->b(Lcom/huawei/openalliance/ad/ppskit/views/VideoView$f;)V

    return-void
.end method

.method public c(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(I)V

    return-void
.end method

.method public c()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d()Z

    move-result v0

    return v0
.end method

.method public d()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->e()V

    return-void
.end method

.method public e()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->f()V

    return-void
.end method

.method public g()V
    .registers 3

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->g:Lcom/huawei/openalliance/ad/ppskit/ss;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->j:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ss;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;)V

    return-void
.end method

.method public getCurrentState()Lcom/huawei/openalliance/ad/ppskit/mi;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->getCurrentState()Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object v0

    return-object v0
.end method

.method public getOpenMeasureView()Landroid/view/View;
    .registers 1

    return-object p0
.end method

.method public getPlayedProgress()I
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->j:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    if-eqz v0, :cond_1e

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDuration()I

    move-result v0

    if-lez v0, :cond_1e

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->getPlayedTime()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->j:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDuration()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->x:I

    :cond_1e
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->x:I

    return v0
.end method

.method public getPlayedTime()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->w:I

    return v0
.end method

.method public h()Z
    .registers 4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    :cond_c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->g:Lcom/huawei/openalliance/ad/ppskit/ss;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/ss;->c()Z

    move-result v0

    if-nez v0, :cond_1c

    const-string v0, "RewardVideoView"

    const-string v2, "cacheOnlineStream switch off"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_1c
    const/4 v0, 0x1

    return v0
.end method

.method public i()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->getSurfaceBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v2, "RewardVideoView"

    const-string v3, "last frame %s"

    invoke-static {v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v0, :cond_44

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->s:Landroid/widget/ImageView;

    if-nez v1, :cond_39

    new-instance v1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->s:Landroid/widget/ImageView;

    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xd

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->s:Landroid/widget/ImageView;

    invoke-virtual {p0, v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_39
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->s:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_44
    return-void
.end method

.method public l()V
    .registers 3

    const-string v0, "RewardVideoView"

    const-string v1, "destroyView"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->A:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->l()V

    return-void
.end method

.method public p()V
    .registers 3

    const-string v0, "RewardVideoView"

    const-string v1, "pauseView"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->j()V

    const-wide/16 v0, -0x1

    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->setTryPlayStartTime(J)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->p()V

    return-void
.end method

.method public q()V
    .registers 3

    const-string v0, "RewardVideoView"

    const-string v1, "resumeView"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->q()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setNeedPauseOnSurfaceDestory(Z)V

    return-void
.end method

.method public setAudioFocusType(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setAudioFocusType(I)V

    return-void
.end method

.method public setAutoScaleResizeLayoutOnVideoSizeChange(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setAutoScaleResizeLayoutOnVideoSizeChange(Z)V

    :cond_7
    return-void
.end method

.method public setPreferStartPlayTime(I)V
    .registers 3

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->q:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setPreferStartPlayTime(I)V

    return-void
.end method

.method public setUnUseDefault(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->v:Z

    return-void
.end method

.method public setVideoBackgroundColor(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_7
    return-void
.end method

.method public setVideoFinish(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->r:Z

    return-void
.end method

.method public setVideoScaleMode(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setVideoScaleMode(I)V

    :cond_7
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.RewardVideoView.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.RewardVideoView$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/nk;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(II)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)Lcom/huawei/openalliance/ad/ppskit/qe;

    move-result-object v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->b(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)Lcom/huawei/openalliance/ad/ppskit/qe;

    move-result-object v0

    int-to-float p1, p1

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/qz;->a(F)V

    :cond_1a
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;I)I

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 10

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p1

    const/4 v0, 0x1

    const-string v1, "RewardVideoView"

    if-eqz p1, :cond_17

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v2, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string p1, "onMediaStart: %s"

    invoke-static {v1, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_17
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    const-wide/16 v2, -0x1

    invoke-static {p1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;J)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;Z)Z

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    int-to-long v2, p2

    invoke-static {p1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->b(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;J)J

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {p1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->c(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;J)J

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)Lcom/huawei/openalliance/ad/ppskit/qe;

    move-result-object p1

    if-lez p2, :cond_4f

    if-eqz p1, :cond_45

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)Lcom/huawei/openalliance/ad/ppskit/qe;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/qz;->n()V

    :cond_45
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->c(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)Lcom/huawei/openalliance/ad/ppskit/ss;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/ss;->b()V

    return-void

    :cond_4f
    if-eqz p1, :cond_83

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->d(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    move-result-object p1

    if-eqz p1, :cond_83

    const-string p1, "om start"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->d(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getSoundSwitch()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)Lcom/huawei/openalliance/ad/ppskit/qe;

    move-result-object p2

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->d(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDuration()I

    move-result v1

    int-to-float v1, v1

    const-string v2, "y"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/2addr p1, v0

    invoke-interface {p2, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/qz;->a(FZ)V

    :cond_83
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->c(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)Lcom/huawei/openalliance/ad/ppskit/ss;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/ss;->a()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->c(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)Lcom/huawei/openalliance/ad/ppskit/ss;

    move-result-object v0

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->e(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)Lcom/huawei/openalliance/ad/ppskit/nv;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/nv;->e()J

    move-result-wide v1

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->e(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)Lcom/huawei/openalliance/ad/ppskit/nv;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/nv;->d()J

    move-result-wide v3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->f(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)J

    move-result-wide v5

    invoke-interface/range {v0 .. v6}, Lcom/huawei/openalliance/ad/ppskit/ss;->a(JJJ)V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 4

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;IZ)V

    return-void
.end method

.method public c(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 4

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;IZ)V

    return-void
.end method

.method public d(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 4

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;IZ)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.RewardVideoView.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.views.RewardVideoView$2)
.class Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/nl;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->d(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    move-result-object v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->d(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    move-result-object v0

    const-string v1, "n"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->e(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)Lcom/huawei/openalliance/ad/ppskit/qe;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/qz;->b(F)V

    :cond_1d
    return-void
.end method

.method public b()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->d(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    move-result-object v0

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->d(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    move-result-object v0

    const-string v1, "y"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->e(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)Lcom/huawei/openalliance/ad/ppskit/qe;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/qz;->b(F)V

    :cond_1e
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.RewardVideoView.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.views.RewardVideoView$3)
.class Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/ni;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/mh;III)V
    .registers 5

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;IZ)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.RewardVideoView.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.views.RewardVideoView$4)
.class Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$4;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/nh;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)Lcom/huawei/openalliance/ad/ppskit/qe;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/qz;->j()V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_16

    const-string v0, "RewardVideoView"

    const-string v1, "onBufferingStart"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_16
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->e(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)Lcom/huawei/openalliance/ad/ppskit/nv;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/nv;->b()V

    return-void
.end method

.method public a(I)V
    .registers 2

    return-void
.end method

.method public b()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)Lcom/huawei/openalliance/ad/ppskit/qe;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/qz;->k()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.RewardVideoView.a (com.huawei.openalliance.ad.ppskit.views.RewardVideoView$a)
.class Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$a;->a:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public a(I)V
    .registers 5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "RewardVideoView"

    const-string v2, "stream error, code: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$a;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    if-eqz v0, :cond_23

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$a$1;

    invoke-direct {v1, p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$a$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$a;Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;I)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    :cond_23
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.RewardVideoView.a.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.RewardVideoView$a$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$a$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

.field final synthetic b:I

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$a;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$a;Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;I)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$a$1;->c:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$a;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$a$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$a$1;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$a$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$a$1;->b:I

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->a(I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.RewardVideoView.b (com.huawei.openalliance.ad.ppskit.views.RewardVideoView$b)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract a(I)V
.end method
