###### Class com.huawei.openalliance.ad.views.PPSSplashSwipeView (com.huawei.openalliance.ad.views.PPSSplashSwipeView)
.class public Lcom/huawei/openalliance/ad/views/PPSSplashSwipeView;
.super Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashSwipeView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashSwipeView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashSwipeView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method private Code(Landroid/content/Context;)V
    .registers 4

    const-string v0, "init"

    const-string v1, "PPSSplashSwipeView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_7
    sget v0, Lcom/huawei/hms/ads/splash/R$layout;->hiad_layout_splash_swipe:I

    invoke-static {p1, v0, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->Code:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/splash/R$id;->hiad_swipe_string:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->V:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->Code:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/splash/R$id;->hiad_swipe_desc:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->I:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->Code:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/splash/R$id;->hiad_arrow:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;->S:Landroid/widget/ImageView;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->Code:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/splash/R$id;->scanning_view:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/views/ScanningView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;->F:Lcom/huawei/openalliance/ad/views/ScanningView;
    :try_end_3d
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_3d} :catch_44
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_3d} :catch_3e

    return-void

    :catch_3e
    const-string p1, "init error"

    :goto_40
    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_47

    :catch_44
    const-string p1, "init RuntimeException"

    goto :goto_40

    :goto_47
    return-void
.end method


# virtual methods
.method public getViewTag()Ljava/lang/String;
    .registers 2

    const-string v0, "PPSSplashSwipeView"

    return-object v0
.end method
