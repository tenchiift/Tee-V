###### Class com.huawei.openalliance.ad.views.PlacementImageView (com.huawei.openalliance.ad.views.PlacementImageView)
.class public Lcom/huawei/openalliance/ad/views/PlacementImageView;
.super Lcom/huawei/openalliance/ad/views/PlacementMediaView;

# interfaces
.implements Lcom/huawei/hms/ads/kd;


# instance fields
.field private D:Landroid/widget/ImageView;

.field private L:Lcom/huawei/openalliance/ad/inter/data/q;

.field private a:Lcom/huawei/hms/ads/iy;

.field private b:Lcom/huawei/hms/ads/fl;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PlacementImageView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PlacementImageView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PlacementImageView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method private Code(Landroid/content/Context;)V
    .registers 4

    new-instance v0, Lcom/huawei/hms/ads/il;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcom/huawei/hms/ads/il;-><init>(Landroid/content/Context;Lcom/huawei/hms/ads/kd;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementImageView;->a:Lcom/huawei/hms/ads/iy;

    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementImageView;->D:Landroid/widget/ImageView;

    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p1, v0, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementImageView;->D:Landroid/widget/ImageView;

    invoke-virtual {p0, v0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementImageView;->D:Landroid/widget/ImageView;

    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    return-void
.end method


# virtual methods
.method public B()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementImageView;->b:Lcom/huawei/hms/ads/fl;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/hms/ads/fl;->V()V

    :cond_7
    return-void
.end method

.method public Code()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementImageView;->D:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public Code(I)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementImageView;->D:Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fl;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementImageView;->b:Lcom/huawei/hms/ads/fl;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/q;Landroid/graphics/drawable/Drawable;)V
    .registers 5

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->B:Z

    if-eqz p1, :cond_24

    if-nez p2, :cond_8

    goto :goto_24

    :cond_8
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PlacementImageView;->L:Lcom/huawei/openalliance/ad/inter/data/q;

    if-eqz v1, :cond_27

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/q;->Z()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PlacementImageView;->L:Lcom/huawei/openalliance/ad/inter/data/q;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/q;->Z()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_27

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->C:Z

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementImageView;->D:Landroid/widget/ImageView;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_27

    :cond_24
    :goto_24
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->C:Z

    :cond_27
    :goto_27
    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->S:Z

    if-eqz p1, :cond_2e

    invoke-virtual {p0, v0, v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code(ZZ)V

    :cond_2e
    return-void
.end method

.method public I()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementImageView;->b:Lcom/huawei/hms/ads/fl;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/hms/ads/fl;->Code()V

    :cond_7
    return-void
.end method

.method public V()V
    .registers 1

    return-void
.end method

.method public V(Lcom/huawei/hms/ads/fl;)V
    .registers 2

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementImageView;->b:Lcom/huawei/hms/ads/fl;

    return-void
.end method

.method public destroyView()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementImageView;->D:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->destroyView()V

    return-void
.end method

.method public getLastFrame()Landroid/widget/ImageView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementImageView;->D:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getMediaState()Lcom/huawei/openalliance/ad/media/c;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public setMediaPlayerReleaseListener(Lcom/huawei/hms/ads/fj;)V
    .registers 2

    return-void
.end method

.method public setPlacementAd(Lcom/huawei/openalliance/ad/inter/data/h;)V
    .registers 3

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->setPlacementAd(Lcom/huawei/openalliance/ad/inter/data/h;)V

    const-string p1, "PlacementImageView"

    const-string v0, "setPlacementAd"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code:Lcom/huawei/openalliance/ad/inter/data/o;

    if-eqz p1, :cond_29

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/o;->S()Lcom/huawei/openalliance/ad/inter/data/q;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementImageView;->L:Lcom/huawei/openalliance/ad/inter/data/q;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/q;->V()Z

    move-result p1

    if-nez p1, :cond_29

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementImageView;->a:Lcom/huawei/hms/ads/iy;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-interface {p1, v0}, Lcom/huawei/hms/ads/iy;->Code(Lcom/huawei/openalliance/ad/inter/data/o;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementImageView;->L:Lcom/huawei/openalliance/ad/inter/data/q;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/q;->e()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->V:Ljava/lang/String;

    :cond_29
    return-void
.end method
