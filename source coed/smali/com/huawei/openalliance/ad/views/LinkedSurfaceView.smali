###### Class com.huawei.openalliance.ad.views.LinkedSurfaceView (com.huawei.openalliance.ad.views.LinkedSurfaceView)
.class public Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;
.super Landroid/widget/RelativeLayout;

# interfaces
.implements Lcom/huawei/hms/ads/kl;


# instance fields
.field private B:I

.field private I:I

.field private V:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method private Code(Landroid/content/Context;)V
    .registers 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_e

    new-instance v0, Lcom/huawei/openalliance/ad/views/SurfaceVideoView;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/views/SurfaceVideoView;-><init>(Landroid/content/Context;)V

    :goto_b
    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->V:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    goto :goto_14

    :cond_e
    new-instance v0, Lcom/huawei/openalliance/ad/views/TextureGlVideoView;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/views/TextureGlVideoView;-><init>(Landroid/content/Context;)V

    goto :goto_b

    :goto_14
    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p1, v0, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->V:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    invoke-virtual {p0, v0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method public Code(FFFII)V
    .registers 7

    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->setScaleY(F)V

    invoke-super {p0, p2}, Landroid/widget/RelativeLayout;->setTranslationY(F)V

    invoke-super {p0, p3}, Landroid/widget/RelativeLayout;->setScaleX(F)V

    iput p5, p0, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->B:I

    iput p4, p0, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->I:I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->V:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getVideoHeight()I

    move-result p1

    if-eqz p1, :cond_37

    if-eqz p5, :cond_37

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->V:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    invoke-virtual {p1, p4, p5}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Code(II)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->V:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getVideoWidth()I

    move-result p2

    int-to-float p2, p2

    const/high16 p3, 0x3f800000    # 1.0f

    mul-float p2, p2, p3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->V:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getVideoHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p2, v0

    int-to-float v0, p4

    mul-float v0, v0, p3

    int-to-float p3, p5

    div-float/2addr v0, p3

    invoke-virtual {p1, p2, v0, p4, p5}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Code(FFII)V

    :cond_37
    return-void
.end method

.method public Code(FFII)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->V:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Code(FFII)V

    return-void
.end method

.method public Z()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->V:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->destroyView()V

    return-void
.end method

.method public onAttachedToWindow()V
    .registers 3

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    const-string v0, "LinkedSurfaceView"

    const-string v1, "onAttachedToWindow"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onDetachedFromWindow()V
    .registers 3

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    const-string v0, "LinkedSurfaceView"

    const-string v1, "onDetachedFromWindow"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onLayout(ZIIII)V
    .registers 8

    invoke-super/range {p0 .. p5}, Landroid/widget/RelativeLayout;->onLayout(ZIIII)V

    move-object p1, p0

    iget v0, p1, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->B:I

    if-nez v0, :cond_12

    iget v0, p1, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->I:I

    if-nez v0, :cond_12

    sub-int/2addr p4, p2

    iput p4, p1, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->I:I

    sub-int/2addr p5, p3

    iput p5, p1, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->B:I

    :cond_12
    iget-object p2, p1, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->V:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getVideoHeight()I

    move-result p2

    if-eqz p2, :cond_44

    iget p2, p1, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->B:I

    if-eqz p2, :cond_44

    iget-object p3, p1, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->V:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    iget p4, p1, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->I:I

    invoke-virtual {p3, p4, p2}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Code(II)V

    iget-object p2, p1, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->V:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getVideoWidth()I

    move-result p3

    int-to-float p3, p3

    const/high16 p4, 0x3f800000    # 1.0f

    mul-float p3, p3, p4

    iget-object p5, p1, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->V:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getVideoHeight()I

    move-result p5

    int-to-float p5, p5

    div-float/2addr p3, p5

    iget p5, p1, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->I:I

    int-to-float v0, p5

    mul-float v0, v0, p4

    iget p4, p1, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->B:I

    int-to-float v1, p4

    div-float/2addr v0, v1

    invoke-virtual {p2, p3, v0, p5, p4}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Code(FFII)V

    :cond_44
    return-void
.end method

.method public setAutoScaleResizeLayoutOnVideoSizeChange(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->V:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setAutoScaleResizeLayoutOnVideoSizeChange(Z)V

    return-void
.end method

.method public setNeedPauseOnSurfaceDestory(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->V:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setNeedPauseOnSurfaceDestory(Z)V

    return-void
.end method

.method public setScreenOnWhilePlaying(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->V:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setScreenOnWhilePlaying(Z)V

    return-void
.end method

.method public setVideoRatio(Ljava/lang/Float;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->V:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->setVideoRatio(Ljava/lang/Float;)V

    return-void
.end method

.method public setVideoScaleMode(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->V:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setVideoScaleMode(I)V

    return-void
.end method
