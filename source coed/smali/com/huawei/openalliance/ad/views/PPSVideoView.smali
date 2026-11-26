###### Class com.huawei.openalliance.ad.views.PPSVideoView (com.huawei.openalliance.ad.views.PPSVideoView)
.class public Lcom/huawei/openalliance/ad/views/PPSVideoView;
.super Lcom/huawei/openalliance/ad/views/PPSBaseView;

# interfaces
.implements Lcom/huawei/hms/ads/kb;


# instance fields
.field private A:Lcom/huawei/hms/ads/fh;

.field private final E:Lcom/huawei/hms/ads/fg;

.field private G:Lcom/huawei/hms/ads/fl;

.field private b:Lcom/huawei/openalliance/ad/views/VideoView;

.field private c:Landroid/widget/ImageView;

.field private d:Z

.field private e:Z

.field private f:Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

.field private g:I

.field private h:I

.field private i:J

.field private j:J

.field private k:Z

.field private l:Z

.field private m:I

.field private n:I

.field private o:I

.field private p:I

.field private q:Z

.field private r:Z

.field private s:Z

.field private t:Z

.field private u:Z

.field private v:F

.field private w:Z

.field private x:Landroid/view/View$OnClickListener;

.field private y:Lcom/huawei/hms/ads/fm;

.field private z:Lcom/huawei/hms/ads/fk;


# direct methods
.method public constructor <init>(Landroid/content/Context;IIII)V
    .registers 8

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSBaseView;-><init>(Landroid/content/Context;)V

    const/4 p5, 0x1

    iput-boolean p5, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->d:Z

    iput-boolean p5, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->e:Z

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->g:I

    const v1, 0x7fffffff

    iput v1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->h:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->k:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->l:Z

    iput p5, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->m:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->q:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->r:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->s:Z

    iput-boolean p5, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->t:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->u:Z

    const/4 p5, 0x0

    iput p5, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->v:F

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->w:Z

    new-instance p5, Lcom/huawei/openalliance/ad/views/PPSVideoView$1;

    invoke-direct {p5, p0}, Lcom/huawei/openalliance/ad/views/PPSVideoView$1;-><init>(Lcom/huawei/openalliance/ad/views/PPSVideoView;)V

    iput-object p5, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->x:Landroid/view/View$OnClickListener;

    new-instance p5, Lcom/huawei/openalliance/ad/views/PPSVideoView$2;

    invoke-direct {p5, p0}, Lcom/huawei/openalliance/ad/views/PPSVideoView$2;-><init>(Lcom/huawei/openalliance/ad/views/PPSVideoView;)V

    iput-object p5, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->y:Lcom/huawei/hms/ads/fm;

    new-instance p5, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;

    invoke-direct {p5, p0}, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;-><init>(Lcom/huawei/openalliance/ad/views/PPSVideoView;)V

    iput-object p5, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->z:Lcom/huawei/hms/ads/fk;

    new-instance p5, Lcom/huawei/openalliance/ad/views/PPSVideoView$4;

    invoke-direct {p5, p0}, Lcom/huawei/openalliance/ad/views/PPSVideoView$4;-><init>(Lcom/huawei/openalliance/ad/views/PPSVideoView;)V

    iput-object p5, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->A:Lcom/huawei/hms/ads/fh;

    new-instance p5, Lcom/huawei/openalliance/ad/views/PPSVideoView$5;

    invoke-direct {p5, p0}, Lcom/huawei/openalliance/ad/views/PPSVideoView$5;-><init>(Lcom/huawei/openalliance/ad/views/PPSVideoView;)V

    iput-object p5, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->E:Lcom/huawei/hms/ads/fg;

    new-instance p5, Lcom/huawei/openalliance/ad/views/PPSVideoView$6;

    invoke-direct {p5, p0}, Lcom/huawei/openalliance/ad/views/PPSVideoView$6;-><init>(Lcom/huawei/openalliance/ad/views/PPSVideoView;)V

    iput-object p5, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->G:Lcom/huawei/hms/ads/fl;

    iput p3, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->o:I

    iput p2, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->n:I

    iput p4, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->p:I

    invoke-static {p1}, Lcom/huawei/hms/ads/cl;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object p2

    invoke-interface {p2}, Lcom/huawei/hms/ads/cw;->B()Z

    move-result p2

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->r:Z

    new-instance p2, Lcom/huawei/hms/ads/ij;

    invoke-direct {p2, p1, p0}, Lcom/huawei/hms/ads/ij;-><init>(Landroid/content/Context;Lcom/huawei/hms/ads/kb;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->B:Lcom/huawei/hms/ads/iw;

    return-void
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/views/PPSVideoView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->g:I

    return p0
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/views/PPSVideoView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->l:Z

    return p1
.end method

.method public static synthetic C(Lcom/huawei/openalliance/ad/views/PPSVideoView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->h:I

    return p0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSVideoView;I)I
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->h:I

    return p1
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSVideoView;J)J
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->j:J

    return-wide p1
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSVideoView;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->Code(Z)V

    return-void
