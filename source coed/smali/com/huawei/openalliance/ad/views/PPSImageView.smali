###### Class com.huawei.openalliance.ad.views.PPSImageView (com.huawei.openalliance.ad.views.PPSImageView)
.class public Lcom/huawei/openalliance/ad/views/PPSImageView;
.super Lcom/huawei/openalliance/ad/views/PPSBaseView;

# interfaces
.implements Lcom/huawei/hms/ads/jw;


# instance fields
.field private a:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSBaseView;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSImageView;->Code(Landroid/content/Context;)V

    new-instance v0, Lcom/huawei/hms/ads/ih;

    invoke-direct {v0, p1, p0}, Lcom/huawei/hms/ads/ih;-><init>(Landroid/content/Context;Lcom/huawei/hms/ads/jw;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->B:Lcom/huawei/hms/ads/iw;

    return-void
.end method

.method private Code(Landroid/content/Context;)V
    .registers 3

    sget v0, Lcom/huawei/hms/ads/splash/R$layout;->hiad_view_image_ad:I

    invoke-static {p1, v0, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    sget p1, Lcom/huawei/hms/ads/splash/R$id;->iv_ad_content:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSImageView;->a:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public C()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public Code(Landroid/graphics/drawable/Drawable;)V
    .registers 4

    const-string v0, "PPSImageView"

    const-string v1, "onAdImageLoaded - set image to view"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSImageView;->a:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->B:Lcom/huawei/hms/ads/iw;

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->F:I

    invoke-interface {p1, v0}, Lcom/huawei/hms/ads/iw;->Code(I)V

    return-void
.end method
