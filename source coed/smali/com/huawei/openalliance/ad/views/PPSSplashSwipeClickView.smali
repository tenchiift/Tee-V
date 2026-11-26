###### Class com.huawei.openalliance.ad.views.PPSSplashSwipeClickView (com.huawei.openalliance.ad.views.PPSSplashSwipeClickView)
.class public Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;
.super Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;


# instance fields
.field private L:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method private Code(Landroid/content/Context;)V
    .registers 4

    const-string v0, "init"

    const-string v1, "PPSSplashSwipeClickView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_7
    sget v0, Lcom/huawei/hms/ads/splash/R$layout;->hiad_layout_splash_swipe_click:I

    invoke-static {p1, v0, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->Code:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/splash/R$id;->swipe_click_area:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;->L:Landroid/widget/LinearLayout;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->Code:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/splash/R$id;->hiad_click_arrow:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;->S:Landroid/widget/ImageView;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->Code:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/splash/R$id;->hiad_click_swipe_string:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->V:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->Code:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/splash/R$id;->hiad_click_swipe_desc:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->I:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->Code:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/splash/R$id;->hiad_scanning_view:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/views/ScanningView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;->F:Lcom/huawei/openalliance/ad/views/ScanningView;
    :try_end_49
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_49} :catch_50
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_49} :catch_4a

    return-void

    :catch_4a
    const-string p1, "init error"

    :goto_4c
    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_53

    :catch_50
    const-string p1, "init RuntimeException"

    goto :goto_4c

    :goto_53
    return-void
.end method


# virtual methods
.method public getClickAreaView()Landroid/widget/LinearLayout;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;->L:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method public getViewTag()Ljava/lang/String;
    .registers 2

    const-string v0, "PPSSplashSwipeClickView"

    return-object v0
.end method