.end method

.method private Code(Z)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "switchSound enableSound: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PPSVideoView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    if-nez v0, :cond_18

    return-void

    :cond_18
    if-eqz p1, :cond_1e

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->c()V

    goto :goto_21

    :cond_1e
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->b()V

    :goto_21
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->B:Lcom/huawei/hms/ads/iw;

    check-cast v0, Lcom/huawei/hms/ads/iv;

    xor-int/lit8 p1, p1, 0x1

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/iv;->Code(Z)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSVideoView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->q:Z

    return p0
.end method

.method public static synthetic D(Lcom/huawei/openalliance/ad/views/PPSVideoView;)Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->f:Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    return-object p0
.end method

.method public static synthetic F(Lcom/huawei/openalliance/ad/views/PPSVideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->d()V

    return-void
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/views/PPSVideoView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->s:Z

    return p0
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/views/PPSVideoView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->e:Z

    return p1
.end method

.method public static synthetic L(Lcom/huawei/openalliance/ad/views/PPSVideoView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->d:Z

    return p0
.end method

.method public static synthetic S(Lcom/huawei/openalliance/ad/views/PPSVideoView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->k:Z

    return p0
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/PPSVideoView;J)J
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->i:J

    return-wide p1
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/PPSVideoView;)Lcom/huawei/openalliance/ad/views/VideoView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    return-object p0
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/PPSVideoView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->q:Z

    return p1
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/views/PPSVideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->c()V

    return-void
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/views/PPSVideoView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->k:Z

    return p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/views/PPSVideoView;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->i:J

    return-wide v0
.end method

.method private b()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    if-nez v0, :cond_5c

    new-instance v0, Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/views/VideoView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setScreenOnWhilePlaying(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setStandalone(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setAutoScaleResizeLayoutOnVideoSizeChange(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setVideoScaleMode(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setMuteOnlyOnLostAudioFocus(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->y:Lcom/huawei/hms/ads/fm;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/hms/ads/fm;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->z:Lcom/huawei/hms/ads/fk;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/hms/ads/fk;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->A:Lcom/huawei/hms/ads/fh;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/hms/ads/fh;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->G:Lcom/huawei/hms/ads/fl;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/hms/ads/fl;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->E:Lcom/huawei/hms/ads/fg;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/hms/ads/fg;)V

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {p0, v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_5c
    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/views/PPSVideoView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->l:Z

    return p0
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/views/PPSVideoView;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->j:J

    return-wide v0
.end method

.method private c()V
    .registers 7

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->e:Z

    if-eqz v0, :cond_10f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->c:Landroid/widget/ImageView;

    if-nez v0, :cond_10f

    new-instance v0, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->c:Landroid/widget/ImageView;

    sget v1, Lcom/huawei/hms/ads/splash/R$id;->hiad_mute_icon:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setId(I)V

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Z)I

    move-result v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->c:Landroid/widget/ImageView;

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->c:Landroid/widget/ImageView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Landroid/widget/ImageView;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/huawei/hms/ads/splash/R$dimen;->hiad_8_dp:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->c:Landroid/widget/ImageView;

    sget v4, Lcom/huawei/hms/ads/splash/R$dimen;->hiad_page_margin_side:I

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v2, v4, v2}, Landroid/view/View;->setPadding(IIII)V

    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0xc

    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v3, 0x15

    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    sget v3, Lcom/huawei/hms/ads/splash/R$dimen;->haid_splash_sound_margin_bottom:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    sget v3, Lcom/huawei/hms/ads/splash/R$dimen;->haid_splash_sound_margin_right:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->n:I

    if-nez v1, :cond_f0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/hms/ads/cl;->V(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_cd

    invoke-virtual {v2}, Landroid/view/ViewGroup$MarginLayoutParams;->isMarginRelative()Z

    move-result v1

    if-eqz v1, :cond_8e

    iget v1, v2, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    iget v3, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->o:I

    add-int/2addr v1, v3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/bb;->I(Landroid/content/Context;)I

    move-result v3

    add-int/2addr v3, v1

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    goto :goto_9e

    :cond_8e
    iget v1, v2, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    iget v3, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->o:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/huawei/openalliance/ad/utils/bb;->I(Landroid/content/Context;)I

    move-result v4

    add-int/2addr v4, v3

    add-int/2addr v4, v1

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    :goto_9e
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->S:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->b()I

    move-result v1

    if-eq v1, v0, :cond_f9

    const/4 v0, 0x5

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->p:I

    if-eq v0, v1, :cond_bf

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/m;->B(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_bf

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/m;->S(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_f9

    :cond_bf
    :goto_bf
    iget v0, v2, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/bb;->I(Landroid/content/Context;)I

    move-result v1

    add-int/2addr v1, v0

    iput v1, v2, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    goto :goto_f9

    :cond_cd
    invoke-virtual {v2}, Landroid/view/ViewGroup$MarginLayoutParams;->isMarginRelative()Z

    move-result v0

    if-eqz v0, :cond_e2

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->o:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/bb;->I(Landroid/content/Context;)I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    goto :goto_f9

    :cond_e2
    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->o:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/bb;->I(Landroid/content/Context;)I

    move-result v1

    add-int/2addr v1, v0

    iput v1, v2, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    goto :goto_f9

    :cond_f0
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->S:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->b()I

    move-result v1

    if-eq v1, v0, :cond_f9

    goto :goto_bf

    :cond_f9
    :goto_f9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->c:Landroid/widget/ImageView;

    invoke-virtual {p0, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->c:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/view/View;->bringToFront()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->c:Landroid/widget/ImageView;

    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->setSelected(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->c:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->x:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_10f
    return-void
.end method

.method private d()V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->t:Z

    if-nez v0, :cond_14

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->u:Z

    if-eqz v0, :cond_14

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->v:F

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-lez v1, :cond_14

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setSoundVolume(F)V

    :cond_14
    return-void
.end method


# virtual methods
.method public C()Z
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->g:I

    if-lez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public Code(II)V
    .registers 3

    invoke-super {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->Code(II)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->D()V

    :cond_a
    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->S:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->s()Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->f:Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    if-eqz v0, :cond_33

    const-string v1, "n"

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->e()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1a

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->s:Z

    if-eqz v0, :cond_1d

    :cond_1a
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->e:Z

    :cond_1d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->f:Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->I()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->g:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->f:Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->C()Ljava/lang/String;

    move-result-object v0

    const-string v1, "y"

    invoke-static {v1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->u:Z

    :cond_33
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->S:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->S()Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_4c

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->j()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_4c

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->j()J

    move-result-wide v0

    long-to-int v1, v0

    iput v1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->g:I

    :cond_4c
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->m:I

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setAudioFocusType(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setVideoFileUrl(Ljava/lang/String;)V

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->t:Z

    if-nez p1, :cond_70

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->u:Z

    if-nez p1, :cond_6a

    goto :goto_70

    :cond_6a
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->c()V

    goto :goto_75

    :cond_70
    :goto_70
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->b()V

    :goto_75
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Z)V

    return-void
.end method

.method public D()V
    .registers 2

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->D()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->D()V

    :cond_a
    return-void
.end method

.method public F()V
    .registers 2

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->F()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->D()V

    :cond_a
    return-void
.end method

.method public L()V
    .registers 4

    const-string v0, "PPSVideoView"

    const-string v1, "unMuteCustomized"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->w:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v0, :cond_18

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->v:F

    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-lez v2, :cond_18

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(F)V

    :cond_18
    return-void
.end method

.method public S()V
    .registers 1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->pauseView()V

    return-void
.end method

.method public onDetachedFromWindow()V
    .registers 2

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->onDetachedFromWindow()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v0, :cond_12

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->destroyView()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    :cond_12
    const v0, 0x7fffffff

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->h:I

    return-void
.end method

.method public pauseView()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->pauseView()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->L()V

    :cond_c
    return-void
.end method

.method public setAudioFocusType(I)V
    .registers 3

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->m:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v0, :cond_9

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setAudioFocusType(I)V

    :cond_9
    return-void
.end method

.method public setHideSoundIcon(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->s:Z

    return-void
.end method

.method public setIgnoreSoundCtrl(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->t:Z

    return-void
.end method

.method public setMuteButtonState(Z)V
    .registers 4

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->d:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->c:Landroid/widget/ImageView;

    if-eqz v0, :cond_1b

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Z)I

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->c:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->c:Landroid/widget/ImageView;

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setSelected(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->c:Landroid/widget/ImageView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Landroid/widget/ImageView;)V

    :cond_1b
    return-void
.end method

.method public setStartVol(F)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView;->v:F

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSVideoView.AnonymousClass1 (com.huawei.openalliance.ad.views.PPSVideoView$1)
.class Lcom/huawei/openalliance/ad/views/PPSVideoView$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-virtual {p1}, Landroid/view/View;->isSelected()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->Code(Lcom/huawei/openalliance/ad/views/PPSVideoView;Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSVideoView.AnonymousClass2 (com.huawei.openalliance.ad.views.PPSVideoView$2)
.class Lcom/huawei/openalliance/ad/views/PPSVideoView$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fm;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->Code(Lcom/huawei/openalliance/ad/views/PPSVideoView;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "PPSVideoView"

    const-string v4, "onVideoRenderStart, alreadyNotified: %s"

    invoke-static {v0, v4, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->Code(Lcom/huawei/openalliance/ad/views/PPSVideoView;)Z

    move-result v0

    if-nez v0, :cond_4e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->V(Lcom/huawei/openalliance/ad/views/PPSVideoView;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->V(Lcom/huawei/openalliance/ad/views/PPSVideoView;)Lcom/huawei/openalliance/ad/views/VideoView;

    move-result-object v0

    if-eqz v0, :cond_37

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->V(Lcom/huawei/openalliance/ad/views/PPSVideoView;)Lcom/huawei/openalliance/ad/views/VideoView;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_37
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->Z()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->I(Lcom/huawei/openalliance/ad/views/PPSVideoView;)Z

    move-result v0

    if-eqz v0, :cond_49

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {v0, v3}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->I(Lcom/huawei/openalliance/ad/views/PPSVideoView;Z)Z

    :cond_49
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->Z(Lcom/huawei/openalliance/ad/views/PPSVideoView;)V

    :cond_4e
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSVideoView.AnonymousClass3 (com.huawei.openalliance.ad.views.PPSVideoView$3)
.class Lcom/huawei/openalliance/ad/views/PPSVideoView$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fk;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private Code(I)V
    .registers 13

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->b(Lcom/huawei/openalliance/ad/views/PPSVideoView;)Z

    move-result v0

    if-eqz v0, :cond_10

    const-string p1, "PPSVideoView"

    const-string v0, "has reported play end event"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->B(Lcom/huawei/openalliance/ad/views/PPSVideoView;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    iget-object v1, v0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->B:Lcom/huawei/hms/ads/iw;

    move-object v2, v1

    check-cast v2, Lcom/huawei/hms/ads/iv;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->a(Lcom/huawei/openalliance/ad/views/PPSVideoView;)J

    move-result-wide v3

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide v5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->c(Lcom/huawei/openalliance/ad/views/PPSVideoView;)J

    move-result-wide v7

    int-to-long v9, p1

    invoke-interface/range {v2 .. v10}, Lcom/huawei/hms/ads/iv;->Code(JJJJ)V

    return-void
.end method

.method private Code(IZ)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->S(Lcom/huawei/openalliance/ad/views/PPSVideoView;)Z

    move-result v0

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->Z(Lcom/huawei/openalliance/ad/views/PPSVideoView;Z)Z

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/views/PPSBaseView;->B:Lcom/huawei/hms/ads/iw;

    check-cast p1, Lcom/huawei/hms/ads/iv;

    invoke-interface {p1}, Lcom/huawei/hms/ads/iw;->V()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/views/PPSBaseView;->C:Lcom/huawei/hms/ads/ha;

    if-eqz p2, :cond_24

    invoke-interface {p1}, Lcom/huawei/hms/ads/hv;->a()V

    return-void

    :cond_24
    invoke-interface {p1}, Lcom/huawei/hms/ads/hv;->e()V

    :cond_27
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSVideoView$3;IZ)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code(IZ)V

    return-void
.end method


# virtual methods
.method public Code(II)V
    .registers 10

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->Code(Lcom/huawei/openalliance/ad/views/PPSVideoView;)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const-string v1, "PPSVideoView"

    const-string v4, "onProgress, playTime: %d, alreadyNotified: %s"

    invoke-static {v1, v4, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/high16 v2, 0x3f800000    # 1.0f

    if-lez p2, :cond_4a

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->Code(Lcom/huawei/openalliance/ad/views/PPSVideoView;)Z

    move-result v4

    if-nez v4, :cond_4a

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {v4, v0}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->V(Lcom/huawei/openalliance/ad/views/PPSVideoView;Z)Z

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->V(Lcom/huawei/openalliance/ad/views/PPSVideoView;)Lcom/huawei/openalliance/ad/views/VideoView;

    move-result-object v4

    if-eqz v4, :cond_40

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->V(Lcom/huawei/openalliance/ad/views/PPSVideoView;)Lcom/huawei/openalliance/ad/views/VideoView;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/view/View;->setAlpha(F)V

    :cond_40
    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->Z()V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->Z(Lcom/huawei/openalliance/ad/views/PPSVideoView;)V

    :cond_4a
    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->V(Lcom/huawei/openalliance/ad/views/PPSVideoView;)Lcom/huawei/openalliance/ad/views/VideoView;

    move-result-object v4

    if-eqz v4, :cond_a3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->V(Lcom/huawei/openalliance/ad/views/PPSVideoView;)Lcom/huawei/openalliance/ad/views/VideoView;

    move-result-object v4

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getCurrentState()Lcom/huawei/openalliance/ad/media/c;

    move-result-object v4

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/media/c;->Code()Z

    move-result v4

    if-eqz v4, :cond_a3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->B(Lcom/huawei/openalliance/ad/views/PPSVideoView;)I

    move-result v4

    if-lez v4, :cond_a3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->B(Lcom/huawei/openalliance/ad/views/PPSVideoView;)I

    move-result v4

    sub-int/2addr v4, p2

    if-gez v4, :cond_74

    const/4 v4, 0x0

    :cond_74
    int-to-float v4, v4

    mul-float v4, v4, v2

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v4, v2

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v2, v4

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v4, v0, v3

    const-string v3, "left seconds: %d"

    invoke-static {v1, v3, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->C(Lcom/huawei/openalliance/ad/views/PPSVideoView;)I

    move-result v0

    if-ge v2, v0, :cond_a3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->Code(Lcom/huawei/openalliance/ad/views/PPSVideoView;I)I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->I(I)V

    :cond_a3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->S(Lcom/huawei/openalliance/ad/views/PPSVideoView;)Z

    move-result v0

    if-eqz v0, :cond_cb

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->C:Lcom/huawei/hms/ads/ha;

    int-to-float p1, p1

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/hv;->Code(F)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    iget-object v0, p1, Lcom/huawei/openalliance/ad/views/PPSBaseView;->B:Lcom/huawei/hms/ads/iw;

    if-eqz v0, :cond_cb

    move-object v1, v0

    check-cast v1, Lcom/huawei/hms/ads/iv;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    int-to-long v3, p2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->B(Lcom/huawei/openalliance/ad/views/PPSVideoView;)I

    move-result p1

    int-to-long v5, p1

    invoke-interface/range {v1 .. v6}, Lcom/huawei/hms/ads/iw;->Code(Landroid/content/Context;JJ)V

    :cond_cb
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 5

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->S(Lcom/huawei/openalliance/ad/views/PPSVideoView;)Z

    move-result p1

    if-eqz p1, :cond_9

    return-void

    :cond_9
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->F(Lcom/huawei/openalliance/ad/views/PPSVideoView;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->Z(Lcom/huawei/openalliance/ad/views/PPSVideoView;Z)Z

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    int-to-long v0, p2

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->Code(Lcom/huawei/openalliance/ad/views/PPSVideoView;J)J

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->V(Lcom/huawei/openalliance/ad/views/PPSVideoView;J)J

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    if-lez p2, :cond_2d

    iget-object p1, p1, Lcom/huawei/openalliance/ad/views/PPSBaseView;->C:Lcom/huawei/hms/ads/ha;

    invoke-interface {p1}, Lcom/huawei/hms/ads/hv;->f()V

    goto :goto_49

    :cond_2d
    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->D(Lcom/huawei/openalliance/ad/views/PPSVideoView;)Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    move-result-object p1

    if-eqz p1, :cond_49

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    iget-object p2, p1, Lcom/huawei/openalliance/ad/views/PPSBaseView;->C:Lcom/huawei/hms/ads/ha;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->D(Lcom/huawei/openalliance/ad/views/PPSVideoView;)Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->I()I

    move-result p1

    int-to-float p1, p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->L(Lcom/huawei/openalliance/ad/views/PPSVideoView;)Z

    move-result v0

    invoke-interface {p2, p1, v0}, Lcom/huawei/hms/ads/hv;->Code(FZ)V

    :cond_49
    :goto_49
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    iget-object p2, p1, Lcom/huawei/openalliance/ad/views/PPSBaseView;->B:Lcom/huawei/hms/ads/iw;

    check-cast p2, Lcom/huawei/hms/ads/iv;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->a(Lcom/huawei/openalliance/ad/views/PPSVideoView;)J

    move-result-wide v0

    invoke-interface {p2, v0, v1}, Lcom/huawei/hms/ads/iv;->Code(J)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    iget-object p2, p1, Lcom/huawei/openalliance/ad/views/PPSBaseView;->D:Lcom/huawei/hms/ads/fs;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->a(Lcom/huawei/openalliance/ad/views/PPSVideoView;)J

    move-result-wide v0

    invoke-interface {p2, v0, v1}, Lcom/huawei/hms/ads/fs;->Code(J)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/views/PPSBaseView;->B:Lcom/huawei/hms/ads/iw;

    check-cast p1, Lcom/huawei/hms/ads/iv;

    invoke-interface {p1}, Lcom/huawei/hms/ads/iv;->S()V

    return-void
.end method

.method public I(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 3

    const/4 p1, 0x0

    invoke-direct {p0, p2, p1}, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code(IZ)V

    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 5

    new-instance p1, Lcom/huawei/openalliance/ad/views/PPSVideoView$3$1;

    invoke-direct {p1, p0, p2}, Lcom/huawei/openalliance/ad/views/PPSVideoView$3$1;-><init>(Lcom/huawei/openalliance/ad/views/PPSVideoView$3;I)V

    const-wide/16 v0, 0x3e8

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;J)V

    return-void
.end method

.method public Z(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 10

    const/4 p1, 0x1

    invoke-direct {p0, p2, p1}, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code(IZ)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    iget-object v0, p1, Lcom/huawei/openalliance/ad/views/PPSBaseView;->B:Lcom/huawei/hms/ads/iw;

    if-eqz v0, :cond_16

    move-object v1, v0

    check-cast v1, Lcom/huawei/hms/ads/iv;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    int-to-long v3, p2

    move-wide v5, v3

    invoke-interface/range {v1 .. v6}, Lcom/huawei/hms/ads/iw;->Code(Landroid/content/Context;JJ)V

    :cond_16
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSVideoView.AnonymousClass3.AnonymousClass1 (com.huawei.openalliance.ad.views.PPSVideoView$3$1)
.class Lcom/huawei/openalliance/ad/views/PPSVideoView$3$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:I

.field final synthetic V:Lcom/huawei/openalliance/ad/views/PPSVideoView$3;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSVideoView$3;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3$1;->V:Lcom/huawei/openalliance/ad/views/PPSVideoView$3;

    iput p2, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3$1;->Code:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3$1;->V:Lcom/huawei/openalliance/ad/views/PPSVideoView$3;

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$3$1;->Code:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/views/PPSVideoView$3;->Code(Lcom/huawei/openalliance/ad/views/PPSVideoView$3;IZ)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSVideoView.AnonymousClass4 (com.huawei.openalliance.ad.views.PPSVideoView$4)
.class Lcom/huawei/openalliance/ad/views/PPSVideoView$4;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fh;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$4;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/media/b;III)V
    .registers 5

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$4;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    const/16 p2, -0x12e

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->V(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$4;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->Code()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSVideoView.AnonymousClass5 (com.huawei.openalliance.ad.views.PPSVideoView$5)
.class Lcom/huawei/openalliance/ad/views/PPSVideoView$5;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fg;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$5;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$5;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->C:Lcom/huawei/hms/ads/ha;

    invoke-interface {v0}, Lcom/huawei/hms/ads/hv;->b()V

    return-void
.end method

.method public Code(I)V
    .registers 2

    return-void
.end method

.method public V()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$5;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->C:Lcom/huawei/hms/ads/ha;

    invoke-interface {v0}, Lcom/huawei/hms/ads/hv;->c()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSVideoView.AnonymousClass6 (com.huawei.openalliance.ad.views.PPSVideoView$6)
.class Lcom/huawei/openalliance/ad/views/PPSVideoView$6;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fl;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->setMuteButtonState(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->C:Lcom/huawei/hms/ads/ha;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/hv;->V(F)V

    return-void
.end method

.method public V()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSVideoView;->setMuteButtonState(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSVideoView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSVideoView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->C:Lcom/huawei/hms/ads/ha;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/hv;->V(F)V

    return-void
.end method
